nv_tensor_ir.graph @fused_multiply_161_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(1,4096,1)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(4096)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(4096)">
) -> (!nv_tensor_ir.tensor<f32, "(1,4096,1)">) {
  %bitcast_1526_3 = reshape %arg1 : <f32, "(4096)"> -> <f32, "(1,4096,1)">
  %bitcast_31281_5 = reshape %arg2 : <f32, "(4096)"> -> <f32, "(1,4096)">
  %constant_3957_66_scalar = constant 2.441406e-04 : f32
  %constant_3957_66 = splat %constant_3957_66_scalar : <f32, "(1)">
  %broadcast_5380_197_reshape = reshape %constant_3957_66 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5380_197 = broadcast %broadcast_5380_197_reshape : <f32, "(1,1)"> -> <f32, "(1,4096)">
  %multiply_3147_5 = mul %bitcast_31281_5, %broadcast_5380_197 : <f32, "(1,4096)">
  %constant_3958_66_scalar = constant 1.000000e-05 : f32
  %constant_3958_66 = splat %constant_3958_66_scalar : <f32, "(1)">
  %broadcast_5381_67_reshape = reshape %constant_3958_66 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5381_67 = broadcast %broadcast_5381_67_reshape : <f32, "(1,1)"> -> <f32, "(1,4096)">
  %add_3383_3 = add %multiply_3147_5, %broadcast_5381_67 : <f32, "(1,4096)">
  %bitcast_1519_8 = reshape %add_3383_3 : <f32, "(1,4096)"> -> <f32, "(1,4096,1)">
  %divide_675_7 = div %arg0, %bitcast_1519_8 : <f32, "(1,4096,1)">
  %constant_9518_2_scalar = constant -0.5 : f32
  %constant_9518_2 = splat %constant_9518_2_scalar : <f32, "(1)">
  %broadcast_7210_67_reshape = reshape %constant_9518_2 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_7210_67 = broadcast %broadcast_7210_67_reshape : <f32, "(1,1,1)"> -> <f32, "(1,4096,1)">
  %multiply_3158_5 = mul %divide_675_7, %broadcast_7210_67 : <f32, "(1,4096,1)">
  %multiply_3159_3 = mul %bitcast_1526_3, %multiply_3158_5 : <f32, "(1,4096,1)">
  %constant_9519_2_scalar = constant 4.882812e-04 : f32
  %constant_9519_2 = splat %constant_9519_2_scalar : <f32, "(1)">
  %broadcast_7211_1_reshape = reshape %constant_9519_2 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_7211_1 = broadcast %broadcast_7211_1_reshape : <f32, "(1,1,1)"> -> <f32, "(1,4096,1)">
  %multiply_3160_1 = mul %multiply_3159_3, %broadcast_7211_1 : <f32, "(1,4096,1)">
  results %multiply_3160_1 : !nv_tensor_ir.tensor<f32, "(1,4096,1)">
}