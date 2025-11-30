nv_tensor_ir.graph @fused_select_96_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(512,32000)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(1)">,
  %arg2: !nv_tensor_ir.tensor<i1, "(1)">
) -> (!nv_tensor_ir.tensor<bf16, "(512,32000)">) {
  %broadcast_12026_1_reshape = reshape %arg2 : <i1, "(1)"> -> <i1, "(1,1)">
  %broadcast_12026_1 = broadcast %broadcast_12026_1_reshape : <i1, "(1,1)"> -> <i1, "(512,32000)">
  %convert_8705_3 = convert %arg0 : <bf16, "(512,32000)"> -> <f32, "(512,32000)">
  %broadcast_6129_8_reshape = reshape %arg1 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_6129_8 = broadcast %broadcast_6129_8_reshape : <f32, "(1,1)"> -> <f32, "(512,32000)">
  %divide_2045_5 = div %convert_8705_3, %broadcast_6129_8 : <f32, "(512,32000)">
  %convert_8707_3 = convert %divide_2045_5 : <f32, "(512,32000)"> -> <bf16, "(512,32000)">
  %select_2910_1 = binary_select %broadcast_12026_1, %arg0, %convert_8707_3 : <bf16, "(512,32000)">
  results %select_2910_1 : !nv_tensor_ir.tensor<bf16, "(512,32000)">
}