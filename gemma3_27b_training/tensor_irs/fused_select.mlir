"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(1)"}, {nv_tensor_ir.stride = "(11010048,2048,128,1)"}, {nv_tensor_ir.stride = "(1)"}], function_type = (!nv_tensor_ir.tensor<f32, "(1)">, !nv_tensor_ir.tensor<f32, "(62,5376,16,128)">, !nv_tensor_ir.tensor<i1, "(1)">) -> !nv_tensor_ir.tensor<f32, "(5376,62,16,128)">, res_attrs = [{nv_tensor_ir.stride = "(126976,2048,128,1)"}], sym_name = "kernel_generated_kernel_0"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<f32, "(1)">, %arg1: !nv_tensor_ir.tensor<f32, "(62,5376,16,128)">, %arg2: !nv_tensor_ir.tensor<i1, "(1)">):
    %0 = "nv_tensor_ir.broadcast"(%arg2) : (!nv_tensor_ir.tensor<i1, "(1)">) -> !nv_tensor_ir.tensor<f32, "(5376,62,16,128)">
    %1 = "nv_tensor_ir.transpose"(%arg1) <{permutation = array<i64: 1, 0, 2>}> : (!nv_tensor_ir.tensor<f32, "(62,5376,16,128)">) -> !nv_tensor_ir.tensor<f32, "(5376,62,16,128)">
    %2 = "nv_tensor_ir.broadcast"(%arg0) : (!nv_tensor_ir.tensor<f32, "(1)">) -> !nv_tensor_ir.tensor<f32, "(5376,62,16,128)">
    %3 = "nv_tensor_ir.div"(%1, %2) : (!nv_tensor_ir.tensor<f32, "(5376,62,16,128)">, !nv_tensor_ir.tensor<f32, "(5376,62,16,128)">) -> !nv_tensor_ir.tensor<f32, "(5376,62,16,128)">
    %4 = "nv_tensor_ir.binary_select"(%0, %1, %3) : (!nv_tensor_ir.tensor<f32, "(5376,62,16,128)">, !nv_tensor_ir.tensor<f32, "(5376,62,16,128)">, !nv_tensor_ir.tensor<f32, "(5376,62,16,128)">) -> !nv_tensor_ir.tensor<f32, "(5376,62,16,128)">
    "nv_tensor_ir.results"(%4) : (!nv_tensor_ir.tensor<f32, "(5376,62,16,128)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
