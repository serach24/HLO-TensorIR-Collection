nv_tensor_ir.graph @fused_transpose_257_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(32000,512)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(512,32000)">
) -> (!nv_tensor_ir.tensor<bf16, "(32000,512)">) {
  %multiply_334_6 = mul %arg1, %arg1 : <bf16, "(512,32000)">
  %constant_20356_229_scalar = constant 0.05005 : bf16
  %constant_20356_229 = splat %constant_20356_229_scalar : <bf16, "(1)">
  %broadcast_12031_8_reshape = reshape %constant_20356_229 : <bf16, "(1)"> -> <bf16, "(1,1)">
  %broadcast_12031_8 = broadcast %broadcast_12031_8_reshape : <bf16, "(1,1)"> -> <bf16, "(512,32000)">
  %multiply_335_5 = mul %multiply_334_6, %broadcast_12031_8 : <bf16, "(512,32000)">
  %transpose_3634_3 = transpose %arg0 permutation = [1, 0] : <bf16, "(32000,512)"> -> <bf16, "(512,32000)">
  %constant_20357_229_scalar = constant 0.9492 : bf16
  %constant_20357_229 = splat %constant_20357_229_scalar : <bf16, "(1)">
  %broadcast_12032_8_reshape = reshape %constant_20357_229 : <bf16, "(1)"> -> <bf16, "(1,1)">
  %broadcast_12032_8 = broadcast %broadcast_12032_8_reshape : <bf16, "(1,1)"> -> <bf16, "(512,32000)">
  %multiply_336_5 = mul %transpose_3634_3, %broadcast_12032_8 : <bf16, "(512,32000)">
  %add_5606_3 = add %multiply_335_5, %multiply_336_5 : <bf16, "(512,32000)">
  %transpose_3734_1 = transpose %add_5606_3 permutation = [1, 0] : <bf16, "(512,32000)"> -> <bf16, "(32000,512)">
  results %transpose_3734_1 : !nv_tensor_ir.tensor<bf16, "(32000,512)">
}