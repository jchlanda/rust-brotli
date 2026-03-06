multiexample: multiexample_d decompressor multiexample.c vec_u8.h arg.h custom_alloc.h fuzz fuzz_d
	/opt/llvm-pauth/bin/aarch64-linux-pauthtest-clang -target aarch64-linux-pauthtest -march=armv8.3-a -Wl,--dynamic-linker=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib/libc.so -Wl,--rpath=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib -O3 -o multiexample multiexample.c -I. ../target/aarch64-unknown-linux-pauthtest/release/libbrotli_ffi.[ds][lyo]*

multiexample_d: decompressor multiexample.c vec_u8.h arg.h custom_alloc.h
	/opt/llvm-pauth/bin/aarch64-linux-pauthtest-clang -target aarch64-linux-pauthtest -march=armv8.3-a -Wl,--dynamic-linker=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib/libc.so -Wl,--rpath=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib -o multiexample_d -g multiexample.c -I. ../target/aarch64-unknown-linux-pauthtest/debug/libbrotli_ffi.[ds][lyo]*

decompressor: decompressor_d decompressor.c ../target/aarch64-unknown-linux-pauthtest/release/libbrotli_ffi.so catbrotli
	/opt/llvm-pauth/bin/aarch64-linux-pauthtest-clang -target aarch64-linux-pauthtest -march=armv8.3-a -Wl,--dynamic-linker=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib/libc.so -Wl,--rpath=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib -O3 -o decompressor decompressor.c -I. ../target/aarch64-unknown-linux-pauthtest/release/libbrotli_ffi.[ds][lyo]*

decompressor_d: decompressor.c ../target/aarch64-unknown-linux-pauthtest/debug/libbrotli_ffi.so brotli_tool catbrotli_d
	cargo build --target aarch64-unknown-linux-pauthtest && /opt/llvm-pauth/bin/aarch64-linux-pauthtest-clang -target aarch64-linux-pauthtest -march=armv8.3-a -Wl,--dynamic-linker=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib/libc.so -Wl,--rpath=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib -o decompressor_d -g decompressor.c -I. ../target/aarch64-unknown-linux-pauthtest/debug/libbrotli_ffi.[ds][lyo]*

fuzz: fuzz_d fuzz.c ../target/aarch64-unknown-linux-pauthtest/release/libbrotli_ffi.so catbrotli
	/opt/llvm-pauth/bin/aarch64-linux-pauthtest-clang -target aarch64-linux-pauthtest -march=armv8.3-a -Wl,--dynamic-linker=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib/libc.so -Wl,--rpath=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib -O3 -o fuzz fuzz.c -I. ../target/aarch64-unknown-linux-pauthtest/release/libbrotli_ffi.[ds][lyo]*

fuzz_d: fuzz.c ../target/aarch64-unknown-linux-pauthtest/debug/libbrotli_ffi.so brotli_tool catbrotli_d
	cargo build --target aarch64-unknown-linux-pauthtest && /opt/llvm-pauth/bin/aarch64-linux-pauthtest-clang -target aarch64-linux-pauthtest -march=armv8.3-a -Wl,--dynamic-linker=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib/libc.so -Wl,--rpath=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib -o fuzz_d -g fuzz.c -I. ../target/aarch64-unknown-linux-pauthtest/debug/libbrotli_ffi.[ds][lyo]*

brotli_tool: brotli_tool_d decompressor.c ../target/aarch64-unknown-linux-pauthtest/release/libbrotli_ffi.so
	/opt/llvm-pauth/bin/aarch64-linux-pauthtest-clang -target aarch64-linux-pauthtest -march=armv8.3-a -Wl,--dynamic-linker=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib/libc.so -Wl,--rpath=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib -O3 -o brotli_tool brotli.c -I. ../target/aarch64-unknown-linux-pauthtest/release/libbrotli_ffi.[ds][lyo]*

brotli_tool_d: decompressor.c ../target/aarch64-unknown-linux-pauthtest/debug/libbrotli_ffi.so
	cargo build --target aarch64-unknown-linux-pauthtest && /opt/llvm-pauth/bin/aarch64-linux-pauthtest-clang -target aarch64-linux-pauthtest -march=armv8.3-a -Wl,--dynamic-linker=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib/libc.so -Wl,--rpath=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib -o brotli_tool_d -g brotli.c -I. ../target/aarch64-unknown-linux-pauthtest/debug/libbrotli_ffi.[ds][lyo]*

catbrotli: catbrotli_d decompressor.c catbrotli.c ../target/aarch64-unknown-linux-pauthtest/release/libbrotli_ffi.so
	/opt/llvm-pauth/bin/aarch64-linux-pauthtest-clang -target aarch64-linux-pauthtest -march=armv8.3-a -Wl,--dynamic-linker=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib/libc.so -Wl,--rpath=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib -O3 -o catbrotli catbrotli.c -I. ../target/aarch64-unknown-linux-pauthtest/release/libbrotli_ffi.[ds][lyo]*

catbrotli_d: catbrotli.c decompressor.c ../target/aarch64-unknown-linux-pauthtest/debug/libbrotli_ffi.so
	cargo build --target aarch64-unknown-linux-pauthtest && /opt/llvm-pauth/bin/aarch64-linux-pauthtest-clang -target aarch64-linux-pauthtest -march=armv8.3-a -Wl,--dynamic-linker=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib/libc.so -Wl,--rpath=/opt/llvm-pauth/aarch64-linux-pauthtest/usr/lib -o catbrotli_d -g catbrotli.c -I. ../target/aarch64-unknown-linux-pauthtest/debug/libbrotli_ffi.[ds][lyo]*

../target/aarch64-unknown-linux-pauthtest/release/libbrotli_ffi.so:
	cargo build --target aarch64-unknown-linux-pauthtest --release
../target/aarch64-unknown-linux-pauthtest/debug/libbrotli_ffi.so:
	cargo build --target aarch64-unknown-linux-pauthtest
clean:
	cargo clean && rm -rf ../target multiexample multiexample_d catbrotli catbrotli_d decompressor decompressor_d brotli_tool brotli_tool_d fuzz fuzz_d
