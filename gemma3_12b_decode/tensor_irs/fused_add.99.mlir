nv_tensor_ir.graph @fused_add_99_clone(
  %arg0: !nv_tensor_ir.tensor<si32, "(1)">,
  %arg1: !nv_tensor_ir.tensor<i1, "(1)">
) -> (!nv_tensor_ir.tensor<si32, "(1)">) {
  %not_2_1 = not %arg1 : <i1, "(1)">
  %convert_4392_1 = convert %not_2_1 : <i1, "(1)"> -> <si32, "(1)">
  %add_3922_1 = add %arg0, %convert_4392_1 : <si32, "(1)">
  results %add_3922_1 : !nv_tensor_ir.tensor<si32, "(1)">
}