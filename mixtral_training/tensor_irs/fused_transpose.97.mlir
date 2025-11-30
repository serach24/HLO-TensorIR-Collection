nv_tensor_ir.graph @fused_transpose_97_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(32,128,512)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(512,32,128)">
) -> (!nv_tensor_ir.tensor<bf16, "(4096,512)">) {
  %constant_20349_322_scalar = constant 0.1001 : bf16
  %constant_20349_322 = splat %constant_20349_322_scalar : <bf16, "(1)">
  %broadcast_3554_506_reshape = reshape %constant_20349_322 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_3554_506 = broadcast %broadcast_3554_506_reshape : <bf16, "(1,1,1)"> -> <bf16, "(512,32,128)">
  %multiply_316_5 = mul %arg1, %broadcast_3554_506 : <bf16, "(512,32,128)">
  %bitcast_23254_5 = reshape %arg0 : <bf16, "(32,128,512)"> -> <bf16, "(4096,512)">
  %transpose_4462_5 = transpose %bitcast_23254_5 permutation = [1, 0] : <bf16, "(4096,512)"> -> <bf16, "(512,4096)">
  %bitcast_23255_5 = reshape %transpose_4462_5 : <bf16, "(512,4096)"> -> <bf16, "(512,32,128)">
  %constant_20350_259_scalar = constant 0.8984 : bf16
  %constant_20350_259 = splat %constant_20350_259_scalar : <bf16, "(1)">
  %broadcast_3555_314_reshape = reshape %constant_20350_259 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_3555_314 = broadcast %broadcast_3555_314_reshape : <bf16, "(1,1,1)"> -> <bf16, "(512,32,128)">
  %multiply_317_5 = mul %bitcast_23255_5, %broadcast_3555_314 : <bf16, "(512,32,128)">
  %add_5310_3 = add %multiply_316_5, %multiply_317_5 : <bf16, "(512,32,128)">
  %bitcast_23332_1 = reshape %add_5310_3 : <bf16, "(512,32,128)"> -> <bf16, "(512,4096)">
  %transpose_4501_1 = transpose %bitcast_23332_1 permutation = [1, 0] : <bf16, "(512,4096)"> -> <bf16, "(4096,512)">
  results %transpose_4501_1 : !nv_tensor_ir.tensor<bf16, "(4096,512)">
}