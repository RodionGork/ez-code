<?php

require 'generated/ez-code.php';

$code = file_get_contents($argv[1]);

$ast = to_ast($code);
echo ast_to_str($ast, 'php', 2, 1);
