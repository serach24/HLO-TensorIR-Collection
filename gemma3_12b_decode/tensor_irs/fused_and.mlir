nv_tensor_ir.graph @fused_and_clone(
  %arg0: !nv_tensor_ir.tensor<i1, "(1)">,
  %arg1: !nv_tensor_ir.tensor<si32, "(1)">,
  %arg2: !nv_tensor_ir.tensor<si32, "(1)">
) -> (!nv_tensor_ir.tensor<i1, "(1)">) {
  %compare_1396_1 = cmp %arg1 lt %arg2 : !nv_tensor_ir.tensor<si32, "(1)">
  %not_3_1 = not %arg0 : <i1, "(1)">
  %and_348_1 = and %compare_1396_1, %not_3_1 : <i1, "(1)">
  results %and_348_1 : !nv_tensor_ir.tensor<i1, "(1)">
}