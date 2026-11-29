lang=$1
if [ "$lang" = "" ]; then
    lang="pl"
fi

cmdpl="perl"
cmdjs="node"
cmdphp="php"
cmdpy="python3"
cmdrun="cmd$lang"
cmdrun=${!cmdrun}

files=("funclib" "ez2ast" "ast2out" "main")

comment="#"
cmn_end=""
if [ $lang = "js" ]; then
    comment="//"
elif [ $lang = "php" ]; then
    comment="<?php /*";
    cmn_end="*/ ?>";
fi

hashbang="#!/usr/bin/env $cmdrun"$'\n'
result="$hashbang${comment}generated file, don't edit directly${cmn_end}"

libs="-lib"

for f in "${files[@]}"; do
    grep -q $'\t' src/$f.ez
    if [ "$?" = "0" ]; then
        echo "$f: tabs detected"
        exit 2
    fi
    output=$(./ez-code.pl src/$f.ez -$lang $libs)
    if [ "$?" != "0" ]; then
        echo "$f: $output"
        exit 1
    fi
    result=$result$'\n'$output
    libs="-bare"
done

stub=$(cat stubs/main.$lang)
result=$result$'\n'$stub
echo "$result" > ez-code.$lang
