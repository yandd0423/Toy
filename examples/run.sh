./cmake-build-debug/Toy -emit=ast examples/1.toy

./cmake-build-debug/Toy -emit=mlir examples/1.toy

./cmake-build-debug/Toy examples/3_transpose_transpose.toy -emit=mlir -opt

