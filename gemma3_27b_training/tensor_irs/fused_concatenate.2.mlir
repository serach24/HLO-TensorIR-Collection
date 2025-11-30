"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(4194304,262144,32,1)"}, {nv_tensor_ir.stride = "(4194304,262144,32,1)"}, {nv_tensor_ir.stride = "(4096,1)"}, {nv_tensor_ir.stride = "(128,1)"}, {nv_tensor_ir.stride = "(16777216,2048,64,1)"}, {nv_tensor_ir.stride = "(16777216,2048,64,1)"}], function_type = (!nv_tensor_ir.tensor<f32, "(1,16,8192,32)">, !nv_tensor_ir.tensor<f32, "(1,16,8192,32)">, !nv_tensor_ir.tensor<bf16, "(131072,4096)">, !nv_tensor_ir.tensor<bf16, "(1,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,64)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,64)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, res_attrs = [{nv_tensor_ir.stride = "(33554432,4096,128,1)"}], sym_name = "kernel_generated_kernel_16"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<f32, "(1,16,8192,32)">, %arg1: !nv_tensor_ir.tensor<f32, "(1,16,8192,32)">, %arg2: !nv_tensor_ir.tensor<bf16, "(131072,4096)">, %arg3: !nv_tensor_ir.tensor<bf16, "(1,128)">, %arg4: !nv_tensor_ir.tensor<bf16, "(16,8192,32,64)">, %arg5: !nv_tensor_ir.tensor<bf16, "(16,8192,32,64)">):
    %0 = "nv_tensor_ir.convert"(%arg2) : (!nv_tensor_ir.tensor<bf16, "(131072,4096)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %1 = "nv_tensor_ir.broadcast"(%arg1) : (!nv_tensor_ir.tensor<f32, "(1,16,8192,32)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %2 = "nv_tensor_ir.mul"(%0, %1) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %3 = "nv_tensor_ir.concatenate"(%arg4, %arg5) <{dimension = 3 : i64}> : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,64)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,64)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %4 = "nv_tensor_ir.broadcast"(%arg3) : (!nv_tensor_ir.tensor<bf16, "(1,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %5 = "nv_tensor_ir.mul"(%3, %4) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %6 = "nv_tensor_ir.convert"(%5) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %7 = "nv_tensor_ir.broadcast"(%arg0) : (!nv_tensor_ir.tensor<f32, "(1,16,8192,32)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %8 = "nv_tensor_ir.mul"(%6, %7) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %9 = "nv_tensor_ir.add"(%2, %8) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">, !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    %10 = "nv_tensor_ir.convert"(%9) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">
    "nv_tensor_ir.results"(%10) : (!nv_tensor_ir.tensor<bf16, "(16,8192,32,128)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
