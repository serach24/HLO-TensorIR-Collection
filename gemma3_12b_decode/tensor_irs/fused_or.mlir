nv_tensor_ir.graph @fused_or_clone(
  %arg0: !nv_tensor_ir.tensor<i1, "(1)">,
  %arg1: !nv_tensor_ir.tensor<i1, "(1)">
) -> (!nv_tensor_ir.tensor<i1, "(1)">) {
  %or_13_1 = or %arg0, %arg1 : <i1, "(1)">
  results %or_13_1 : !nv_tensor_ir.tensor<i1, "(1)">
}