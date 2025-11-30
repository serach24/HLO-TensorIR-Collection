nv_tensor_ir.graph @fused_select_97_clone(
  %arg0: !nv_tensor_ir.tensor<si32, "(1)">,
  %arg1: !nv_tensor_ir.tensor<si32, "(1,4096)">
) -> (!nv_tensor_ir.tensor<f32, "(1,4096)">) {
  %constant_3783_616_scalar = constant 0 : si32
  %constant_3783_616 = splat %constant_3783_616_scalar : <si32, "(1)">
  %broadcast_7195_5_reshape = reshape %constant_3783_616 : <si32, "(1)"> -> <si32, "(1,1)">
  %broadcast_7195_5 = broadcast %broadcast_7195_5_reshape : <si32, "(1,1)"> -> <si32, "(1,4096)">
  %compare_1876_5 = cmp %arg1 neq %broadcast_7195_5 : !nv_tensor_ir.tensor<si32, "(1,4096)">
  %constant_3781_4_scalar = constant 1.0 : f32
  %constant_3781_4 = splat %constant_3781_4_scalar : <f32, "(1)">
  %convert_1397_3 = convert %arg0 : <si32, "(1)"> -> <f32, "(1)">
  %constant_9509_2_scalar = constant 1.000000e-08 : f32
  %constant_9509_2 = splat %constant_9509_2_scalar : <f32, "(1)">
  %add_3384_3 = add %convert_1397_3, %constant_9509_2 : <f32, "(1)">
  %divide_673_1 = div %constant_3781_4, %add_3384_3 : <f32, "(1)">
  %broadcast_7197_1_reshape = reshape %divide_673_1 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_7197_1 = broadcast %broadcast_7197_1_reshape : <f32, "(1,1)"> -> <f32, "(1,4096)">
  %constant_3956_96_scalar = constant 0.000000e+00 : f32
  %constant_3956_96 = splat %constant_3956_96_scalar : <f32, "(1)">
  %broadcast_7199_1_reshape = reshape %constant_3956_96 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_7199_1 = broadcast %broadcast_7199_1_reshape : <f32, "(1,1)"> -> <f32, "(1,4096)">
  %select_1094_1 = binary_select %compare_1876_5, %broadcast_7197_1, %broadcast_7199_1 : <f32, "(1,4096)">
  results %select_1094_1 : !nv_tensor_ir.tensor<f32, "(1,4096)">
}