cmake_minimum_required(VERSION 4.3)
project(Toy)


set(CMAKE_C_COMPILER "/usr/bin/clang")
set(CMAKE_CXX_COMPILER "/usr/bin/clang++")

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(MLIR REQUIRED CONFIG)
find_package(LLVM REQUIRED CONFIG)

list(APPEND CMAKE_MODULE_PATH "${MLIR_CMAKE_DIR}")
list(APPEND CMAKE_MODULE_PATH "${LLVM_CMAKE_DIR}")

include(TableGen)
include(AddLLVM)
include(AddMLIR)
include(HandleLLVMOptions)

include_directories(${LLVM_INCLUDE_DIRS} ${MLIR_INCLUDE_DIRS})
separate_arguments(LLVM_DEFINITIONS_LIST NATIVE_COMMAND ${LLVM_DEFINITIONS})
add_definitions(${LLVM_DEFINITIONS_LIST})

set(LLVM_LINK_COMPONENTS
        Support
)

include_directories(${CMAKE_CURRENT_SOURCE_DIR}/include/)
include_directories(${CMAKE_CURRENT_BINARY_DIR}/include/)
include_directories(${CMAKE_CURRENT_BINARY_DIR})

add_executable(Toy
        toyc.cpp
        parser/AST.cpp
        mlir/Dialect.cpp
        mlir/MLIRGen.cpp
        mlir/ToyCombine.cpp
        mlir/ShapeInferencePass.cpp
        mlir/LowerToAffineLoops.cpp
        mlir/LowerToLLVM.cpp
)

add_subdirectory(include)

target_link_libraries(Toy PRIVATE
        MLIRIR
        MLIRSupport
        LLVMSupport
        MLIRAnalysis
        MLIRFunctionInterfaces
        MLIRIR
        MLIRParser
        MLIRPass
        MLIRSideEffectInterfaces
        MLIRTransforms
        MLIRCastInterfaces
        MLIRCallInterfaces
        MLIRRegisterAllDialects
        MLIRRegisterAllExtensions
        MLIRBuiltinToLLVMIRTranslation
        MLIRExecutionEngine
        MLIRLLVMCommonConversion
        MLIRLLVMDialect
        MLIRLLVMToLLVMIRTranslation
        MLIRMemRefDialect
        MLIRRegisterAllPasses
        MLIRTargetLLVMIRExport
)

set(LLVM_TARGET_DEFINITIONS mlir/ToyCombine.td)
mlir_tablegen(ToyCombine.inc -gen-rewriters)
add_public_tablegen_target(ToyCh3CombineIncGen)

add_dependencies(Toy
        ToyCh2OpsIncGen
        ToyCh3CombineIncGen
        ToyCh4ShapeInferenceInterfaceIncGen)

target_compile_options(Toy PRIVATE -fno-rtti)