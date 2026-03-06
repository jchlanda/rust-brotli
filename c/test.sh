#!/bin/bash
set -e

TOOL="./brotli_tool"
PASS="PASS"
FAIL="FAIL"

echo "=== Brotli Tool Test Script ==="

########################################
# 1. Basic Compression & Decompression
########################################
echo -n "Test 1: Basic compression/decompression... "

echo "Hello, Brotli!" > test.txt

$TOOL -q 5 test.txt
$TOOL -d test.txt.br -o test.txt.orig

if diff test.txt test.txt.orig >/dev/null; then
    echo $PASS
else
    echo $FAIL
fi

rm -f test.txt test.txt.br test.txt.orig


########################################
# 2. Compression levels & -Z
########################################
echo -n "Test 2: Compression levels & -Z... "

echo "Hello, Brotli!" > test.txt

$TOOL -q 1 test.txt -o low.br
$TOOL -q 11 test.txt -o high.br
$TOOL -Z test.txt -o best.br

if [ -s low.br ] && [ -s high.br ] && [ -s best.br ]; then
    echo $PASS
else
    echo $FAIL
fi

rm -f test.txt low.br high.br best.br


########################################
# 3. Standard input/output
########################################
echo -n "Test 3: Std input/output... "

echo "Hello, Brotli!" > test.txt

cat test.txt | $TOOL -c -q 6 > test_pipe.br
cat test_pipe.br | $TOOL -d -c > test_pipe_out.txt

if diff test.txt test_pipe_out.txt >/dev/null; then
    echo $PASS
else
    echo $FAIL
fi

rm -f test.txt test_pipe.br test_pipe_out.txt


########################################
# 4. Force overwrite
########################################
echo -n "Test 4: Force overwrite (-f)... "

echo "Hello" > test.txt
echo "Old" > test.txt.br

$TOOL -q 5 -f test.txt

[ -f test.txt.br ] && echo $PASS || echo $FAIL

rm -f test.txt test.txt.br


########################################
# 5a. Remove source (-j)
########################################
echo -n "Test 5a: Remove source (-j)... "

echo "Temp" > remove.txt
$TOOL -q 5 -j remove.txt

if [ ! -f remove.txt ] && [ -f remove.txt.br ]; then
    echo $PASS
else
    echo $FAIL
fi

rm -f remove.txt remove.txt.br


########################################
# 5b. Keep source (-k)
########################################
echo -n "Test 5b: Keep source (-k)... "

echo "Keep me" > keep.txt
$TOOL -q 5 -k keep.txt

if [ -f keep.txt ] && [ -f keep.txt.br ]; then
    echo $PASS
else
    echo $FAIL
fi

rm -f keep.txt keep.txt.br


########################################
# 6. Custom suffix
########################################
echo -n "Test 6: Custom suffix (-S)... "

echo "Suffix test" > suffix.txt
$TOOL -q 5 -S .bt suffix.txt

[ -f suffix.txt.bt ] && echo $PASS || echo $FAIL

rm -f suffix.txt suffix.txt.bt


########################################
# 7. Test integrity
########################################
echo -n "Test 7: Integrity check (-t)... "

echo "Integrity" > test.txt
$TOOL -q 5 test.txt

if $TOOL -t test.txt.br; then
    echo $PASS
else
    echo $FAIL
fi

rm -f test.txt test.txt.br


########################################
# 8. Window size
########################################
echo -n "Test 8: Window size (-w)... "

echo "Window test data" > win.txt

$TOOL -q 5 -w 20 win.txt -o w20.br
$TOOL -q 5 -w 0 win.txt -o w_auto.br

[ -f w20.br ] && [ -f w_auto.br ] && echo $PASS || echo $FAIL

rm -f win.txt w20.br w_auto.br


########################################
# 9. Multiple file compression
########################################
echo -n "Test 9: Multiple files... "

echo "File1" > f1.txt
echo "File2" > f2.txt

$TOOL -q 5 f1.txt f2.txt

if [ -f f1.txt.br ] && [ -f f2.txt.br ]; then
    echo $PASS
else
    echo $FAIL
fi

rm -f f1.txt f1.txt.br f2.txt f2.txt.br


########################################
# 10a. Empty file compression
########################################
echo -n "Test 10a: Empty file compression... "

touch empty.txt
$TOOL -q 5 empty.txt

[ -f empty.txt.br ] && echo $PASS || echo $FAIL

rm -f empty.txt empty.txt.br


########################################
# 10b. Invalid decompression
########################################
echo -n "Test 10b: Decompress non-Brotli file... "

echo "Not compressed" > plain.txt

if ! $TOOL -d plain.txt 2>/dev/null; then
    echo $PASS
else
    echo $FAIL
fi

rm -f plain.txt


########################################
# 11. Large compressible file (100MB)
########################################
echo -n "Test 11: Large compressible file (100MB)... "

dd if=/dev/zero of=big_zero.bin bs=1M count=100 status=none

$TOOL -q 9 big_zero.bin
$TOOL -d big_zero.bin.br -o big_zero.out

if cmp big_zero.bin big_zero.out >/dev/null; then
    echo $PASS
else
    echo $FAIL
fi

rm -f big_zero.bin big_zero.bin.br big_zero.out


########################################
# 12. Large incompressible file (100MB)
########################################
echo -n "Test 12: Large incompressible file (100MB)... "

dd if=/dev/urandom of=big_rand.bin bs=1M count=100 status=none

$TOOL -q 9 big_rand.bin
$TOOL -d big_rand.bin.br -o big_rand.out

if cmp big_rand.bin big_rand.out >/dev/null; then
    echo $PASS
else
    echo $FAIL
fi

rm -f big_rand.bin big_rand.bin.br big_rand.out


########################################
# 13. Large streaming test (200MB pipe)
########################################
echo -n "Test 13: Large streaming pipe... "

dd if=/dev/zero bs=1M count=200 status=none \
| $TOOL -c -q 6 \
| $TOOL -d -c \
| wc -c > stream_size.txt

if grep -q 209715200 stream_size.txt; then
    echo $PASS
else
    echo $FAIL
fi

rm -f stream_size.txt


echo "=== All tests completed ==="
