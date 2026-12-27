./cmake-build-debug/Toy -emit=ast examples/1.toy

./cmake-build-debug/Toy -emit=mlir examples/1.toy

./cmake-build-debug/Toy examples/3_transpose_transpose.toy -emit=mlir -opt

# ch6
echo 'def main() { print([[1, 2], [3, 4]]); }' | ./cmake-build-debug/Toy -emit=jit

