cmake -G Ninja -S ~/llvm-project/llvm -B ~/llvm-build -DCMAKE_BUILD_TYPE=RelWithDebInfo -DCMAKE_INSTALL_PREFIX=$HOME/llvm-install -DLLVM_ENABLE_PROJECTS="mlir" -DLLVM_USE_LINKER=lld -DLLVM_ENABLE_ASSERTIONS=ON -DLLVM_ENABLE_PCH=OFF -DLLVM_CCACHE_BUILD=ON -DLLVM_TARGETS_TO_BUILD="Native;X86;AArch64" -DLLVM_PARALLEL_LINK_JOBS=2

cmake --build ~/llvm-build --target mlir-tblgen llvm-tblgen


rm -rf build
cmake -G Ninja -B build \
-DLLVM_DIR=$HOME/llvm-install/lib/cmake/llvm \
-DMLIR_DIR=$HOME/llvm-install/lib/cmake/mlir \
-DLLVM_ENABLE_CXX_MODULES=OFF \
-DCMAKE_CXX_SCAN_FOR_MODULES=OFF


-DCMAKE_BUILD_TYPE=RelWithDebInfo -DLLVM_DIR=$HOME/llvm-install/lib/cmake/llvm -DMLIR_DIR=$HOME/llvm-install/lib/cmake/mlir -DLLVM_ENABLE_CXX_MODULES=OFF -DCMAKE_CXX_SCAN_FOR_MODULES=OFF
