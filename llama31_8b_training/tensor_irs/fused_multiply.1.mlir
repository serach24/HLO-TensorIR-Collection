nv_tensor_ir.graph @fused_multiply_1_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(1,2,8192)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(2,8192)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(2,8192)">
) -> (!nv_tensor_ir.tensor<f32, "(1,2,8192)">) {
  %bitcast_2284_3 = reshape %arg1 : <f32, "(2,8192)"> -> <f32, "(1,2,8192)">
  %constant_2883_66_scalar = constant 2.441406e-04 : f32
  %constant_2883_66 = splat %constant_2883_66_scalar : <f32, "(1)">
  %broadcast_5097_197_reshape = reshape %constant_2883_66 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5097_197 = broadcast %broadcast_5097_197_reshape : <f32, "(1,1)"> -> <f32, "(2,8192)">
  %div_1099_5 = mul %arg2, %broadcast_5097_197 : <f32, "(2,8192)">
  %constant_2884_66_scalar = constant 1.000000e-05 : f32
  %constant_2884_66 = splat %constant_2884_66_scalar : <f32, "(1)">
  %broadcast_5098_67_reshape = reshape %constant_2884_66 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5098_67 = broadcast %broadcast_5098_67_reshape : <f32, "(1,1)"> -> <f32, "(2,8192)">
  %add_2383_3 = add %div_1099_5, %broadcast_5098_67 : <f32, "(2,8192)">
  %bitcast_2281_8 = reshape %add_2383_3 : <f32, "(2,8192)"> -> <f32, "(1,2,8192)">
  %divide_1_7 = div %arg0, %bitcast_2281_8 : <f32, "(1,2,8192)">
  %constant_5663_2_scalar = constant -0.5 : f32
  %constant_5663_2 = splat %constant_5663_2_scalar : <f32, "(1)">
  %broadcast_6_67_reshape = reshape %constant_5663_2 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_6_67 = broadcast %broadcast_6_67_reshape : <f32, "(1,1,1)"> -> <f32, "(1,2,8192)">
  %multiply_4_5 = mul %divide_1_7, %broadcast_6_67 : <f32, "(1,2,8192)">
  %multiply_5_3 = mul %bitcast_2284_3, %multiply_4_5 : <f32, "(1,2,8192)">
  %constant_5664_2_scalar = constant 4.882812e-04 : f32
  %constant_5664_2 = splat %constant_5664_2_scalar : <f32, "(1)">
  %broadcast_7_1_reshape = reshape %constant_5664_2 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_7_1 = broadcast %broadcast_7_1_reshape : <f32, "(1,1,1)"> -> <f32, "(1,2,8192)">
  %multiply_6_1 = mul %multiply_5_3, %broadcast_7_1 : <f32, "(1,2,8192)">
  results %multiply_6_1 : !nv_tensor_ir.tensor<f32, "(1,2,8192)">
}