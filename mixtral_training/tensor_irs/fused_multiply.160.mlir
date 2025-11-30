nv_tensor_ir.graph @fused_multiply_160_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(4096)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(1,4096,1)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(1,4096,4096)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,4096,4096)">) {
  %convert_1405_16 = convert %arg2 : <bf16, "(1,4096,4096)"> -> <f32, "(1,4096,4096)">
  %bitcast_1529_13 = reshape %arg1 : <f32, "(1,4096,1)"> -> <f32, "(4096)">
  %broadcast_7220_13_reshape = reshape %bitcast_1529_13 : <f32, "(4096)"> -> <f32, "(1,4096,1)">
  %broadcast_7220_13 = broadcast %broadcast_7220_13_reshape : <f32, "(1,4096,1)"> -> <f32, "(1,4096,4096)">
  %multiply_3165_5 = mul %convert_1405_16, %broadcast_7220_13 : <f32, "(1,4096,4096)">
  %convert_1406_3 = convert %multiply_3165_5 : <f32, "(1,4096,4096)"> -> <bf16, "(1,4096,4096)">
  %broadcast_7221_1_reshape = reshape %arg0 : <bf16, "(4096)"> -> <bf16, "(1,1,4096)">
  %broadcast_7221_1 = broadcast %broadcast_7221_1_reshape : <bf16, "(1,1,4096)"> -> <bf16, "(1,4096,4096)">
  %multiply_3166_1 = mul %convert_1406_3, %broadcast_7221_1 : <bf16, "(1,4096,4096)">
  results %multiply_3166_1 : !nv_tensor_ir.tensor<bf16, "(1,4096,4096)">
}