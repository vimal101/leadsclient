<?php

$html = file_get_contents('https://demo1.itoursdemo.co.in/crm/model/app_settings/print_html/quotation_html/quotation_html_6/fit_quotation_html.php?quotation_id=45');

$cmd = 'wkhtmltopdf --enable-local-file-access quotation.html quotation.pdf';
shell_exec($cmd);


?>