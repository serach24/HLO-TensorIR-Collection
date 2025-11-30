"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(1)"}], function_type = (!nv_tensor_ir.tensor<f32, "(1)">) -> !nv_tensor_ir.tensor<f32, "(62,5376,2048)">, res_attrs = [{nv_tensor_ir.stride = "(11010048,2048,1)"}], sym_name = "kernel_generated_kernel_24"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<f32, "(1)">):
    %0 = "nv_tensor_ir.transpose"(%arg0) <{permutation = array<i64: 1, 0, 2>}> : (!nv_tensor_ir.tensor<f32, "(1)">) -> !nv_tensor_ir.tensor<f32, "(62,5376,2048)">
    "nv_tensor_ir.results"(%0) : (!nv_tensor_ir.tensor<f32, "(62,5376,2048)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
