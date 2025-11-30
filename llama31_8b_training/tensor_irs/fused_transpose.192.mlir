nv_tensor_ir.graph @fused_transpose_192_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(1)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(512,128256)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(1)">,
  %arg3: !nv_tensor_ir.tensor<f32, "(128256,512)">,
  %arg4: !nv_tensor_ir.tensor<f32, "(512,128256)">,
  %arg5: !nv_tensor_ir.tensor<f32, "(1)">
) -> (!nv_tensor_ir.tensor<f32, "(512,128256)">) {
  %transpose_2251_1 = transpose %arg3 permutation = [1, 0] : <f32, "(128256,512)"> -> <f32, "(512,128256)">
  %mul_9428_4_reshape = reshape %arg0 : <f32, "(1)"> -> <f32, "(1,1)">
  %mul_9428_4 = broadcast %mul_9428_4_reshape : <f32, "(1,1)"> -> <f32, "(512,128256)">
  %div_3046_6_reshape = reshape %arg2 : <f32, "(1)"> -> <f32, "(1,1)">
  %div_3046_6 = broadcast %div_3046_6_reshape : <f32, "(1,1)"> -> <f32, "(512,128256)">
  %div_3047_4_reshape = reshape %arg5 : <f32, "(1)"> -> <f32, "(1,1)">
  %div_3047_4 = broadcast %div_3047_4_reshape : <f32, "(1,1)"> -> <f32, "(512,128256)">
  %divide_291_3 = div %arg4, %div_3047_4 : <f32, "(512,128256)">
  %sqrt_359_1 = sqrt %divide_291_3 : <f32, "(512,128256)">
  %constant_5660_4_scalar = constant 1.000000e-08 : f32
  %constant_5660_4 = splat %constant_5660_4_scalar : <f32, "(1)">
  %add_4835_10_reshape = reshape %constant_5660_4 : <f32, "(1)"> -> <f32, "(1,1)">
  %add_4835_10 = broadcast %add_4835_10_reshape : <f32, "(1,1)"> -> <f32, "(512,128256)">
  %add_322_7 = add %sqrt_359_1, %add_4835_10 : <f32, "(512,128256)">
  %multiply_781_5 = mul %div_3046_6, %add_322_7 : <f32, "(512,128256)">
  %divide_292_3 = div %arg1, %multiply_781_5 : <f32, "(512,128256)">
  %constant_13810_3_scalar = constant 0.1 : f32
  %constant_13810_3 = splat %constant_13810_3_scalar : <f32, "(1)">
  %broadcast_5210_8_reshape = reshape %constant_13810_3 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5210_8 = broadcast %broadcast_5210_8_reshape : <f32, "(1,1)"> -> <f32, "(512,128256)">
  %multiply_782_5 = mul %transpose_2251_1, %broadcast_5210_8 : <f32, "(512,128256)">
  %add_323_3 = add %divide_292_3, %multiply_782_5 : <f32, "(512,128256)">
  %multiply_783_3 = mul %mul_9428_4, %add_323_3 : <f32, "(512,128256)">
  %add_324_1 = add %transpose_2251_1, %multiply_783_3 : <f32, "(512,128256)">
  results %add_324_1 : !nv_tensor_ir.tensor<f32, "(512,128256)">
}