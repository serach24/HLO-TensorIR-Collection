nv_tensor_ir.graph @fused_select_98_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(1,4096)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(4096)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(4096)">,
  %arg3: !nv_tensor_ir.tensor<si32, "(1,4096)">
) -> (!nv_tensor_ir.tensor<f32, "(1,4096)">) {
  %constant_3783_171_scalar = constant 0 : si32
  %constant_3783_171 = splat %constant_3783_171_scalar : <si32, "(1)">
  %broadcast_7195_7_reshape = reshape %constant_3783_171 : <si32, "(1)"> -> <si32, "(1,1)">
  %broadcast_7195_7 = broadcast %broadcast_7195_7_reshape : <si32, "(1,1)"> -> <si32, "(1,4096)">
  %compare_1876_7 = cmp %arg3 neq %broadcast_7195_7 : !nv_tensor_ir.tensor<si32, "(1,4096)">
  %add_529_1 = add %arg1, %arg2 : <f32, "(4096)">
  %multiply_41_5 = mul %add_529_1, %add_529_1 : <f32, "(4096)">
  %constant_3956_98_scalar = constant 0.000000e+00 : f32
  %constant_3956_98 = splat %constant_3956_98_scalar : <f32, "(1)">
  %broadcast_3250_6 = broadcast %constant_3956_98 : <f32, "(1)"> -> <f32, "(4096)">
  %multiply_42_5 = mul %multiply_41_5, %broadcast_3250_6 : <f32, "(4096)">
  %bitcast_4988_3 = reshape %multiply_42_5 : <f32, "(4096)"> -> <f32, "(1,4096)">
  %add_7526_3 = add %arg0, %bitcast_4988_3 : <f32, "(1,4096)">
  %broadcast_7199_2_reshape = reshape %constant_3956_98 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_7199_2 = broadcast %broadcast_7199_2_reshape : <f32, "(1,1)"> -> <f32, "(1,4096)">
  %select_2914_1 = binary_select %compare_1876_7, %add_7526_3, %broadcast_7199_2 : <f32, "(1,4096)">
  results %select_2914_1 : !nv_tensor_ir.tensor<f32, "(1,4096)">
}