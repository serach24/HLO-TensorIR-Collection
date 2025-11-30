"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(262144,32,1)"}], function_type = (!nv_tensor_ir.tensor<f32, "(16,8192,32)">) -> !nv_tensor_ir.tensor<f32, "(1,16,8192,32)">, res_attrs = [{nv_tensor_ir.stride = "(4194304,262144,32,1)"}], sym_name = "kernel_generated_kernel_12"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<f32, "(16,8192,32)">):
    %0 = "nv_tensor_ir.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
    %1 = "nv_tensor_ir.broadcast"(%0) : (f32) -> !nv_tensor_ir.tensor<f32, "(1,16,8192,32)">
    %2 = "nv_tensor_ir.mul"(%arg0, %1) : (!nv_tensor_ir.tensor<f32, "(16,8192,32)">, !nv_tensor_ir.tensor<f32, "(1,16,8192,32)">) -> !nv_tensor_ir.tensor<f32, "(16,8192,32)">
    %3 = "nv_tensor_ir.constant"() <{value = 0.000000e+00 : f32}> : () -> f32
    %4 = "nv_tensor_ir.broadcast"(%3) : (f32) -> !nv_tensor_ir.tensor<f32, "(1,16,8192,32)">
    %5 = "nv_tensor_ir.add"(%2, %4) : (!nv_tensor_ir.tensor<f32, "(16,8192,32)">, !nv_tensor_ir.tensor<f32, "(1,16,8192,32)">) -> !nv_tensor_ir.tensor<f32, "(16,8192,32)">
    %6 = "nv_tensor_ir.rsqrt"(%5) : (!nv_tensor_ir.tensor<f32, "(16,8192,32)">) -> !nv_tensor_ir.tensor<f32, "(16,8192,32)">
    "nv_tensor_ir.results"(%6) : (!nv_tensor_ir.tensor<f32, "(16,8192,32)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
