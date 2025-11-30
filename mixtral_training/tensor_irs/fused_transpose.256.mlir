nv_tensor_ir.graph @fused_transpose_256_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(1)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(512,32000)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(1)">,
  %arg3: !nv_tensor_ir.tensor<bf16, "(512,32000)">,
  %arg4: !nv_tensor_ir.tensor<bf16, "(32000,512)">
) -> (!nv_tensor_ir.tensor<bf16, "(512,32000)">) {
  %transpose_3247_1 = transpose %arg4 permutation = [1, 0] : <bf16, "(32000,512)"> -> <bf16, "(512,32000)">
  %broadcast_12025_4_reshape = reshape %arg0 : <bf16, "(1)"> -> <bf16, "(1,1)">
  %broadcast_12025_4 = broadcast %broadcast_12025_4_reshape : <bf16, "(1,1)"> -> <bf16, "(512,32000)">
  %convert_8724_5 = convert %arg3 : <bf16, "(512,32000)"> -> <f32, "(512,32000)">
  %broadcast_12030_14_reshape = reshape %arg2 : <bf16, "(1)"> -> <bf16, "(1,1)">
  %broadcast_12030_14 = broadcast %broadcast_12030_14_reshape : <bf16, "(1,1)"> -> <bf16, "(512,32000)">
  %constant_20360_7_scalar = constant 1.001000e-08 : bf16
  %constant_20360_7 = splat %constant_20360_7_scalar : <bf16, "(1)">
  %broadcast_12034_14_reshape = reshape %constant_20360_7 : <bf16, "(1)"> -> <bf16, "(1,1)">
  %broadcast_12034_14 = broadcast %broadcast_12034_14_reshape : <bf16, "(1,1)"> -> <bf16, "(512,32000)">
  %add_5614_7 = add %arg1, %broadcast_12034_14 : <bf16, "(512,32000)">
  %multiply_337_7 = mul %broadcast_12030_14, %add_5614_7 : <bf16, "(512,32000)">
  %convert_8725_7 = convert %multiply_337_7 : <bf16, "(512,32000)"> -> <f32, "(512,32000)">
  %divide_196_7 = div %convert_8724_5, %convert_8725_7 : <f32, "(512,32000)">
  %convert_8726_5 = convert %divide_196_7 : <f32, "(512,32000)"> -> <bf16, "(512,32000)">
  %constant_20349_7_scalar = constant 0.1001 : bf16
  %constant_20349_7 = splat %constant_20349_7_scalar : <bf16, "(1)">
  %broadcast_12028_8_reshape = reshape %constant_20349_7 : <bf16, "(1)"> -> <bf16, "(1,1)">
  %broadcast_12028_8 = broadcast %broadcast_12028_8_reshape : <bf16, "(1,1)"> -> <bf16, "(512,32000)">
  %multiply_338_3 = mul %transpose_3247_1, %broadcast_12028_8 : <bf16, "(512,32000)">
  %add_5629_3 = add %convert_8726_5, %multiply_338_3 : <bf16, "(512,32000)">
  %multiply_339_3 = mul %broadcast_12025_4, %add_5629_3 : <bf16, "(512,32000)">
  %add_5639_1 = add %transpose_3247_1, %multiply_339_3 : <bf16, "(512,32000)">
  results %add_5639_1 : !nv_tensor_ir.tensor<bf16, "(512,32000)">
}