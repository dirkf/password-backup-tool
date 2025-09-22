#!/bin/sh
CMD=release.cmd
VER=$(sed -rne 's/^(set VER=)(.+)/\2/;T;p;q' "$CMD")
sed -rne "/^sed / { s/%VER%/${VER}/g;T;p }" "$CMD" |
    while read -r sed_cmd; do
        eval $sed_cmd
    done
XPI=$(sed -rne "s/^(set XPI=)(.+)/\2/;T;s/%VER%/$VER/g;p;q" "$CMD")
rm -f "$XPI"
sed -rne "/^zip / { s/%XPI%/${XPI}/;T;p; }" "$CMD" |
    while read -r zip_cmd; do
        eval $zip_cmd
    done

