"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(253952,4096,128,1)"}], function_type = (!nv_tensor_ir.tensor<f32, "(5376,62,32,128)">) -> !nv_tensor_ir.tensor<f32, "(62,5376,4096)">, res_attrs = [{nv_tensor_ir.stride = "(22020096,4096,1)"}], sym_name = "kernel_generated_kernel_5"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<f32, "(5376,62,32,128)">):
    %0 = "nv_tensor_ir.transpose"(%arg0) <{permutation = array<i64: 1, 0, 2>}> : (!nv_tensor_ir.tensor<f32, "(5376,62,32,128)">) -> !nv_tensor_ir.tensor<f32, "(62,5376,4096)">
    "nv_tensor_ir.results"(%0) : (!nv_tensor_ir.tensor<f32, "(62,5376,4096)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
