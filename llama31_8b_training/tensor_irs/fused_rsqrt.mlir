nv_tensor_ir.graph @fused_rsqrt_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(2,8192)">
) -> (!nv_tensor_ir.tensor<f32, "(1,2,8192)">) {
  %constant_2883_1_scalar = constant 2.441406e-04 : f32
  %constant_2883_1 = splat %constant_2883_1_scalar : <f32, "(1)">
  %broadcast_5097_199_reshape = reshape %constant_2883_1 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5097_199 = broadcast %broadcast_5097_199_reshape : <f32, "(1,1)"> -> <f32, "(2,8192)">
  %div_1099_7 = mul %arg0, %broadcast_5097_199 : <f32, "(2,8192)">
  %constant_2884_1_scalar = constant 1.000000e-05 : f32
  %constant_2884_1 = splat %constant_2884_1_scalar : <f32, "(1)">
  %broadcast_5098_69_reshape = reshape %constant_2884_1 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5098_69 = broadcast %broadcast_5098_69_reshape : <f32, "(1,1)"> -> <f32, "(2,8192)">
  %add_2383_5 = add %div_1099_7, %broadcast_5098_69 : <f32, "(2,8192)">
  %bitcast_2281_1 = reshape %add_2383_5 : <f32, "(2,8192)"> -> <f32, "(1,2,8192)">
  %rsqrt_323 = rsqrt %bitcast_2281_1 : <f32, "(1,2,8192)">
  results %rsqrt_323 : !nv_tensor_ir.tensor<f32, "(1,2,8192)">
}