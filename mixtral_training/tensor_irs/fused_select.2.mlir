nv_tensor_ir.graph @fused_select_2_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(4096,14336)">,
  %arg1: !nv_tensor_ir.tensor<i1, "(1)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(1)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,4096,14336)">) {
  %broadcast_10109_63_reshape = reshape %arg1 : <i1, "(1)"> -> <i1, "(1,1,1)">
  %broadcast_10109_63 = broadcast %broadcast_10109_63_reshape : <i1, "(1,1,1)"> -> <i1, "(1,4096,14336)">
  %bitcast_38055_2 = reshape %arg0 : <bf16, "(4096,14336)"> -> <bf16, "(1,4096,14336)">
  %convert_8606_5 = convert %bitcast_38055_2 : <bf16, "(1,4096,14336)"> -> <f32, "(1,4096,14336)">
  %broadcast_6111_318_reshape = reshape %arg2 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_6111_318 = broadcast %broadcast_6111_318_reshape : <f32, "(1,1,1)"> -> <f32, "(1,4096,14336)">
  %divide_2017_5 = div %convert_8606_5, %broadcast_6111_318 : <f32, "(1,4096,14336)">
  %convert_8608_3 = convert %divide_2017_5 : <f32, "(1,4096,14336)"> -> <bf16, "(1,4096,14336)">
  %select_2901_1 = binary_select %broadcast_10109_63, %bitcast_38055_2, %convert_8608_3 : <bf16, "(1,4096,14336)">
  results %select_2901_1 : !nv_tensor_ir.tensor<bf16, "(1,4096,14336)">
}