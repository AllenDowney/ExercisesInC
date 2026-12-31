#!/bin/bash
# Compile every C program in the repo, then build the Makefile targets.
#
# The point is to find code that a current compiler rejects. Many programs are
# incomplete or contain deliberate errors, so this doesn't run them (except the
# unit tests in ex04) or report warnings.
#
# GCC 14 turned several old warnings into errors, so we ask older versions to
# treat them the same way.
#
# Works on a temporary copy. Needs gcc, make, pkg-config and GLib.

cd "$(dirname "$0")" || exit 1
tmp=$(mktemp -d) || exit 1
trap 'rm -rf "$tmp"' EXIT
git ls-files -z | xargs -0 cp --parents -t "$tmp" || exit 1
cd "$tmp" || exit 1

fail=0
glib=$(pkg-config --cflags glib-2.0) || exit 1

strict="-Werror=implicit-function-declaration -Werror=implicit-int
    -Werror=int-conversion -Werror=incompatible-pointer-types"

n=0
while IFS= read -r f; do
    n=$((n + 1))
    case $f in
        # exercises where the reader finds the errors or writes the missing
        # functions, so allow the errors that used to be warnings
        ./examples/strfilter.c | ./examples/modf.c) flags=-fpermissive ;;
        *) flags=$strict ;;
    esac
    if ! gcc -w $flags $glib -c "$f" -o /dev/null; then
        echo "FAILED: $f"
        fail=1
    fi
done < <(find . -name '*.c')
echo "Compiled $n files"

build() {
    dir=$1
    shift
    for target in "$@"; do
        if ! make -s -C "$dir" "$target" > log 2>&1; then
            cat log
            echo "FAILED: make $target in $dir"
            fail=1
        fi
    done
}

build exercises/ex12 counter counter_array beer barrier read_write
build exercises/ex13 list_errors word_count
build exercises/web_server tcpcli01 tcpserv01
build examples/cache cache
build examples/queue queue_test queue queue_mutex queue_cond
[ "$(uname -m)" = x86_64 ] && build examples/lock goodlock array1 array2
build examples/lock badlock example array3 array4

(cd exercises/ex04 && gcc endswith.c test_endswith.c -o test_endswith && ./test_endswith) || fail=1

[ $fail = 0 ] && echo "All checks passed"
exit $fail
