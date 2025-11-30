"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(8388608,524288,64,1)"}, {nv_tensor_ir.stride = "(8388608,524288,64,1)"}, {nv_tensor_ir.stride = "(128,1)"}, {nv_tensor_ir.stride = "(2097152,131072,16,1)"}, {nv_tensor_ir.stride = "(2048,1)"}], function_type = (!nv_tensor_ir.tensor<bf16, "(1,16,8192,64)">, !nv_tensor_ir.tensor<bf16, "(1,16,8192,64)">, !nv_tensor_ir.tensor<bf16, "(1,128)">, !nv_tensor_ir.tensor<f32, "(1,16,8192,16)">, !nv_tensor_ir.tensor<bf16, "(131072,2048)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, res_attrs = [{nv_tensor_ir.stride = "(16777216,2048,128,1)"}], sym_name = "kernel_generated_kernel_6"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<bf16, "(1,16,8192,64)">, %arg1: !nv_tensor_ir.tensor<bf16, "(1,16,8192,64)">, %arg2: !nv_tensor_ir.tensor<bf16, "(1,128)">, %arg3: !nv_tensor_ir.tensor<f32, "(1,16,8192,16)">, %arg4: !nv_tensor_ir.tensor<bf16, "(131072,2048)">):
    %0 = "nv_tensor_ir.convert"(%arg4) : (!nv_tensor_ir.tensor<bf16, "(131072,2048)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %1 = "nv_tensor_ir.broadcast"(%arg3) : (!nv_tensor_ir.tensor<f32, "(1,16,8192,16)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %2 = "nv_tensor_ir.mul"(%0, %1) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %3 = "nv_tensor_ir.convert"(%2) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %4 = "nv_tensor_ir.broadcast"(%arg2) : (!nv_tensor_ir.tensor<bf16, "(1,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %5 = "nv_tensor_ir.mul"(%3, %4) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %6 = "nv_tensor_ir.slice"(%5) <{limits = array<i64: 16, 8192, 16, 64>, starts = array<i64: 0, 0, 0, 0>, strides = array<i64: 1, 1, 1, 1>}> : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %7 = "nv_tensor_ir.broadcast"(%arg1) : (!nv_tensor_ir.tensor<bf16, "(1,16,8192,64)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %8 = "nv_tensor_ir.mul"(%6, %7) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %9 = "nv_tensor_ir.slice"(%5) <{limits = array<i64: 16, 8192, 16, 128>, starts = array<i64: 0, 0, 0, 64>, strides = array<i64: 1, 1, 1, 1>}> : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %10 = "nv_tensor_ir.broadcast"(%arg0) : (!nv_tensor_ir.tensor<bf16, "(1,16,8192,64)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %11 = "nv_tensor_ir.mul"(%9, %10) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %12 = "nv_tensor_ir.sub"(%8, %11) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %13 = "nv_tensor_ir.mul"(%9, %7) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %14 = "nv_tensor_ir.mul"(%6, %10) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %15 = "nv_tensor_ir.add"(%13, %14) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    %16 = "nv_tensor_ir.concatenate"(%12, %15) <{dimension = 3 : i64}> : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">
    "nv_tensor_ir.results"(%16) : (!nv_tensor_ir.tensor<bf16, "(16,8192,16,128)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
