<?php
ob_start();

// pass variable
$_GET['quotation_id'] = 45;

// include local file
include __DIR__ . '/fit_quotation_html.php';

$html = ob_get_clean();

// save html (optional)
// file_put_contents('quotation.html', $html);

// generate pdf using wkhtmltopdf
$cmd = 'wkhtmltopdf --enable-local-file-access - - > quotation.pdf';
$descriptorspec = [
    0 => ['pipe', 'r'], // stdin
    1 => ['file', 'quotation.pdf', 'w']
];

$process = proc_open($cmd, $descriptorspec, $pipes);

if (is_resource($process)) {
    fwrite($pipes[0], $html);
    fclose($pipes[0]);
    proc_close($process);
}

echo "PDF Generated Successfully";
