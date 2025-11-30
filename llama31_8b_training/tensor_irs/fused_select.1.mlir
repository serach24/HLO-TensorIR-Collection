nv_tensor_ir.graph @fused_select_1_clone(
  %arg0: !nv_tensor_ir.tensor<i1, "(2,8192)">,
  %arg1: !nv_tensor_ir.tensor<si32, "(1)">
) -> (!nv_tensor_ir.tensor<f32, "(2,8192)">) {
  %constant_2872_5_scalar = constant 1.0 : f32
  %constant_2872_5 = splat %constant_2872_5_scalar : <f32, "(1)">
  %convert_element_type_1875_3 = convert %arg1 : <si32, "(1)"> -> <f32, "(1)">
  %constant_5660_293_scalar = constant 1.000000e-08 : f32
  %constant_5660_293 = splat %constant_5660_293_scalar : <f32, "(1)">
  %add_2385_3 = add %convert_element_type_1875_3, %constant_5660_293 : <f32, "(1)">
  %div_1100_1 = div %constant_2872_5, %add_2385_3 : <f32, "(1)">
  %broadcast_in_dim_467_1_reshape = reshape %div_1100_1 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_in_dim_467_1 = broadcast %broadcast_in_dim_467_1_reshape : <f32, "(1,1)"> -> <f32, "(2,8192)">
  %constant_2882_1721_scalar = constant 0.000000e+00 : f32
  %constant_2882_1721 = splat %constant_2882_1721_scalar : <f32, "(1)">
  %broadcast_5144_1_reshape = reshape %constant_2882_1721 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5144_1 = broadcast %broadcast_5144_1_reshape : <f32, "(1,1)"> -> <f32, "(2,8192)">
  %mul_2898_1 = binary_select %arg0, %broadcast_in_dim_467_1, %broadcast_5144_1 : <f32, "(2,8192)">
  results %mul_2898_1 : !nv_tensor_ir.tensor<f32, "(2,8192)">
}