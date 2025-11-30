"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(524288,64,64,1)"}, {nv_tensor_ir.stride = "(524288,64,64,1)"}, {nv_tensor_ir.stride = "(33554432,4096,128,1)"}, {nv_tensor_ir.stride = "(128,1)"}], function_type = (!nv_tensor_ir.tensor<bf16, "(16,8192,1,64)">, !nv_tensor_ir.tensor<bf16, "(16,8192,1,64)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(1,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, res_attrs = [{nv_tensor_ir.stride = "(33554432,4096,128,1)"}], sym_name = "kernel_generated_kernel_4"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<bf16, "(16,8192,1,64)">, %arg1: !nv_tensor_ir.tensor<bf16, "(16,8192,1,64)">, %arg2: !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, %arg3: !nv_tensor_ir.tensor<bf16, "(1,128)">):
    %0 = "nv_tensor_ir.broadcast"(%arg3) : (!nv_tensor_ir.tensor<bf16, "(1,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %1 = "nv_tensor_ir.mul"(%arg2, %0) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %2 = "nv_tensor_ir.slice"(%1) <{limits = array<i64: 16, 8192, 32, 64>, starts = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1, 1, 1>}> : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %3 = "nv_tensor_ir.broadcast"(%arg1) : (!nv_tensor_ir.tensor<bf16, "(16,8192,1,64)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %4 = "nv_tensor_ir.mul"(%2, %3) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %5 = "nv_tensor_ir.slice"(%1) <{limits = array<i64: 16, 8192, 32, 128>, starts = array<i64: 0, 0, 0, 64>, strides = array<i64: 1, 1, 1, 1>}> : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %6 = "nv_tensor_ir.broadcast"(%arg0) : (!nv_tensor_ir.tensor<bf16, "(16,8192,1,64)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %7 = "nv_tensor_ir.mul"(%5, %6) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %8 = "nv_tensor_ir.sub"(%4, %7) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %9 = "nv_tensor_ir.mul"(%5, %3) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %10 = "nv_tensor_ir.mul"(%2, %6) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %11 = "nv_tensor_ir.add"(%9, %10) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %12 = "nv_tensor_ir.concatenate"(%8, %11) <{dimension = 3 : i64}> : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %13 = "nv_tensor_ir.constant"() <{value = 0.000000e+00 : bf16}> : () -> bf16
    %14 = "nv_tensor_ir.broadcast"(%13) : (bf16) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %15 = "nv_tensor_ir.mul"(%12, %14) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    "nv_tensor_ir.results"(%15) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
