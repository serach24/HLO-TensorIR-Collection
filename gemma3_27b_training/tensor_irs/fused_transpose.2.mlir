"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(42663936,688128,5376,1)"}], function_type = (!nv_tensor_ir.tensor<f32, "(32,62,128,5376)">) -> !nv_tensor_ir.tensor<f32, "(62,32,688128)">, res_attrs = [{nv_tensor_ir.stride = "(22020096,688128,1)"}], sym_name = "kernel_generated_kernel_18"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<f32, "(32,62,128,5376)">):
    %0 = "nv_tensor_ir.transpose"(%arg0) <{permutation = array<i64: 1, 0, 2>}> : (!nv_tensor_ir.tensor<f32, "(32,62,128,5376)">) -> !nv_tensor_ir.tensor<f32, "(62,32,688128)">
    "nv_tensor_ir.results"(%0) : (!nv_tensor_ir.tensor<f32, "(62,32,688128)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
