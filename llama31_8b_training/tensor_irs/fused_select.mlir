nv_tensor_ir.graph @fused_select_clone(
  %arg0: !nv_tensor_ir.tensor<i1, "(2,8192)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(2,8192)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(2,8192)">,
  %arg3: !nv_tensor_ir.tensor<f32, "(16384)">
) -> (!nv_tensor_ir.tensor<f32, "(2,8192)">) {
  %bitcast_498_12 = reshape %arg3 : <f32, "(16384)"> -> <f32, "(2,8192)">
  %add_2386_5 = add %arg2, %bitcast_498_12 : <f32, "(2,8192)">
  %square_422_5 = mul %add_2386_5, %add_2386_5 : <f32, "(2,8192)">
  %constant_2882_66_scalar = constant 0.000000e+00 : f32
  %constant_2882_66 = splat %constant_2882_66_scalar : <f32, "(1)">
  %broadcast_5144_3_reshape = reshape %constant_2882_66 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5144_3 = broadcast %broadcast_5144_3_reshape : <f32, "(1,1)"> -> <f32, "(2,8192)">
  %mul_9455_5 = mul %square_422_5, %broadcast_5144_3 : <f32, "(2,8192)">
  %add_5156_3 = add %arg1, %mul_9455_5 : <f32, "(2,8192)">
  %mul_9456_1 = binary_select %arg0, %add_5156_3, %broadcast_5144_3 : <f32, "(2,8192)">
  results %mul_9456_1 : !nv_tensor_ir.tensor<f32, "(2,8192)">
}