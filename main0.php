<?php

require 'generated/ez-code.php';

if (count($argv) < 2) {
    echo "specify input file and optionally output file...\n";
    exit(1);
}

$lang = 'php';
$output = '';
if (count($argv) > 2) {
    list($output, $lang) = explode('.', $argv[2]);
}

$code = file_get_contents($argv[1]);

$ast = to_ast($code);
$result = ast_to_str($ast, $lang, 2, 1);
if (!$output) {
    echo $result;
} else {
    file_put_contents("$output.$lang", $result);
}
