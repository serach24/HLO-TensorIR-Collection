nv_tensor_ir.graph @fused_multiply_143_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(1,1,3840)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(3840)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(1)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,1,3840)">) {
  %bitcast_7159_13 = reshape %arg2 : <f32, "(1)"> -> <f32, "(1,1)">
  %constant_1628_3_scalar = constant 2.604167e-04 : f32
  %constant_1628_3 = splat %constant_1628_3_scalar : <f32, "(1,1)">
  %multiply_6395_13 = mul %bitcast_7159_13, %constant_1628_3 : <f32, "(1,1)">
  %convert_4644_11 = convert %multiply_6395_13 : <f32, "(1,1)"> -> <bf16, "(1,1)">
  %constant_2455_3_scalar = constant 9.984000e-07 : bf16
  %constant_2455_3 = splat %constant_2455_3_scalar : <bf16, "(1,1)">
  %add_4366_9 = add %convert_4644_11, %constant_2455_3 : <bf16, "(1,1)">
  %convert_6439_7 = convert %add_4366_9 : <bf16, "(1,1)"> -> <f32, "(1,1)">
  %rsqrt_871_5 = rsqrt %convert_6439_7 : <f32, "(1,1)">
  %convert_6440_3 = convert %rsqrt_871_5 : <f32, "(1,1)"> -> <bf16, "(1,1)">
  %bitcast_176_5 = reshape %convert_6440_3 : <bf16, "(1,1)"> -> <bf16, "(1)">
  %broadcast_6725_5_reshape = reshape %bitcast_176_5 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_6725_5 = broadcast %broadcast_6725_5_reshape : <bf16, "(1,1,1)"> -> <bf16, "(1,1,3840)">
  %multiply_3895_3 = mul %arg0, %broadcast_6725_5 : <bf16, "(1,1,3840)">
  %constant_1040_53_scalar = constant 1.0 : bf16
  %constant_1040_53 = splat %constant_1040_53_scalar : <bf16, "(1)">
  %broadcast_8280_765 = broadcast %constant_1040_53 : <bf16, "(1)"> -> <bf16, "(3840)">
  %add_3975_3 = add %arg1, %broadcast_8280_765 : <bf16, "(3840)">
  %bitcast_177_1 = reshape %add_3975_3 : <bf16, "(3840)"> -> <bf16, "(1,1,3840)">
  %multiply_3896_1 = mul %multiply_3895_3, %bitcast_177_1 : <bf16, "(1,1,3840)">
  results %multiply_3896_1 : !nv_tensor_ir.tensor<bf16, "(1,1,3840)">
}