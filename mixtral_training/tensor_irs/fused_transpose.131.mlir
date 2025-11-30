nv_tensor_ir.graph @fused_transpose_131_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(512,4096)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(1)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(1)">,
  %arg3: !nv_tensor_ir.tensor<f32, "(1)">,
  %arg4: !nv_tensor_ir.tensor<bf16, "(512,32,128)">,
  %arg5: !nv_tensor_ir.tensor<bf16, "(32,128,512)">,
  %arg6: !nv_tensor_ir.tensor<bf16, "(512,32,128)">
) -> (!nv_tensor_ir.tensor<bf16, "(512,32,128)">) {
  %bitcast_23253_1 = reshape %arg0 : <bf16, "(512,4096)"> -> <bf16, "(512,32,128)">
  %broadcast_3551_68_reshape = reshape %arg1 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_3551_68 = broadcast %broadcast_3551_68_reshape : <bf16, "(1,1,1)"> -> <bf16, "(512,32,128)">
  %constant_20349_323_scalar = constant 0.1001 : bf16
  %constant_20349_323 = splat %constant_20349_323_scalar : <bf16, "(1)">
  %broadcast_3554_508_reshape = reshape %constant_20349_323 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_3554_508 = broadcast %broadcast_3554_508_reshape : <bf16, "(1,1,1)"> -> <bf16, "(512,32,128)">
  %multiply_316_7 = mul %arg6, %broadcast_3554_508 : <bf16, "(512,32,128)">
  %bitcast_23254_7 = reshape %arg5 : <bf16, "(32,128,512)"> -> <bf16, "(4096,512)">
  %transpose_4462_7 = transpose %bitcast_23254_7 permutation = [1, 0] : <bf16, "(4096,512)"> -> <bf16, "(512,4096)">
  %bitcast_23255_7 = reshape %transpose_4462_7 : <bf16, "(512,4096)"> -> <bf16, "(512,32,128)">
  %constant_20350_164_scalar = constant 0.8984 : bf16
  %constant_20350_164 = splat %constant_20350_164_scalar : <bf16, "(1)">
  %broadcast_3555_316_reshape = reshape %constant_20350_164 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_3555_316 = broadcast %broadcast_3555_316_reshape : <bf16, "(1,1,1)"> -> <bf16, "(512,32,128)">
  %multiply_317_7 = mul %bitcast_23255_7, %broadcast_3555_316 : <bf16, "(512,32,128)">
  %add_5310_5 = add %multiply_316_7, %multiply_317_7 : <bf16, "(512,32,128)">
  %convert_8570_7 = convert %add_5310_5 : <bf16, "(512,32,128)"> -> <f32, "(512,32,128)">
  %broadcast_3556_68_reshape = reshape %arg2 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_3556_68 = broadcast %broadcast_3556_68_reshape : <bf16, "(1,1,1)"> -> <bf16, "(512,32,128)">
  %convert_8565_5 = convert %arg4 : <bf16, "(512,32,128)"> -> <f32, "(512,32,128)">
  %broadcast_6127_254_reshape = reshape %arg3 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_6127_254 = broadcast %broadcast_6127_254_reshape : <f32, "(1,1,1)"> -> <f32, "(512,32,128)">
  %divide_189_5 = div %convert_8565_5, %broadcast_6127_254 : <f32, "(512,32,128)">
  %sqrt_357_3 = sqrt %divide_189_5 : <f32, "(512,32,128)">
  %convert_8569_3 = convert %sqrt_357_3 : <f32, "(512,32,128)"> -> <bf16, "(512,32,128)">
  %constant_20360_164_scalar = constant 1.001000e-08 : bf16
  %constant_20360_164 = splat %constant_20360_164_scalar : <bf16, "(1)">
  %broadcast_3560_196_reshape = reshape %constant_20360_164 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_3560_196 = broadcast %broadcast_3560_196_reshape : <bf16, "(1,1,1)"> -> <bf16, "(512,32,128)">
  %add_5335_5 = add %convert_8569_3, %broadcast_3560_196 : <bf16, "(512,32,128)">
  %multiply_321_3 = mul %broadcast_3556_68, %add_5335_5 : <bf16, "(512,32,128)">
  %convert_8571_9 = convert %multiply_321_3 : <bf16, "(512,32,128)"> -> <f32, "(512,32,128)">
  %divide_190_9 = div %convert_8570_7, %convert_8571_9 : <f32, "(512,32,128)">
  %convert_8572_7 = convert %divide_190_9 : <f32, "(512,32,128)"> -> <bf16, "(512,32,128)">
  %multiply_322_3 = mul %bitcast_23253_1, %broadcast_3554_508 : <bf16, "(512,32,128)">
  %add_5382_5 = add %convert_8572_7, %multiply_322_3 : <bf16, "(512,32,128)">
  %multiply_323_3 = mul %broadcast_3551_68, %add_5382_5 : <bf16, "(512,32,128)">
  %add_5385_1 = add %bitcast_23253_1, %multiply_323_3 : <bf16, "(512,32,128)">
  results %add_5385_1 : !nv_tensor_ir.tensor<bf16, "(512,32,128)">
}