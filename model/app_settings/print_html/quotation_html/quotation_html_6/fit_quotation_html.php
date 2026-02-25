<?php
//Generic Files
include "../../../../model.php";

include "printFunction.php";
global $app_quot_img, $similar_text, $quot_note, $currency, $tcs_note, $app_quot_format;

$role = $_SESSION['role'];
$branch_admin_id = $_SESSION['branch_admin_id'];
$sq = mysqli_fetch_assoc(mysqlQuery("select * from branch_assign where link='package_booking/quotation/home/index.php'"));
$branch_status = $sq['branch_status'];
if ($branch_admin_id != 0) {
  $branch_details = mysqli_fetch_assoc(mysqlQuery("select * from branches where branch_id='$branch_admin_id'"));
  $sq_bank_count = mysqli_num_rows(mysqlQuery("select * from bank_master where branch_id='$branch_admin_id' and active_flag='Active'"));
  $sq_bank_branch = mysqli_fetch_assoc(mysqlQuery("select * from bank_master where branch_id='$branch_admin_id' and active_flag='Active'"));
} else {
  $branch_details = mysqli_fetch_assoc(mysqlQuery("select * from branches where branch_id='1'"));
  $sq_bank_count = mysqli_num_rows(mysqlQuery("select * from bank_master where branch_id='1' and active_flag='Active'"));
  $sq_bank_branch = mysqli_fetch_assoc(mysqlQuery("select * from bank_master where branch_id='1' and active_flag='Active'"));
}

$quotation_id = $_GET['quotation_id'];

$sq_quotation = mysqli_fetch_assoc(mysqlQuery("select * from package_tour_quotation_master where quotation_id='$quotation_id'"));
$tcs_note_show = ($sq_quotation['booking_type'] != 'Domestic') ? $tcs_note : '';
$sq_package_name = mysqli_fetch_assoc(mysqlQuery("select * from custom_package_master where package_id = '$sq_quotation[package_id]'"));

$sq_terms_cond_count = mysqli_num_rows(mysqlQuery("select dest_id from terms_and_conditions where type='Package Quotation' and dest_id='$sq_package_name[dest_id]' and active_flag ='Active'"));
$dest_id = ($sq_terms_cond_count != 0) ? $sq_package_name['dest_id'] : 0;
$sq_terms_cond = mysqli_fetch_assoc(mysqlQuery("select * from terms_and_conditions where type='Package Quotation' and dest_id='$dest_id' and active_flag ='Active'"));

$sq_dest = mysqli_fetch_assoc(mysqlQuery("select link from video_itinerary_master where dest_id = '$sq_package_name[dest_id]'"));

$sq_transport = mysqli_fetch_assoc(mysqlQuery("select * from package_tour_quotation_transport_entries2 where quotation_id='$quotation_id'"));
$sq_package_program = mysqlQuery("select * from  package_quotation_program where quotation_id='$quotation_id'");

$sq_costing = mysqli_fetch_assoc(mysqlQuery("select * from package_tour_quotation_costing_entries where quotation_id='$quotation_id' order by sort_order"));

$quotation_date = $sq_quotation['quotation_date'];
$yr = explode("-", $quotation_date);
$year = $yr[0];
$sq_login = mysqli_fetch_assoc(mysqlQuery("select * from roles where id='$sq_quotation[login_id]'"));
$sq_emp_info = mysqli_fetch_assoc(mysqlQuery("select * from emp_master where emp_id='$sq_login[emp_id]'"));

if ($sq_emp_info['first_name'] == '') {
  $emp_name = 'Admin';
} else {
  $emp_name = $sq_emp_info['first_name'] . ' ' . $sq_emp_info['last_name'];
}
// global $theme_color;

?>

  <div class="container">
    <?php
   
    ?>

 <header class="header">
    
    <div class="header-pattern"></div>
    <div class="header-content">
      <div class="logo-section">
        <div class="logo">
            <!--<img src="<?= $admin_logo_url ?>">-->
          <svg viewBox="0 0 24 24"><path d="M12 2L2 7l10 5 10-5-10-5zM2 17l10 5 10-5M2 12l10 5 10-5"/></svg>
        </div>
        <div class="company-info">
          <h1><?= $app_name ?></h1>
          <p>Your Journey, Our Passion</p>
        </div>
      </div>
      <div class="contact-info">
        <div class="contact-item">
          <svg viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/></svg>
          <span><?php echo ($branch_status == 'yes' && $role != 'Admin' && $branch_details['email_id'] != '') ? $branch_details['email_id'] : $app_email_id; ?></span>
        </div>
        <div class="contact-item">
          <svg viewBox="0 0 24 24"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/></svg>
          <span><?php echo ($branch_status == 'yes' && $role != 'Admin') ? $branch_details['contact_no']  : $app_contact_no; ?></span>
        </div>
        <div class="contact-item">
          <svg viewBox="0 0 24 24"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
          <span><?php echo ($branch_status == 'yes' && $role != 'Admin') ? $branch_details['city'] : $app_address; ?></span>
        </div>
      </div>
    </div>
  </header>
 
 <section class="greeting">
    <h2>Dear Mr. Sharma,</h2>
    <p>Thank you for considering Wanderlust Travels for your upcoming adventure! We are thrilled to present you with a carefully curated travel package that promises unforgettable experiences and cherished memories.</p>
  </section>
  
 <!-- BOARDING PASS -->
  <div class="boarding-pass">
    <div class="pass-header">
        
      <div class="pass-header-bg">
        <svg class="globe" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><path d="M2 12h20M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>
        <svg class="compass" viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><polygon points="16.24 7.76 14.12 14.12 7.76 16.24 9.88 9.88 16.24 7.76"/></svg>
        <svg class="plane-bg" viewBox="0 0 24 24"><path d="M17.8 19.2 16 11l3.5-3.5C21 6 21.5 4 21 3c-1-.5-3 0-4.5 1.5L13 8 4.8 6.2c-.5-.1-.9.1-1.1.5l-.3.5c-.2.5-.1 1 .3 1.3L9 12l-2 3H4l-1 1 3 2 2 3 1-1v-3l3-2 3.5 5.3c.3.4.8.5 1.3.3l.5-.2c.4-.3.6-.7.5-1.2z"/></svg>
      </div>
      <div class="pass-header-content">
        <div class="pass-title">
          <div class="pass-icon">
            <svg viewBox="0 0 24 24"><path d="M17.8 19.2 16 11l3.5-3.5C21 6 21.5 4 21 3c-1-.5-3 0-4.5 1.5L13 8 4.8 6.2c-.5-.1-.9.1-1.1.5l-.3.5c-.2.5-.1 1 .3 1.3L9 12l-2 3H4l-1 1 3 2 2 3 1-1v-3l3-2 3.5 5.3c.3.4.8.5 1.3.3l.5-.2c.4-.3.6-.7.5-1.2z"/></svg>
          </div>
          <div class="pass-title-text">
            <span>Package</span>
            <h3><?= $sq_package_name['package_name'] ?><?= ' (' . $sq_package_name['package_code'] . ')' ?></h3>
          </div>
        </div>
        <div class="stamp">
          <svg viewBox="0 0 24 24"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg>
          <span>Approved</span>
        </div>
      </div>
    </div>

    <div class="perforation">
      <div class="perf-notch left"></div>
      <div class="perf-notch right"></div>
      <div class="perf-line"></div>
    </div>

    <div class="pass-content">
      <div class="details-grid">
        <div class="detail-card">
          <svg viewBox="0 0 24 24"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
          <span>Departure</span>
          <h5><?= get_date_user($sq_quotation['from_date'])?></h5>
        </div>
        <div class="detail-card">
          <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
          <span>Duration</span>
          <h5><?php echo $sq_quotation['total_days'] . 'N/' . ($sq_quotation['total_days'] + 1) . 'D' ?></h5>
        </div>
        <div class="detail-card">
          <svg viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
          <span>Travelers</span>
          <h5><?= $sq_quotation['total_passangers'] ?></h5>
        </div>
      </div>
    </div>

    <div class="barcode-footer">
      <div class="barcode" id="barcode"></div>
      <span><?= $sq_package_name['package_code']  ?></span>
    </div>
  </div>

<!-- Count queries -->
<?php
$sq_package_count = mysqli_num_rows(mysqlQuery("select * from  package_quotation_program where quotation_id='$quotation_id'"));
$sq_train_count = mysqli_num_rows(mysqlQuery("select * from package_tour_quotation_train_entries where quotation_id='$quotation_id'"));
$sq_plane_count = mysqli_num_rows(mysqlQuery("select * from package_tour_quotation_plane_entries where quotation_id='$quotation_id'"));
$sq_cruise_count = mysqli_num_rows(mysqlQuery("select * from package_tour_quotation_cruise_entries where quotation_id='$quotation_id'"));
$sq_hotel_count = mysqli_num_rows(mysqlQuery("select * from package_tour_quotation_hotel_entries where quotation_id='$quotation_id'"));
$sq_transport_count = mysqli_num_rows(mysqlQuery("select * from package_tour_quotation_transport_entries2 where quotation_id='$quotation_id'"));
$sq_exc_count = mysqli_num_rows(mysqlQuery("select * from package_tour_quotation_excursion_entries where quotation_id='$quotation_id'"));
?>
<?php if ($sq_hotel_count || $sq_plane_count || $sq_transport_count) 
{ ?>
  <!-- traveling Information -->
 <section class="section">
    <div class="section-header">
      <div class="section-icon">
        <svg viewBox="0 0 24 24"><path d="M19 21V5a2 2 0 0 0-2-2H7a2 2 0 0 0-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1v5m-4 0h4"/></svg>
      </div>
     <?php
      if ($sq_hotel_count) {
        $sq_package_type = mysqlQuery("select DISTINCT(package_type) from package_tour_quotation_hotel_entries where quotation_id='$quotation_id' order by '$sq_costing[sort_order]'");
        while ($row_hotel1 = mysqli_fetch_assoc($sq_package_type)) {

          $sq_package_type1 = mysqlQuery("select * from package_tour_quotation_hotel_entries where quotation_id='$quotation_id' and package_type='$row_hotel1[package_type]' order by package_type");
     
      ?>
      
      <div class="section-title">
        <h2>Accommodation Details <?= strtoupper($row_hotel1['package_type']) ?></h2>
        <p>Handpicked hotels for your comfort</p>
      </div>
    </div>
    <div class="hotel-cards">
    <?php
     while ($row_hotel = mysqli_fetch_assoc($sq_package_type1)) 
     {

                          $hotel_name = mysqli_fetch_assoc(mysqlQuery("select * from hotel_master where hotel_id='$row_hotel[hotel_name]'"));
                          $city_name = mysqli_fetch_assoc(mysqlQuery("select * from city_master where city_id='$row_hotel[city_name]'"));
                        ?>
    
      <div class="hotel-card">
        <div class="hotel-image">
          <svg viewBox="0 0 24 24"><path d="M19 21V5a2 2 0 0 0-2-2H7a2 2 0 0 0-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 0 1 1-1h2a1 1 0 0 1 1 1v5m-4 0h4"/></svg>
        </div>
        <div class="hotel-details">
          <h4><?php echo $hotel_name['hotel_name'] . $similar_text; ?></h4>
          <div class="hotel-location">
            <svg viewBox="0 0 24 24"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
            <span><?php echo $city_name['city_name']; ?></span>
          </div>
          <div class="hotel-tags">
            <span class="hotel-tag">5 Star</span>
            <span class="hotel-tag gold">MAP</span>
            <span class="hotel-tag"><?php echo $row_hotel['room_category']; ?></span>
          </div>
        </div>
        <div class="hotel-price">
           <p class="hotel-nights"> Check In</p>
           <p class=""><?= get_date_user($row_hotel['check_in']) ?></p>
           <p class="hotel-nights"> Check Out</p>
           <p class=""><?= get_date_user($row_hotel['check_out']) ?></p>
          <p class="hotel-nights">3 Nights</p>
        </div>
      </div>

    
    <?php
    }
    ?>
    </div>
    <?php
    }
      }
     ?>
     
     <?php
     if ($sq_plane_count) 
     { ?>
    
     <div class="hotel-cards" style="margin-top:15px;">
      <?php
                    $sq_plane = mysqlQuery("select * from package_tour_quotation_plane_entries where quotation_id='$quotation_id'");
                    while ($row_plane = mysqli_fetch_assoc($sq_plane)) {
                      $sq_airline = mysqli_fetch_assoc(mysqlQuery("select * from airline_master where airline_id='$row_plane[airline_name]'"));
                      $airline = ($row_plane['airline_name'] != '') ? $sq_airline['airline_name'] . ' (' . $sq_airline['airline_code'] . ')' : 'NA';
                    ?>
                    
      
      <div class="hotel-card">
         <div class="flight-path">
        <div class="location">
          <div class="location-icon from">
            <svg viewBox="0 0 24 24"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
          </div>
          <span>From</span>
          <h4><?= $row_plane['from_location'] ?></h4>
        </div>
        <div class="path-line">
          <div class="path-dot start"></div>
          <div class="path-plane">
            <svg viewBox="0 0 24 24"><path d="M17.8 19.2 16 11l3.5-3.5C21 6 21.5 4 21 3c-1-.5-3 0-4.5 1.5L13 8 4.8 6.2c-.5-.1-.9.1-1.1.5l-.3.5c-.2.5-.1 1 .3 1.3L9 12l-2 3H4l-1 1 3 2 2 3 1-1v-3l3-2 3.5 5.3c.3.4.8.5 1.3.3l.5-.2c.4-.3.6-.7.5-1.2z"/></svg>
          </div>
          <div class="path-dot end"></div>
        </div>
        <div class="location">
          <div class="location-icon to">
            <svg viewBox="0 0 24 24"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
          </div>
          <span>To</span>
          <h4 class="destination"><?= $row_plane['to_location'] ?></h4>
        </div>
      </div>

      </div>
        <?php
        }
        ?>
    </div>
     <?php
     }
     ?>
     
     
     <?php if ($sq_transport_count) 
     { ?>
     
     <section class="section">
    <div class="section-header">
      <div class="section-icon">
        <svg viewBox="0 0 24 24"><path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/><circle cx="7" cy="17" r="2"/><path d="M9 17h6"/><circle cx="17" cy="17" r="2"/></svg>
      </div>
      <div class="section-title">
        <h2>Transportation Schedule</h2>
        <p>Comfortable travel arrangements</p>
      </div>
    </div>

    <div class="transport-timeline">
        <?php
                    $count = 0;
                    $sq_hotel = mysqlQuery("select * from package_tour_quotation_transport_entries2 where quotation_id='$quotation_id'");
                    while ($row_hotel = mysqli_fetch_assoc($sq_hotel)) {
                      $transport_name = mysqli_fetch_assoc(mysqlQuery("select * from b2b_transfer_master where entry_id='$row_hotel[vehicle_name]'"));
                      // Pickup
                      if ($row_hotel['pickup_type'] == 'city') {
                        $row = mysqli_fetch_assoc(mysqlQuery("select city_id,city_name from city_master where city_id='$row_hotel[pickup]'"));
                        $pickup = $row['city_name'];
                      } else if ($row_hotel['pickup_type'] == 'hotel') {
                        $row = mysqli_fetch_assoc(mysqlQuery("select hotel_id,hotel_name from hotel_master where hotel_id='$row_hotel[pickup]'"));
                        $pickup = $row['hotel_name'];
                      } else {
                        $row = mysqli_fetch_assoc(mysqlQuery("select airport_name, airport_code, airport_id from airport_master where airport_id='$row_hotel[pickup]'"));
                        $airport_nam = clean($row['airport_name']);
                        $airport_code = clean($row['airport_code']);
                        $pickup = $airport_nam . " (" . $airport_code . ")";
                      }
                      //Drop-off
                      if ($row_hotel['drop_type'] == 'city') {
                        $row = mysqli_fetch_assoc(mysqlQuery("select city_id,city_name from city_master where city_id='$row_hotel[drop]'"));
                        $drop = $row['city_name'];
                      } else if ($row_hotel['drop_type'] == 'hotel') {
                        $row = mysqli_fetch_assoc(mysqlQuery("select hotel_id,hotel_name from hotel_master where hotel_id='$row_hotel[drop]'"));
                        $drop = $row['hotel_name'];
                      } else {
                        $row = mysqli_fetch_assoc(mysqlQuery("select airport_name, airport_code, airport_id from airport_master where airport_id='$row_hotel[drop]'"));
                        $airport_nam = clean($row['airport_name']);
                        $airport_code = clean($row['airport_code']);
                        $drop = $airport_nam . " (" . $airport_code . ")";
                      }
                    ?>
        
      <div class="transport-item">
        <div class="transport-header">
          <div class="transport-day">
            <span class="day-badge">Day 1</span>
            <span class="transport-date"><?= date('d-m-Y', strtotime($row_hotel['start_date'])) ?></span>
          </div>
          <div class="transport-vehicle">
            <svg viewBox="0 0 24 24"><path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/><circle cx="7" cy="17" r="2"/><path d="M9 17h6"/><circle cx="17" cy="17" r="2"/></svg>
            <span><?= $transport_name['vehicle_name'] . $similar_text ?></span>
          </div>
        </div>
        <div class="transport-route">
          <div class="route-point pickup">
            <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><path d="m9 12 2 2 4-4"/></svg>
            <span><?= $pickup ?></span>
          </div>
          <div class="route-arrow"></div>
          <div class="route-point drop">
            <svg viewBox="0 0 24 24"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
            <span><?= $drop ?></span>
          </div>
        </div>
      </div>
<?php
}
?>
    </div>
  </section>
     
     <?php
     }
     ?>
  </section>

 
 
<?php } ?>
<?php if ($sq_cruise_count || $sq_exc_count || $sq_train_count) 
{ ?>
  <!-- traveling Information -->
  <section class="pageSection main_block">
    <!-- background Image -->
    <img src="<?= BASE_URL ?>images/quotation/p5/pageBGF.jpg" class="img-responsive pageBGImg">

    <section class="travelingDetails main_block mg_tp_30 pageSectionInner">

      <?php if ($sq_train_count) { ?>
        <!-- Train -->
        <section class="transportDetailsPanel transportDetailsleft main_block mg_tp_20">
          <div class="travsportInfoBlock">
            <div class="transportIcon">
              <img src="<?= BASE_URL ?>images/quotation/p4/TI_train.png" class="img-responsive">
            </div>
            <div class="transportDetails">
              <div class="table-responsive">
                <table class="table tableTrnasp no-marg" id="tbl_emp_list">
                  <thead>
                    <tr class="table-heading-row">
                      <th style="font-size: 15px !important;">From_Location</th>
                      <th style="font-size: 15px !important;">To_Location</th>
                      <th style="font-size: 15px !important;">Class</th>
                      <th style="font-size: 15px !important;">Departure_D/T</th>
                      <th style="font-size: 15px !important;">Arrival_D/T</th>
                    </tr>
                  </thead>
                  <tbody>
                    <?php
                    $sq_train = mysqlQuery("select * from package_tour_quotation_train_entries where quotation_id='$quotation_id'");
                    while ($row_train = mysqli_fetch_assoc($sq_train)) {
                    ?>
                      <tr>
                        <td><?= $row_train['from_location'] ?></td>
                        <td><?= $row_train['to_location'] ?></td>
                        <td><?php echo ($row_train['class'] != '') ? $row_train['class'] : 'NA'; ?></td>
                        <td><?= get_datetime_user($row_train['departure_date']) ?></td>
                        <td><?= get_datetime_user($row_train['arrival_date']) ?></td>
                      </tr>
                    <?php } ?>
                  </tbody>
                </table>
              </div>
            </div>
          </div>
        </section>
      <?php } ?>
      <?php if ($sq_cruise_count) { ?>
        <!-- Cruise -->
        <section class="transportDetailsPanel transportDetailsleft main_block mg_tp_10">
          <div class="travsportInfoBlock">
            <div class="transportIcon">
              <img src="<?= BASE_URL ?>images/quotation/p4/TI_cruise.png" class="img-responsive">
            </div>

            <div class="transportDetails">
              <div class="table-responsive">
                <table class="table tableTrnasp no-marg" id="tbl_emp_list">
                  <thead>
                    <tr class="table-heading-row">
                      <th style="font-size: 15px !important;">Departure_D/T</th>
                      <th style="font-size: 15px !important;">Arrival_D/T</th>
                      <th style="font-size: 15px !important;">Route</th>
                      <th style="font-size: 15px !important;">Cabin</th>
                      <th style="font-size: 15px !important;">Sharing</th>
                    </tr>
                  </thead>
                  <tbody>
                    <?php
                    $sq_cruise = mysqlQuery("select * from package_tour_quotation_cruise_entries where quotation_id='$quotation_id'");
                    while ($row_cruise = mysqli_fetch_assoc($sq_cruise)) {
                    ?>
                      <tr>
                        <td><?= get_datetime_user($row_cruise['dept_datetime']) ?></td>
                        <td><?= get_datetime_user($row_cruise['arrival_datetime']) ?></td>
                        <td><?= $row_cruise['route'] ?></td>
                        <td><?= $row_cruise['cabin'] ?></td>
                        <td><?= $row_cruise['sharing'] ?></td>
                      </tr>
                    <?php } ?>
                  </tbody>
                </table>
              </div>
            </div>
          </div>
        </section>
      <?php } ?>
      <?php if ($sq_exc_count) { ?>
        <!-- Excursion -->
        <section class="transportDetailsPanel transportDetailsleft main_block mg_tp_10">
          <div class="travsportInfoBlock">
            <div class="transportIcon">
              <img src="<?= BASE_URL ?>images/quotation/p4/TI_excursion.png" class="img-responsive">
            </div>

            <div class="transportDetails">
              <div class="table-responsive">
                <table class="table no-marg tableTrnasp">
                  <thead>
                    <tr class="table-heading-row">
                      <th style="font-size: 15px !important;">City </th>
                      <th style="font-size: 15px !important;">Activity Date/Time</th>
                      <th style="font-size: 15px !important;">Activity Name</th>
                      <th style="font-size: 15px !important;">Transfer Option</th>
                      <th style="font-size: 15px !important;">Adult</th>
                      <th style="font-size: 15px !important;">CWB</th>
                      <th style="font-size: 15px !important;">CWOB</th>
                      <th style="font-size: 15px !important;">Infant</th>
                      <th style="font-size: 15px !important;">Vehicle</th>
                    </tr>
                  </thead>
                  <tbody>
                    <?php
                    $count = 0;
                    $sq_ex = mysqlQuery("select * from package_tour_quotation_excursion_entries where quotation_id='$quotation_id'");
                    while ($row_ex = mysqli_fetch_assoc($sq_ex)) {
                      $sq_city = mysqli_fetch_assoc(mysqlQuery("select * from city_master where city_id='$row_ex[city_name]'"));
                      $sq_ex_name = mysqli_fetch_assoc(mysqlQuery("select * from excursion_master_tariff where entry_id='$row_ex[excursion_name]'"));
                    ?>
                      <tr>
                        <td><?= $sq_city['city_name'] ?></td>
                        <td><?= get_datetime_user($row_ex['exc_date']) ?></td>
                        <td><?= $sq_ex_name['excursion_name'] ?></td>
                        <td><?= $row_ex['transfer_option'] ?></td>
                        <td><?= $row_ex['adult'] ?></td>
                        <td><?= $row_ex['chwb'] ?></td>
                        <td><?= $row_ex['chwob'] ?></td>
                        <td><?= $row_ex['infant'] ?></td>
                        <td><?= $row_ex['vehicles'] ?></td>
                      </tr>
                    <?php }  ?>
                  </tbody>
                </table>
              </div>
            </div>
          </div>
        </section>
      <?php } ?>
    </section>
  </section>
<?php } ?>





<!-- Inclusion -->
<?php if ($sq_quotation['inclusions'] != '' && $sq_quotation['inclusions'] != ' ' && $sq_quotation['inclusions'] != '<div><br></div>' || ($sq_quotation['exclusions'] != '' && $sq_quotation['exclusions'] != ' ' && $sq_quotation['exclusions'] != '<div><br></div>')) 
{ ?>

 <section class="section">
    <div class="section-header">
      <div class="section-icon">
        <svg viewBox="0 0 24 24"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/><polyline points="10 9 9 9 8 9"/></svg>
      </div>
      <div class="section-title">
        <h2>Package Inclusions & Exclusions</h2>
        <p>What's covered in your package</p>
      </div>
    </div>


    <div class="inc-exc-grid">
        <?php if ($sq_quotation['inclusions'] != '' && $sq_quotation['inclusions'] != ' ' && $sq_quotation['inclusions'] != '<div><br></div>') { ?>
      <div class="inc-exc-box inclusions">
        <div class="inc-exc-header">
          <svg viewBox="0 0 24 24"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg>
          <h4>Inclusions</h4>
        </div>
        
        <ul class="inc-exc-list">
         <?= $sq_quotation['inclusions'] ?>
        </ul>
      </div>
<?php } ?>

<?php if ($sq_quotation['exclusions'] != '' && $sq_quotation['exclusions'] != ' ' && $sq_quotation['exclusions'] != '<div><br></div>') { ?>
      <div class="inc-exc-box exclusions">
        <div class="inc-exc-header">
          <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>
          <h4>Exclusions</h4>
        </div>
        <ul class="inc-exc-list">
        <?= $sq_quotation['exclusions'] ?>
        </ul>
      </div>
      <?php } ?>
    </div>
    
    
  </section>



<?php } ?>




<!-- Itinerary -->
<?php
$count = 1;
$i = 0;
$dates = (array) get_dates_for_package_itineary($_GET['quotation_id']);


while ($row_itinarary = mysqli_fetch_assoc($sq_package_program)) {

  $date_format = isset($dates[$i]) ? $dates[$i] : 'NA';
  $sq_day_image = mysqli_fetch_assoc(mysqlQuery("select * from package_tour_quotation_images where quotation_id='$row_itinarary[quotation_id]'"));
  $day_url1 = explode(',', $sq_day_image['image_url']);
  $daywise_image = 'http://itourscloud.com/quotation_format_images/dummy-image.jpg';
  for ($count1 = 0; $count1 < sizeof($day_url1); $count1++) {
    $day_url2 = explode('=', $day_url1[$count1]);
    if (isset($day_url2[1]) && $day_url2[1] == $row_itinarary['day_count'] && isset($day_url2[0]) && $day_url2[0] == $row_itinarary['package_id']) {
      $daywise_image = $day_url2[2];
    }
  }
  if ($checkPageEnd % 100 == 0 || $checkPageEnd == 0) {
    $go = $checkPageEnd + 1;
    $flag = 0;
?>
    <section class="section">
    
        <?php if ($checkPageEnd == 0 && $sq_dest['link'] != '') { ?>
          <!-- <div class="vitinerary_div" style="margin-bottom:20px!important;">
            <h6>Destination Guide Video</h6>
            <img src="<?php echo BASE_URL . 'images/quotation/youtube-icon.png'; ?>" class="itinerary-img img-responsive"><br />
            <a href="<?= $sq_dest['link'] ?>" class="no-marg" target="_blank"></a>
          </div> -->
    <div class="itinerary-header">
      <div class="passport-book">
        <svg viewBox="0 0 24 24"><path d="M5 4v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8.342a2 2 0 0 0-.602-1.43l-4.44-4.342A2 2 0 0 0 14.56 2H7a2 2 0 0 0-2 2z"/><path d="M9 13h6"/><path d="M9 17h6"/><path d="M13 2v5a1 1 0 0 0 1 1h5"/></svg>
      </div>      
       <div class="itinerary-header-text">
        <h2>Day-wise Itinerary</h2>
        <p>Your passport to adventure</p>
      </div>
      </div>

 <div class="itinerary-days">
      <?php }
      }
      ?>
     
      <!-- Day 1 -->
      <div class="itinerary-day">
        <div class="itinerary-day-header">
          <!-- Stamp -->
          <div class="day-stamp">
            <span>D-<?= $count ?></span>
            <small>Visited</small>
          </div>
          <div class="day-header-content">
            <div class="day-badge">
              <span><?= $count ?></span>
            </div>
            <div class="day-info-text">
              <small><?= $date_format ?></small>
              <div class="day-highlight">
                <svg viewBox="0 0 24 24"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>
                <h4>  <?= $row_itinarary['attraction'] ?></h4>
              </div>
            </div>
          </div>
        </div>
        <div class="itinerary-day-content">
          <div class="day-description">
            <svg viewBox="0 0 24 24"><path d="M23 19a2 2 0 0 1-2 2H3a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h4l2-3h6l2 3h4a2 2 0 0 1 2 2z"/><circle cx="12" cy="13" r="4"/></svg>
            <p> <?= $row_itinarary['day_wise_program'] ?></p>
          </div>
          <div class="day-footer-info">
            <div class="info-pill overnight">
              <svg viewBox="0 0 24 24"><path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"/></svg>
              <span><?= $row_itinarary['stay'] ?></span>
            </div>
            <div class="info-pill meals">
              <svg viewBox="0 0 24 24"><path d="M3 2v7c0 1.1.9 2 2 2h4a2 2 0 0 0 2-2V2"/><path d="M7 2v20"/><path d="M21 15V2v0a5 5 0 0 0-5 5v6c0 1.1.9 2 2 2h3Zm0 0v7"/></svg>
              <span><?= $row_itinarary['meal_plan'] ?></span>
            </div>
          </div>
        </div>
      </div>

     
      

      <?php
      if ($go == $checkPageEnd) {
        $flag = 1;
      ?>
     
  
  <?php
      }
      $count++;
      $i++;
      $checkPageEnd++;
    }
    if ($flag == 0) {
  ?>
   </div>
 
<?php } ?>
</section>






  <section class="section">
    <div class="pricing-header">
      <div class="pricing-icon-wrap">
        <div class="pricing-icon">
          <svg viewBox="0 0 24 24"><path d="M19 7V4a1 1 0 0 0-1-1H5a2 2 0 0 0 0 4h15a1 1 0 0 1 1 1v4h-3a2 2 0 0 0 0 4h3a1 1 0 0 0 1-1v-2a1 1 0 0 0-1-1"/><path d="M3 5v14a2 2 0 0 0 2 2h15a1 1 0 0 0 1-1v-4"/></svg>
        </div>
        <div class="pricing-badge">
          <svg viewBox="0 0 24 24"><path d="M2 9a3 3 0 0 1 0 6v2a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2v-2a3 3 0 0 1 0-6V7a2 2 0 0 0-2-2H4a2 2 0 0 0-2 2Z"/></svg>
        </div>
      </div>
      <div class="pricing-header-text">
        <h2>Pricing Details</h2>
        <p>Transparent and competitive rates</p>
      </div>
    </div>

     <?php
      if ($sq_quotation['costing_type'] == 1) 
      { 
      
                  $sq_costing1 = mysqlQuery("select * from package_tour_quotation_costing_entries where quotation_id='$quotation_id' order by sort_order");
                  while ($sq_costing = mysqli_fetch_assoc($sq_costing1)) {

                    $basic_cost = $sq_costing['basic_amount'];
                    $service_charge = $sq_costing['service_charge'];
                    $service_tax_amount = 0;
                    $tax_show = '';
                    $bsmValues = json_decode($sq_costing['bsmValues'], true);

                    $discount_in = $sq_costing['discount_in'];
                    $discount = $sq_costing['discount'];
                    if ($discount_in == 'Percentage') {
                      $act_discount = (float)($service_charge) * (float)($discount) / 100;
                    } else {
                      $act_discount = ($service_charge != 0) ? $discount : 0;
                    }
                    $service_charge = $service_charge - (float)($act_discount);
                    $tour_cost = $basic_cost + $service_charge;
                    $name = '';
                    if ($sq_costing['service_tax_subtotal'] !== 0.00 && ($sq_costing['service_tax_subtotal']) !== '') {
                      $service_tax_subtotal1 = explode(',', $sq_costing['service_tax_subtotal']);
                      for ($i = 0; $i < sizeof($service_tax_subtotal1); $i++) {
                        $service_tax = explode(':', $service_tax_subtotal1[$i]);
                        $service_tax_amount = (float)($service_tax_amount) + (float)($service_tax[2]);
                        // $name .= $service_tax[0] . $service_tax[1] . ', ';
                      }
                    }
                    if (isset($bsmValues[0]['tcsper']) && $bsmValues[0]['tcsper'] != 'NaN') {
                      $tcsper = $bsmValues[0]['tcsper'];
                      $tcsvalue = $bsmValues[0]['tcsvalue'];
                    } else {
                      $tcsper = 0;
                      $tcsvalue = 0;
                    }
                    $tcs_amount_show = currency_conversion($currency, $sq_quotation['currency_code'], $tcsvalue);

                    $service_tax_amount_show = currency_conversion($currency, $sq_quotation['currency_code'], $service_tax_amount);
                    $quotation_cost = (float)($basic_cost) + (float)($service_charge) + (float)($service_tax_amount) + (float)($sq_quotation['train_cost']) + (float)($sq_quotation['cruise_cost']) + (float)($sq_quotation['flight_cost']) + (float)($sq_quotation['visa_cost']) + (float)($sq_quotation['guide_cost']) + (float)($sq_quotation['misc_cost']) + (float)($tcsvalue);
                    // $quotation_cost = ceil($quotation_cost);
                    // $quotation_cost = floor($quotation_cost);
                    ////////////////Currency conversion ////////////
                    $currency_amount1 = currency_conversion($currency, $sq_quotation['currency_code'], $quotation_cost);
                    $act_tour_cost = (float)($quotation_cost) - (float)($service_charge) + (float)($sq_costing['service_charge']);
                    // $act_tour_cost = ceil($act_tour_cost);
                    $act_tour_cost_camount = ($discount != 0) ? currency_conversion($currency, $sq_quotation['currency_code'], $act_tour_cost) : '';

                    $newBasic = currency_conversion($currency, $sq_quotation['currency_code'], $tour_cost);
                    $travel_cost = (float)($sq_quotation['train_cost']) + (float)($sq_quotation['flight_cost']) + (float)($sq_quotation['cruise_cost']) + (float)($sq_quotation['visa_cost']) + (float)($sq_quotation['guide_cost']) + (float)($sq_quotation['misc_cost']);
                    $travel_cost = currency_conversion($currency, $sq_quotation['currency_code'], $travel_cost);
                  ?>
            <!-- Package Badge -->
            <div class="package-badge-wrap">
              <div class="package-badge">
                <div class="package-badge-dot left"></div>
                <div class="package-badge-content">
                  <svg viewBox="0 0 24 24"><path d="M12 2 2 7l10 5 10-5-10-5Z"/><path d="m2 17 10 5 10-5"/><path d="m2 12 10 5 10-5"/></svg>
                  <span><?php echo $sq_costing['package_type'] ?></span>
                </div>
                <div class="package-badge-dot right"></div>
              </div>
            </div>
        
            <!-- Price Cards -->
            <div class="pricing-cards">
                
              <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Tour Cost</p>
                  <p class="price-card-value"><?= $newBasic ?></p>
                </div>
              </div>
              <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Tax</p>
                  <p class="price-card-value"><?= str_replace(',', '', $name) . $service_tax_amount_show ?></p>
                </div>
              </div>
              <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Tcs</p>
                  <p class="price-card-value"><?= $tcs_amount_show ?></p>
                </div>
              </div>
              <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                 <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Travel<br>Other</p>
                  <p class="price-card-value"><?= $travel_cost ?></p>
                </div>
              </div>
             <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                 <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Total<br>Cost</p>
                  <p class="price-card-value"><?= $currency_amount1 . ' <s>' . $act_tour_cost_camount . '</s>' ?></p>
                </div>
              </div>
             
             
            </div>
    
        <?php
        
          }
          
          }

      else {
        $sq_costing1 = mysqlQuery("select * from package_tour_quotation_costing_entries where quotation_id='$quotation_id'  order by sort_order");
        while ($sq_costing = mysqli_fetch_assoc($sq_costing1)) {

          $service_charge = $sq_costing['service_charge'];
          $discount_in = $sq_costing['discount_in'];
          $discount = $sq_costing['discount'];
          if ($discount_in == 'Percentage') {
            $act_discount = (float)($service_charge) * (float)($discount) / 100;
          } else {
            $act_discount = ($service_charge != 0) ? $discount : 0;
          }
          $service_charge = $service_charge - (float)($act_discount);
          $total_pax = (float)($sq_quotation['total_adult']) + (float)($sq_quotation['children_with_bed']) + (float)($sq_quotation['children_without_bed']) + (float)($sq_quotation['total_infant']);
          $per_service_charge = (float)($service_charge) / (float)($total_pax);
          $o_per_service_charge = (float)($sq_costing['service_charge']) / (float)($total_pax);

          $adult_cost = ($sq_quotation['total_adult'] != '0') ? currency_conversion($currency, $sq_quotation['currency_code'], ((float)($sq_costing['adult_cost'] + (float)($per_service_charge)))) : currency_conversion($currency, $sq_quotation['currency_code'], 0);
          $child_with = ($sq_quotation['children_with_bed'] != '0') ? currency_conversion($currency, $sq_quotation['currency_code'], ((float)($sq_costing['child_with'] + (float)($per_service_charge)))) : currency_conversion($currency, $sq_quotation['currency_code'], 0);
          $child_without = ($sq_quotation['children_without_bed'] != '0') ? currency_conversion($currency, $sq_quotation['currency_code'], ((float)($sq_costing['child_without'] + (float)($per_service_charge)))) : currency_conversion($currency, $sq_quotation['currency_code'], 0);
          $infant_cost = ($sq_quotation['total_infant'] != '0') ? currency_conversion($currency, $sq_quotation['currency_code'], ((float)($sq_costing['infant_cost'] + (float)($per_service_charge)))) : currency_conversion($currency, $sq_quotation['currency_code'], 0);

          // Without currency
          $adult_costw = ($sq_quotation['total_adult'] != '0') ? ((float)($sq_costing['adult_cost'] + (float)($per_service_charge)) * intval($sq_quotation['total_adult'])) : 0;
          $child_withw = ($sq_quotation['children_with_bed'] != '0') ? ((float)($sq_costing['child_with'] + (float)($per_service_charge)) * intval($sq_quotation['children_with_bed'])) : 0;
          $child_withoutw = ($sq_quotation['children_without_bed'] != '0') ? ((float)($sq_costing['child_without'] + (float)($per_service_charge)) * intval($sq_quotation['children_without_bed'])) : 0;
          $infant_costw = ($sq_quotation['total_infant'] != '0') ? ((float)($sq_costing['infant_cost'] + (float)($per_service_charge)) * intval($sq_quotation['total_infant'])) : 0;
          $o_adult_costw = ($sq_quotation['total_adult'] != '0') ? ((float)($sq_costing['adult_cost'] + (float)($o_per_service_charge)) * intval($sq_quotation['total_adult'])) : 0;
          $o_child_withw = ($sq_quotation['children_with_bed'] != '0') ? ((float)($sq_costing['child_with'] + (float)($o_per_service_charge)) * intval($sq_quotation['children_with_bed'])) : 0;
          $o_child_withoutw = ($sq_quotation['children_without_bed'] != '0') ? ((float)($sq_costing['child_without'] + (float)($o_per_service_charge)) * intval($sq_quotation['children_without_bed'])) : 0;
          $o_infant_costw = ($sq_quotation['total_infant'] != '0') ? ((float)($sq_costing['infant_cost'] + (float)($o_per_service_charge)) * intval($sq_quotation['total_infant'])) : 0;

          $service_tax_amount = 0;
          $tax_show = '';
          $bsmValues = json_decode($sq_costing['bsmValues'], true);

          if (isset($bsmValues[0]['tcsper']) && $bsmValues[0]['tcsper'] != 'NaN') {
            $tcsper = $bsmValues[0]['tcsper'];
            $tcsvalue = $bsmValues[0]['tcsvalue'];
          } else {
            $tcsper = 0;
            $tcsvalue = 0;
          }
          $name = '';
          if ($sq_costing['service_tax_subtotal'] !== 0.00 && ($sq_costing['service_tax_subtotal']) !== '') {
            $service_tax_subtotal1 = explode(',', $sq_costing['service_tax_subtotal']);
            for ($i = 0; $i < sizeof($service_tax_subtotal1); $i++) {
              $service_tax = explode(':', $service_tax_subtotal1[$i]);
              $service_tax_amount = (float)($service_tax_amount) + (float)($service_tax[2]);
              $name .= $service_tax[0] . $service_tax[1] . ', ';
            }
          }
          $service_tax_amount_show = currency_conversion($currency, $sq_quotation['currency_code'], $service_tax_amount);

          $total_child = (float)($sq_quotation['children_with_bed']) + (float)($sq_quotation['children_without_bed']);

          $quotation_cost = (float)($adult_costw) + (float)($child_withw) + (float)($child_withoutw) + (float)($infant_costw);
          $o_quotation_cost = (float)($o_adult_costw) + (float)($o_child_withw) + (float)($o_child_withoutw) + (float)($o_infant_costw);

          $other_cost = $service_tax_amount + $sq_quotation['visa_cost'] + $sq_quotation['guide_cost'] + $sq_quotation['misc_cost'];

          // Flight pp cost
          $adult_flight_cost = ($sq_quotation['total_adult'] != '0') ? $sq_quotation['flight_acost'] * intval($sq_quotation['total_adult']) : 0;
          $child_flight_cost = ($sq_quotation['children_with_bed'] != '0') ? $sq_quotation['flight_ccost'] * intval($sq_quotation['children_with_bed']) : 0;
          $child_flight_cost += ($sq_quotation['children_without_bed'] != '0') ? $sq_quotation['flight_ccost'] * intval($sq_quotation['children_without_bed']) : 0;
          $infant_flight_cost = ($sq_quotation['total_infant'] != '0') ? $sq_quotation['flight_icost'] * intval($sq_quotation['total_infant']) : 0;
          // Train pp cost
          $adult_train_cost = ($sq_quotation['total_adult'] != '0') ? $sq_quotation['train_acost'] * intval($sq_quotation['total_adult']) : 0;
          $child_train_cost = ($sq_quotation['children_with_bed'] != '0') ? $sq_quotation['train_ccost'] * intval($sq_quotation['children_with_bed']) : 0;
          $child_train_cost += ($sq_quotation['children_without_bed'] != '0') ? $sq_quotation['train_ccost'] * intval($sq_quotation['children_without_bed']) : 0;
          $infant_train_cost = ($sq_quotation['total_infant'] != '0') ? $sq_quotation['train_icost'] * intval($sq_quotation['total_infant']) : 0;
          // Cruise pp cost
          $adult_cruise_cost = ($sq_quotation['total_adult'] != '0') ? $sq_quotation['cruise_acost'] * intval($sq_quotation['total_adult']) : 0;
          $child_cruise_cost = ($sq_quotation['children_with_bed'] != '0') ? $sq_quotation['cruise_ccost'] * intval($sq_quotation['children_with_bed']) : 0;
          $child_cruise_cost += ($sq_quotation['children_without_bed'] != '0') ? $sq_quotation['cruise_ccost'] * intval($sq_quotation['children_without_bed']) : 0;
          $infant_cruise_cost = ($sq_quotation['total_infant'] != '0') ? $sq_quotation['cruise_icost'] * intval($sq_quotation['total_infant']) : 0;

          $travel_cost = ($sq_plane_count > 0) ? (float)($adult_flight_cost) + (float)($child_flight_cost) + (float)($infant_flight_cost) : 0;
          $travel_cost += ($sq_train_count > 0) ? (float)($adult_train_cost) + (float)($child_train_cost) + (float)($infant_train_cost) : 0;
          $travel_cost += ($sq_cruise_count > 0) ? (float)($adult_cruise_cost) + (float)($child_cruise_cost) + (float)($infant_cruise_cost) : 0;



          $train_cost_a = $sq_quotation['train_acost'] * intval($sq_quotation['total_adult']);
          $train_cost_cw = $sq_quotation['train_ccost'] * intval($sq_quotation['children_with_bed']);
          $train_cost_cwo =  $sq_quotation['train_ccost'] * intval($sq_quotation['children_without_bed']);
          $train_cost_i = $sq_quotation['train_icost'] * intval($sq_quotation['total_infant']);

          $train_total_cost = ($sq_train_count > 0) ? $train_cost_a + $train_cost_cw + $train_cost_cwo + $train_cost_i : 0;
          // flight cost
          $flight_cost_a = $sq_quotation['flight_acost'] * intval($sq_quotation['total_adult']);
          $flight_cost_cw = $sq_quotation['flight_ccost'] * intval($sq_quotation['children_with_bed']);
          $flight_cost_cwo =  $sq_quotation['flight_ccost'] * intval($sq_quotation['children_without_bed']);
          $flight_cost_i = $sq_quotation['flight_icost'] * intval($sq_quotation['total_infant']);

          $flight_total_cost = ($sq_plane_count > 0) ? $flight_cost_a + $flight_cost_cw + $flight_cost_cwo + $flight_cost_i : 0;
          // Cruise cost


          $cruise_cost_a = $sq_quotation['cruise_acost'] * intval($sq_quotation['total_adult']);
          $cruise_cost_cw = $sq_quotation['cruise_ccost'] * intval($sq_quotation['children_with_bed']);
          $cruise_cost_cwo =  $sq_quotation['cruise_ccost'] * intval($sq_quotation['children_without_bed']);
          $cruise_cost_i = $sq_quotation['cruise_icost'] * intval($sq_quotation['total_infant']);

          $cruise_total_cost = ($sq_cruise_count > 0) ? $cruise_cost_a + $cruise_cost_cw + $cruise_cost_cwo + $cruise_cost_i : 0;



          $quotation_cost = (float)($quotation_cost) +  (float)($train_total_cost) + (float)($flight_total_cost) + (float)($cruise_total_cost) + (float)($other_cost) + (float)($tcsvalue);
          // $quotation_cost = ceil($quotation_cost);
          $currency_amount1 = currency_conversion($currency, $sq_quotation['currency_code'], $quotation_cost);
          $tcs_show1 = currency_conversion($currency, $sq_quotation['currency_code'], $tcsvalue);
          $o_quotation_cost = (float)($o_quotation_cost) +  (float)($train_total_cost) + (float)($flight_total_cost) + (float)($cruise_total_cost) + (float)($other_cost) + (float)($tcsvalue);
          // $o_quotation_cost = ceil($o_quotation_cost);
          $act_tour_cost_camount = ($discount != 0) ? currency_conversion($currency, $sq_quotation['currency_code'], $o_quotation_cost) : ''; ?>
          
          
          
            <div class="package-badge-wrap">
              <div class="package-badge">
                <div class="package-badge-dot left"></div>
                <div class="package-badge-content">
                  <svg viewBox="0 0 24 24"><path d="M12 2 2 7l10 5 10-5-10-5Z"/><path d="m2 17 10 5 10-5"/><path d="m2 12 10 5 10-5"/></svg>
                  <span><?php echo $sq_costing['package_type'] ?></span>
                </div>
                <div class="package-badge-dot right"></div>
              </div>
            </div>
        
            <!-- Price Cards -->
            <div class="pricing-cards">
                
              <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">ADULT</p>
                  <p class="price-card-value"><?= $adult_cost ?></p>
                </div>
              </div>
              <div class="price-card cwnb">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">CWB</p>
                  <p class="price-card-value"><?= $child_with ?></p>
                </div>
              </div>
              <div class="price-card cwnb">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">CWOB</p>
                  <p class="price-card-value"><?= $child_without ?></p>
                </div>
              </div>
              <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                 <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">INFANT</p>
                  <p class="price-card-value"><?= $infant_cost ?></p>
                </div>
              </div>
              <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                 <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">TAX</p>
                  <p class="price-card-value"><?= str_replace(',', '', $name) . '<b>' . $service_tax_amount_show . '</b>' ?></p>
                </div>
              </div>
              <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                 <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">TCS</p>
                  <p class="price-card-value"><?= $tcs_show1 ?></p>
                </div>
              </div>
              <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                 <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Visa</p>
                  <p class="price-card-value"><?= currency_conversion($currency, $sq_quotation['currency_code'], $sq_quotation['visa_cost']) ?></p>
                </div>
              </div>
              <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                 <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Guide</p>
                  <p class="price-card-value"><?= currency_conversion($currency, $sq_quotation['currency_code'], $sq_quotation['guide_cost'])  ?></p>
                </div>
              </div>
                <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                 <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Misc</p>
                  <p class="price-card-value"><?= currency_conversion($currency, $sq_quotation['currency_code'], $sq_quotation['misc_cost'])  ?></p>
                </div>
              </div>
            </div>
          
          <?php
           if ($sq_plane_count > 0 || $sq_train_count > 0 || $sq_cruise_count > 0) { 
               
                if ($sq_plane_count > 0) { ?>
                
                 <div class="pricing-cards">
                
               <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Travel_Type</p>
                  <p class="price-card-value"> Flight </p>
                </div>
              </div>
              
               <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Adult(PP)</p>
                  <p class="price-card-value"> <?= $sq_quotation['total_adult'] != 0 ? currency_conversion($currency, $sq_quotation['currency_code'], (float)($sq_quotation['flight_acost'])) : currency_conversion($currency, $sq_quotation['currency_code'], (float)(0)) ?> </p>
                </div>
              </div>
              
               <div class="price-card cweb">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Child(PP)</p>
                  <p class="price-card-value"> <?= ($sq_quotation['children_with_bed'] != 0 || $sq_quotation['children_without_bed'] != 0) ? currency_conversion($currency, $sq_quotation['currency_code'], (float)($sq_quotation['flight_ccost'])) : currency_conversion($currency, $sq_quotation['currency_code'], (float)(0))  ?> </p>
                </div>
              </div>
              
               <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Infant(PP)</p>
                  <p class="price-card-value"> <?= $sq_quotation['total_infant'] != 0 ? currency_conversion($currency, $sq_quotation['currency_code'], (float)($sq_quotation['flight_icost'])) : currency_conversion($currency, $sq_quotation['currency_code'], (float)(0))  ?> </p>
                </div>
              </div>
                </div>
                
                <?php
                }
                
                
                 if ($sq_train_count > 0) { ?>
                
                 <div class="pricing-cards">
                
               <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Travel_Type</p>
                  <p class="price-card-value"> Train </p>
                </div>
              </div>
              
               <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Adult(PP)</p>
                  <p class="price-card-value"> <?= $sq_quotation['total_adult'] != 0 ? currency_conversion($currency, $sq_quotation['currency_code'], (float)($sq_quotation['train_acost'])) : currency_conversion($currency, $sq_quotation['currency_code'], (float)(0)) ?> </p>
                </div>
              </div>
              
               <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Child(PP)</p>
                  <p class="price-card-value"><?= ($sq_quotation['children_with_bed'] != 0  || $sq_quotation['children_without_bed'] != 0) ? currency_conversion($currency, $sq_quotation['currency_code'], (float)($sq_quotation['train_ccost'])) : currency_conversion($currency, $sq_quotation['currency_code'], (float)(0)) ?> </p>
                </div>
              </div>
              
               <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Infant(PP)</p>
                  <p class="price-card-value"> <?= $sq_quotation['total_infant'] != 0 ? currency_conversion($currency, $sq_quotation['currency_code'], (float)($sq_quotation['train_icost'])) : currency_conversion($currency, $sq_quotation['currency_code'], (float)(0)) ?> </p>
                </div>
              </div>
                </div>
                
                <?php
                }
                
                 if ($sq_cruise_count > 0) { ?>
                
                 <div class="pricing-cards">
                
               <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Travel_Type</p>
                  <p class="price-card-value"> Cruise </p>
                </div>
              </div>
              
               <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Adult(PP)</p>
                  <p class="price-card-value"> <?= $sq_quotation['total_adult'] != 0 ? currency_conversion($currency, $sq_quotation['currency_code'], (float)($sq_quotation['cruise_acost'])) : currency_conversion($currency, $sq_quotation['currency_code'], (float)(0)) ?></p>
                </div>
              </div>
              
               <div class="price-card cweb">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Child(PP)</p>
                  <p class="price-card-value"><?= ($sq_quotation['children_with_bed'] != 0  || $sq_quotation['children_without_bed'] != 0) ? currency_conversion($currency, $sq_quotation['currency_code'], (float)($sq_quotation['cruise_ccost'])) : currency_conversion($currency, $sq_quotation['currency_code'], (float)(0)) ?></p>
                </div>
              </div>
              
               <div class="price-card adult">
                <div class="price-card-top"></div>
                <div class="price-card-hole"></div>
                <div class="price-card-content">
                  <div class="price-card-icon">
                    <svg viewBox="0 0 24 24"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </div>
                  <p class="price-card-label">Infant(PP)</p>
                  <p class="price-card-value"> <?= $sq_quotation['total_infant'] != 0 ? currency_conversion($currency, $sq_quotation['currency_code'], (float)($sq_quotation['cruise_icost'])) : currency_conversion($currency, $sq_quotation['currency_code'], (float)(0)) ?> </p>
                </div>
              </div>
                </div>
                
                <?php
                }
                ?>
         <?php
           }
         ?>
          
          ?>
          
          <?php
          }
      }
          ?>
        
  </section>


<section class="section">
    <div class="payment-header">
      <div class="payment-icon">
        <svg viewBox="0 0 24 24"><rect width="20" height="14" x="2" y="5" rx="2"/><line x1="2" x2="22" y1="10" y2="10"/></svg>
      </div>
      <div class="payment-header-text">
        <h2>Payment Details</h2>
        <p>Secure bank transfer information</p>
      </div>
    </div>

    <div class="credit-card-wrap">
      <div class="credit-card">
        <!-- Chip -->
        <div class="card-chip-row">
          <div class="card-chip">
            <div class="chip-cell"></div>
            <div class="chip-cell"></div>
            <div class="chip-cell"></div>
            <div class="chip-cell"></div>
            <div class="chip-cell"></div>
            <div class="chip-cell"></div>
          </div>
          <div class="card-shield">
            <svg viewBox="0 0 24 24"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg>
          </div>
        </div>

        <!-- Details -->
        <div class="card-details">
          <div class="card-detail-row">
            <svg viewBox="0 0 24 24"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
            <div class="card-detail-info">
              <small>Bank Name</small>
              <p><?= ($sq_bank_count > 0 || $sq_bank_branch['bank_name'] != '') ? $sq_bank_branch['bank_name'] : $bank_name_setting ?></p>
            </div>
          </div>
          <div class="card-detail-row">
            <svg viewBox="0 0 24 24"><rect width="20" height="14" x="2" y="5" rx="2"/><line x1="2" x2="22" y1="10" y2="10"/></svg>
            <div class="card-detail-info">
              <small>Account Number</small>
              <p class="mono"><?= ($sq_bank_count > 0 || $sq_bank_branch['account_no'] != '') ? $sq_bank_branch['account_no'] : $bank_acc_no  ?></p>
            </div>
          </div>
          <div class="card-detail-row">
            <svg viewBox="0 0 24 24"><line x1="4" x2="20" y1="9" y2="9"/><line x1="4" x2="20" y1="15" y2="15"/><line x1="10" x2="8" y1="3" y2="21"/><line x1="16" x2="14" y1="3" y2="21"/></svg>
            <div class="card-detail-info">
              <small>IFSC Code</small>
              <p class="mono"><?= ($sq_bank_count > 0 || $sq_bank_branch['ifsc_code'] != '') ? strtoupper($sq_bank_branch['ifsc_code']) :  strtoupper($bank_ifsc_code) ?></p>
            </div>
          </div>
        </div>

        <!-- Footer -->
        <div class="card-footer">
          <small>Secure Payment Gateway</small>
          <div class="card-logos">
            <div class="card-logo"></div>
            <div class="card-logo"></div>
            <div class="card-logo"></div>
            <div class="card-logo"></div>
          </div>
        </div>
      </div>
    </div>
  </section>

<?php if (isset($sq_terms_cond['terms_and_conditions'])){ ?>
<section class="section">
    <div class="terms-header">
      <div class="terms-icon">
        <svg viewBox="0 0 24 24"><path d="M14.5 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V7.5L14.5 2z"/><polyline points="14 2 14 8 20 8"/></svg>
      </div>
      <div class="terms-header-text">
        <h2>Terms & Conditions</h2>
        <p>Please read carefully</p>
      </div>
    </div>

    <div class="terms-card">
      <div class="terms-list">
    <?= $sq_terms_cond['terms_and_conditions'] ?>
      </div>
      <div class="terms-footer">
        <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="8" y2="12"/><line x1="12" x2="12.01" y1="16" y2="16"/></svg>
        <p>By proceeding, you agree to these terms and conditions</p>
      </div>
    </div>

    <!-- AUTHORIZED SIGNATURE -->
    <div class="signature-section">
      <div class="signature-card">
        <!-- Stamp -->
        <div class="signature-stamp">
          <svg viewBox="0 0 24 24"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg>
        </div>
        <div class="signature-content">
          <div class="signature-pen">
            <svg viewBox="0 0 24 24"><path d="M12 20h9"/><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"/></svg>
          </div>
          <div class="signature-info">
            <small>Authorized Signature</small>
            <h4><?= $sq_quotation['customer_name'] ?></h4>
            <p><?= $sq_quotation['email_id'] ?></p>
          </div>
        </div>
        <div class="signature-line">
          <div class="signature-line-inner"></div>
        </div>
      </div>
    </div>
  </section>
<?php } ?>


 <footer class="footer">
    <div class="footer-logo">
      <svg viewBox="0 0 24 24"><path d="M12 2L2 7l10 5 10-5-10-5zM2 17l10 5 10-5M2 12l10 5 10-5"/></svg>
    </div>
    <h4><?= $app_name ?></h4>
    <p>Creating memories that last a lifetime</p>

    <div class="footer-contacts">
      <div class="footer-contact">
        <svg viewBox="0 0 24 24"><path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72 12.84 12.84 0 0 0 .7 2.81 2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.27a2 2 0 0 1 2.11-.45 12.84 12.84 0 0 0 2.81.7A2 2 0 0 1 22 16.92z"/></svg>
        <span><?php echo ($branch_status == 'yes' && $role != 'Admin') ? $branch_details['contact_no']  : $app_contact_no; ?></span>
      </div>
      <div class="footer-contact">
        <svg viewBox="0 0 24 24"><path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/></svg>
        <span><?php echo ($branch_status == 'yes' && $role != 'Admin' && $branch_details['email_id'] != '') ? $branch_details['email_id'] : $app_email_id; ?></span>
      </div>
      <div class="footer-contact">
        <svg viewBox="0 0 24 24"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>
        <span> <?php if ($app_website != '') { echo $app_website; }?></span>
      </div>
    </div>

    <div class="footer-note">
      📋 Please present this quotation to our representative for booking confirmation
    </div>

    <p class="copyright">© 2024 <?= $app_name ?>. All rights reserved.</p>
  </footer>




</div>
</body>
</html>