nv_tensor_ir.graph @fused_transpose_227_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(1)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(512,14336)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(1)">,
  %arg3: !nv_tensor_ir.tensor<f32, "(14336,512)">,
  %arg4: !nv_tensor_ir.tensor<f32, "(512,14336)">,
  %arg5: !nv_tensor_ir.tensor<f32, "(1)">
) -> (!nv_tensor_ir.tensor<f32, "(512,14336)">) {
  %transpose_2243_1 = transpose %arg3 permutation = [1, 0] : <f32, "(14336,512)"> -> <f32, "(512,14336)">
  %mul_7008_98_reshape = reshape %arg0 : <f32, "(1)"> -> <f32, "(1,1)">
  %mul_7008_98 = broadcast %mul_7008_98_reshape : <f32, "(1,1)"> -> <f32, "(512,14336)">
  %div_2024_100_reshape = reshape %arg2 : <f32, "(1)"> -> <f32, "(1,1)">
  %div_2024_100 = broadcast %div_2024_100_reshape : <f32, "(1,1)"> -> <f32, "(512,14336)">
  %div_2025_98_reshape = reshape %arg5 : <f32, "(1)"> -> <f32, "(1,1)">
  %div_2025_98 = broadcast %div_2025_98_reshape : <f32, "(1,1)"> -> <f32, "(512,14336)">
  %divide_285_3 = div %arg4, %div_2025_98 : <f32, "(512,14336)">
  %sqrt_357_1 = sqrt %divide_285_3 : <f32, "(512,14336)">
  %constant_5660_3_scalar = constant 1.000000e-08 : f32
  %constant_5660_3 = splat %constant_5660_3_scalar : <f32, "(1)">
  %broadcast_5189_98_reshape = reshape %constant_5660_3 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5189_98 = broadcast %broadcast_5189_98_reshape : <f32, "(1,1)"> -> <f32, "(512,14336)">
  %add_312_3 = add %sqrt_357_1, %broadcast_5189_98 : <f32, "(512,14336)">
  %multiply_765_5 = mul %div_2024_100, %add_312_3 : <f32, "(512,14336)">
  %divide_286_3 = div %arg1, %multiply_765_5 : <f32, "(512,14336)">
  %constant_13810_2_scalar = constant 0.1 : f32
  %constant_13810_2 = splat %constant_13810_2_scalar : <f32, "(1)">
  %broadcast_5185_194_reshape = reshape %constant_13810_2 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5185_194 = broadcast %broadcast_5185_194_reshape : <f32, "(1,1)"> -> <f32, "(512,14336)">
  %multiply_766_3 = mul %transpose_2243_1, %broadcast_5185_194 : <f32, "(512,14336)">
  %add_313_1 = add %divide_286_3, %multiply_766_3 : <f32, "(512,14336)">
  %multiply_767_3 = mul %mul_7008_98, %add_313_1 : <f32, "(512,14336)">
  %add_314_1 = add %transpose_2243_1, %multiply_767_3 : <f32, "(512,14336)">
  results %add_314_1 : !nv_tensor_ir.tensor<f32, "(512,14336)">
}