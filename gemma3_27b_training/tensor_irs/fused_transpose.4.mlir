"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(1)"}, {nv_tensor_ir.stride = "(1)"}, {nv_tensor_ir.stride = "(128,1)"}], function_type = (!nv_tensor_ir.tensor<f32, "(1)">, !nv_tensor_ir.tensor<i1, "(1)">, !nv_tensor_ir.tensor<f32, "(62,128)">) -> !nv_tensor_ir.tensor<f32, "(128,62)">, res_attrs = [{nv_tensor_ir.stride = "(62,1)"}], sym_name = "kernel_generated_kernel_11"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<f32, "(1)">, %arg1: !nv_tensor_ir.tensor<i1, "(1)">, %arg2: !nv_tensor_ir.tensor<f32, "(62,128)">):
    %0 = "nv_tensor_ir.broadcast"(%arg1) : (!nv_tensor_ir.tensor<i1, "(1)">) -> !nv_tensor_ir.tensor<f32, "(128,62)">
    %1 = "nv_tensor_ir.transpose"(%arg2) <{permutation = array<i64: 1, 0>}> : (!nv_tensor_ir.tensor<f32, "(62,128)">) -> !nv_tensor_ir.tensor<f32, "(128,62)">
    %2 = "nv_tensor_ir.broadcast"(%arg0) : (!nv_tensor_ir.tensor<f32, "(1)">) -> !nv_tensor_ir.tensor<f32, "(128,62)">
    %3 = "nv_tensor_ir.div"(%1, %2) : (!nv_tensor_ir.tensor<f32, "(128,62)">, !nv_tensor_ir.tensor<f32, "(128,62)">) -> !nv_tensor_ir.tensor<f32, "(128,62)">
    %4 = "nv_tensor_ir.binary_select"(%0, %1, %3) : (!nv_tensor_ir.tensor<f32, "(128,62)">, !nv_tensor_ir.tensor<f32, "(128,62)">, !nv_tensor_ir.tensor<f32, "(128,62)">) -> !nv_tensor_ir.tensor<f32, "(128,62)">
    "nv_tensor_ir.results"(%4) : (!nv_tensor_ir.tensor<f32, "(128,62)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
