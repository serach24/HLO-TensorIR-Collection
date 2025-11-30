nv_tensor_ir.graph @fused_select_12_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(14336,4096)">,
  %arg1: !nv_tensor_ir.tensor<i1, "(1)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(1)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,14336,4096)">) {
  %broadcast_10132_28_reshape = reshape %arg1 : <i1, "(1)"> -> <i1, "(1,1,1)">
  %broadcast_10132_28 = broadcast %broadcast_10132_28_reshape : <i1, "(1,1,1)"> -> <i1, "(1,14336,4096)">
  %bitcast_37998_1 = reshape %arg0 : <bf16, "(14336,4096)"> -> <bf16, "(1,14336,4096)">
  %convert_8188_5 = convert %bitcast_37998_1 : <bf16, "(1,14336,4096)"> -> <f32, "(1,14336,4096)">
  %broadcast_6116_152_reshape = reshape %arg2 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_6116_152 = broadcast %broadcast_6116_152_reshape : <f32, "(1,1,1)"> -> <f32, "(1,14336,4096)">
  %divide_1901_5 = div %convert_8188_5, %broadcast_6116_152 : <f32, "(1,14336,4096)">
  %convert_8190_3 = convert %divide_1901_5 : <f32, "(1,14336,4096)"> -> <bf16, "(1,14336,4096)">
  %select_2863_1 = binary_select %broadcast_10132_28, %bitcast_37998_1, %convert_8190_3 : <bf16, "(1,14336,4096)">
  results %select_2863_1 : !nv_tensor_ir.tensor<bf16, "(1,14336,4096)">
}