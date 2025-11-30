nv_tensor_ir.graph @fused_add_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(1,4096,4096)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(1,4096,1)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(1,4096,4096)">,
  %arg3: !nv_tensor_ir.tensor<f32, "(1,4096,1)">,
  %arg4: !nv_tensor_ir.tensor<bf16, "(4096)">,
  %arg5: !nv_tensor_ir.tensor<bf16, "(4096,4096)">,
  %arg6: !nv_tensor_ir.tensor<bf16, "(4096,4096)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,4096,4096)">) {
  %add_494_1 = add %arg5, %arg6 : <bf16, "(4096,4096)">
  %bitcast_1618_6 = reshape %add_494_1 : <bf16, "(4096,4096)"> -> <bf16, "(1,4096,4096)">
  %broadcast_7221_6_reshape = reshape %arg4 : <bf16, "(4096)"> -> <bf16, "(1,1,4096)">
  %broadcast_7221_6 = broadcast %broadcast_7221_6_reshape : <bf16, "(1,1,4096)"> -> <bf16, "(1,4096,4096)">
  %multiply_3243_5 = mul %bitcast_1618_6, %broadcast_7221_6 : <bf16, "(1,4096,4096)">
  %convert_1438_8 = convert %multiply_3243_5 : <bf16, "(1,4096,4096)"> -> <f32, "(1,4096,4096)">
  %bitcast_1529_11 = reshape %arg3 : <f32, "(1,4096,1)"> -> <f32, "(4096)">
  %broadcast_7220_11_reshape = reshape %bitcast_1529_11 : <f32, "(4096)"> -> <f32, "(1,4096,1)">
  %broadcast_7220_11 = broadcast %broadcast_7220_11_reshape : <f32, "(1,4096,1)"> -> <f32, "(1,4096,4096)">
  %multiply_3244_5 = mul %convert_1438_8, %broadcast_7220_11 : <f32, "(1,4096,4096)">
  %convert_1405_14 = convert %arg2 : <bf16, "(1,4096,4096)"> -> <f32, "(1,4096,4096)">
  %bitcast_1620_7 = reshape %arg1 : <f32, "(1,4096,1)"> -> <f32, "(4096)">
  %broadcast_7294_7_reshape = reshape %bitcast_1620_7 : <f32, "(4096)"> -> <f32, "(1,4096,1)">
  %broadcast_7294_7 = broadcast %broadcast_7294_7_reshape : <f32, "(1,4096,1)"> -> <f32, "(1,4096,4096)">
  %multiply_3249_5 = mul %convert_1405_14, %broadcast_7294_7 : <f32, "(1,4096,4096)">
  %add_3438_3 = add %multiply_3244_5, %multiply_3249_5 : <f32, "(1,4096,4096)">
  %convert_1439_3 = convert %add_3438_3 : <f32, "(1,4096,4096)"> -> <bf16, "(1,4096,4096)">
  %add_3439_1 = add %arg0, %convert_1439_3 : <bf16, "(1,4096,4096)">
  results %add_3439_1 : !nv_tensor_ir.tensor<bf16, "(1,4096,4096)">
}