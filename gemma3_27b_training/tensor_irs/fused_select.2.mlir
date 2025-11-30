"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(22020096,688128,5376,1)"}, {nv_tensor_ir.stride = "(1)"}, {nv_tensor_ir.stride = "(1)"}], function_type = (!nv_tensor_ir.tensor<f32, "(62,32,128,5376)">, !nv_tensor_ir.tensor<f32, "(1)">, !nv_tensor_ir.tensor<i1, "(1)">) -> !nv_tensor_ir.tensor<f32, "(32,62,128,5376)">, res_attrs = [{nv_tensor_ir.stride = "(42663936,688128,5376,1)"}], sym_name = "kernel_generated_kernel_17"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<f32, "(62,32,128,5376)">, %arg1: !nv_tensor_ir.tensor<f32, "(1)">, %arg2: !nv_tensor_ir.tensor<i1, "(1)">):
    %0 = "nv_tensor_ir.broadcast"(%arg2) : (!nv_tensor_ir.tensor<i1, "(1)">) -> !nv_tensor_ir.tensor<f32, "(32,62,128,5376)">
    %1 = "nv_tensor_ir.transpose"(%arg0) <{permutation = array<i64: 1, 0, 2>}> : (!nv_tensor_ir.tensor<f32, "(62,32,128,5376)">) -> !nv_tensor_ir.tensor<f32, "(32,62,128,5376)">
    %2 = "nv_tensor_ir.broadcast"(%arg1) : (!nv_tensor_ir.tensor<f32, "(1)">) -> !nv_tensor_ir.tensor<f32, "(32,62,128,5376)">
    %3 = "nv_tensor_ir.div"(%1, %2) : (!nv_tensor_ir.tensor<f32, "(32,62,128,5376)">, !nv_tensor_ir.tensor<f32, "(32,62,128,5376)">) -> !nv_tensor_ir.tensor<f32, "(32,62,128,5376)">
    %4 = "nv_tensor_ir.binary_select"(%0, %1, %3) : (!nv_tensor_ir.tensor<f32, "(32,62,128,5376)">, !nv_tensor_ir.tensor<f32, "(32,62,128,5376)">, !nv_tensor_ir.tensor<f32, "(32,62,128,5376)">) -> !nv_tensor_ir.tensor<f32, "(32,62,128,5376)">
    "nv_tensor_ir.results"(%4) : (!nv_tensor_ir.tensor<f32, "(32,62,128,5376)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
