<?php
class package_clone{

public function package_clone_save(){
	$branch_admin_id = $_SESSION['branch_admin_id'];
	$package_id = $_POST['package_id'];
	$cols=array();

	$result = mysqlQuery("SHOW COLUMNS FROM custom_package_master"); 
	while ($r=mysqli_fetch_assoc($result)) {
		$cols[]= $r["Field"];
	}

	$result = mysqlQuery("SELECT * FROM custom_package_master WHERE package_id='$package_id'");
	while($r=mysqli_fetch_array($result)) {

			$insertSQL = "INSERT INTO custom_package_master (".implode(", ",$cols).") VALUES (";
			$count=count($cols);

			foreach($cols as $counter=>$col) {

				if($col=='package_id'){
					$sq_max = mysqli_fetch_assoc(mysqlQuery("select max(package_id) as max from custom_package_master"));
					$package_max = $sq_max['max']+1;
					$insertSQL .= "'".$package_max."'";	
				}
else if($col == 'package_name'){
    $base_name = $r[$col];

    // Check if the name ends with a number and extract it
    if(preg_match('/^(.*?)(\d+)?$/', $base_name, $matches)){
        $name_base = $matches[1];   // The text part
    } else {
        $name_base = $base_name;
    }

    // Count existing copies that start with this base name
    $sq_count = mysqli_fetch_assoc(mysqlQuery("
        SELECT COUNT(*) as cnt 
        FROM custom_package_master 
        WHERE package_name LIKE '".$name_base."%'"
    ));

    $copy_no = $sq_count['cnt'] + 1;

    $new_name = $name_base . $copy_no;
    $insertSQL .= "'".$new_name."'";
}

else if($col == 'seo_slug'){
    // Use the newly generated package_name for slug
    if(!isset($new_name)){
        $new_name = $r['package_name']; // fallback in case package_name wasn't processed
    }
    // Convert to SEO-friendly slug
    $seo_slug = strtolower(trim(preg_replace('/[^A-Za-z0-9]+/', '-', $new_name), '-'));
    $insertSQL .= "'".$seo_slug."'";
}

else if($col == 'package_code'){
    $dest_id = $r['dest_id'];  
    // Get destination short code (first 3 chars, lowercase, no spaces)
    $sq_dest = mysqli_fetch_assoc(mysqlQuery("SELECT dest_name FROM destination_master WHERE dest_id='$dest_id'"));
    $dest_code = strtolower(substr(preg_replace('/\s+/', '', $sq_dest['dest_name']), 0, 3));

    // Find the max package_code starting with this prefix
    $sq_max = mysqli_fetch_assoc(mysqlQuery("
        SELECT MAX(package_code) as max_code 
        FROM custom_package_master 
        WHERE package_code LIKE '".$dest_code."%'
    "));

    if($sq_max['max_code'] != ''){
        // Extract the numeric part (last digits)
        preg_match('/(\d+)$/', $sq_max['max_code'], $matches);
        $next_no = isset($matches[1]) ? intval($matches[1]) + 1 : 1;
    } else {
        $next_no = 1;
    }

    // Final new code with zero padding (001, 002...)
    $new_code = $dest_code . str_pad($next_no, 3, "0", STR_PAD_LEFT);

    $insertSQL .= "'".$new_code."'";
}


				else if($col=='inclusions' || $col=='exclusions' || $col=='note'){
					$incl_excl = addslashes($r[$col]);
					$insertSQL .= "'".$incl_excl."'";
				}
				else{
					$insertSQL .= "'".$r[$col]."'";
				}
				if ($counter<$count-1) {$insertSQL .= ", ";}
			}
			$insertSQL .= ")";
			mysqlQuery($insertSQL);
			$sq_update  = mysqlQuery("update custom_package_master set clone='yes',update_flag='0',status='Active' where package_id='$package_max'");
	}

	$this->clone_program_entries($package_id, $package_max);
	$this->clone_hotel_entries($package_id, $package_max);
	$this->clone_transport_entries($package_id, $package_max);
	$this->clone_images_entries($package_id, $package_max);

	echo "Package Tour has been successfully copied.";
}

public function clone_program_entries($package_id, $package_max){
	$cols=array();
	$result = mysqlQuery("SHOW COLUMNS FROM custom_package_program"); 
	while ($r=mysqli_fetch_assoc($result)) {
		$cols[]= $r["Field"];
	}

	$result = mysqlQuery("SELECT * FROM custom_package_program WHERE package_id='$package_id'");
	while($r=mysqli_fetch_array($result)) {
		$insertSQL = "INSERT INTO custom_package_program (".implode(", ",$cols).") VALUES (";
		$count=count($cols);

		foreach($cols as $counter=>$col) {
			if($col=='entry_id'){
			$sq_max = mysqli_fetch_assoc(mysqlQuery("select max(entry_id) as max from custom_package_program"));
					$id = $sq_max['max']+1;
					$insertSQL .= "'".$id."'";	
			}
			elseif($col=='package_id'){
				$insertSQL .= "'".$package_max."'";
			}
			else{
				$dyn_content = addslashes($r[$col]);
			$insertSQL .= "'".$dyn_content."'";	
			}
			if ($counter<$count-1) {$insertSQL .= ", ";}
			}

			$insertSQL .= ")";
			mysqlQuery($insertSQL);
	}
}

public function clone_hotel_entries($package_id, $package_max){
	$cols=array();
	$result = mysqlQuery("SHOW COLUMNS FROM custom_package_hotels"); 
	while ($r=mysqli_fetch_assoc($result)) {
	   $cols[]= $r["Field"];
	}

	  $result = mysqlQuery("SELECT * FROM custom_package_hotels WHERE package_id='$package_id'");
	  while($r=mysqli_fetch_array($result)) {
		    $insertSQL = "INSERT INTO custom_package_hotels (".implode(", ",$cols).") VALUES (";
		    $count=count($cols);

		    foreach($cols as $counter=>$col) {
		      if($col=='entry_id'){
		      	$sq_max = mysqli_fetch_assoc(mysqlQuery("select max(entry_id) as max from custom_package_hotels"));
						$id = $sq_max['max']+1;
						$insertSQL .= "'".$id."'";	
  	      }
		      elseif($col=='package_id'){
	 			  	$insertSQL .= "'".$package_max."'";
 			  	}
		      else{
		      	$insertSQL .= "'".$r[$col]."'";	
		      }
  			  if ($counter<$count-1) {$insertSQL .= ", ";}
			 }

			  $insertSQL .= ")";
			  mysqlQuery($insertSQL);
	  }
}
public function clone_transport_entries($package_id, $package_max){
	$cols=array();
	$result = mysqlQuery("SHOW COLUMNS FROM custom_package_transport"); 
	while ($r=mysqli_fetch_assoc($result)) {
	   $cols[]= '`'.$r["Field"].'`';
	}

	$result = mysqlQuery("SELECT * FROM custom_package_transport WHERE package_id='$package_id'");
	while($r = mysqli_fetch_array($result)) {

		$insertSQL = "INSERT INTO custom_package_transport (".implode(", ",$cols).") VALUES (";
		$count=count($cols);
		foreach($cols as $counter=>$col) {
			if($col=='`entry_id`'){
				$sq_max = mysqli_fetch_assoc(mysqlQuery("select max(entry_id) as max from custom_package_transport"));
				$id = $sq_max['max']+1;
				$insertSQL .= "'".$id."'";	
			}
			elseif($col=='`package_id`'){
				$insertSQL .= "'".$package_max."'";
			}
			else{
				$col_name = str_replace('`','',$col);
				$insertSQL .= "'".$r[$col_name]."'";	
			}
			if ($counter<$count-1) {$insertSQL .= ", ";}
		}

		$insertSQL .= ")";
		
		mysqlQuery($insertSQL);
	}
}
public function clone_images_entries($package_id, $package_max){
	$cols=array();
	$result = mysqlQuery("SHOW COLUMNS FROM custom_package_images"); 
	while ($r=mysqli_fetch_assoc($result)) {
	   $cols[]= $r["Field"];
	}

	  $result = mysqlQuery("SELECT * FROM custom_package_images WHERE package_id='$package_id'");
	  while($r=mysqli_fetch_array($result)) {
		    $insertSQL = "INSERT INTO custom_package_images (".implode(", ",$cols).") VALUES (";
		    $count=count($cols);

		    foreach($cols as $counter=>$col) {
		      if($col=='image_entry_id'){
		      	$sq_max = mysqli_fetch_assoc(mysqlQuery("select max(image_entry_id) as max from custom_package_images"));
						$id = $sq_max['max']+1;
						$insertSQL .= "'".$id."'";	
  	      }
		      elseif($col=='package_id'){
	 			  	$insertSQL .= "'".$package_max."'";
 			  	}
		      else{
		      	$insertSQL .= "'".$r[$col]."'";	
		      }
  			  if ($counter<$count-1) {$insertSQL .= ", ";}
			 }

			  $insertSQL .= ")";
			  mysqlQuery($insertSQL);
	  }
}

}

?>