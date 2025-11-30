nv_tensor_ir.graph @fused_multiply_96_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(4096)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(1,4096,1)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(4096,4096)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,4096,4096)">) {
  %bitcast_38200_19 = reshape %arg2 : <bf16, "(4096,4096)"> -> <bf16, "(1,4096,4096)">
  %convert_1394_19 = convert %bitcast_38200_19 : <bf16, "(1,4096,4096)"> -> <f32, "(1,4096,4096)">
  %bitcast_1520_11 = reshape %arg1 : <f32, "(1,4096,1)"> -> <f32, "(4096)">
  %broadcast_7194_11_reshape = reshape %bitcast_1520_11 : <f32, "(4096)"> -> <f32, "(1,4096,1)">
  %broadcast_7194_11 = broadcast %broadcast_7194_11_reshape : <f32, "(1,4096,1)"> -> <f32, "(1,4096,4096)">
  %multiply_3148_5 = mul %convert_1394_19, %broadcast_7194_11 : <f32, "(1,4096,4096)">
  %convert_1395_3 = convert %multiply_3148_5 : <f32, "(1,4096,4096)"> -> <bf16, "(1,4096,4096)">
  %broadcast_6018_1_reshape = reshape %arg0 : <bf16, "(4096)"> -> <bf16, "(1,1,4096)">
  %broadcast_6018_1 = broadcast %broadcast_6018_1_reshape : <bf16, "(1,1,4096)"> -> <bf16, "(1,4096,4096)">
  %multiply_1047_1 = mul %convert_1395_3, %broadcast_6018_1 : <bf16, "(1,4096,4096)">
  results %multiply_1047_1 : !nv_tensor_ir.tensor<bf16, "(1,4096,4096)">
}