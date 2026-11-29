function readinput($name) {
    $res = file_get_contents($name);
    return $res??'';
}
function autorun($code) {
    try {
        eval($code);
        exit(0);
    } catch (\Throwable $e) {
        echo "Error: " . $e->getMessage() . "\n";
        exit(1);
    }
}
$res = main(array_slice($argv, 1), 'php');
if ($res) {
    file_put_contents($outfile, $res);
}
