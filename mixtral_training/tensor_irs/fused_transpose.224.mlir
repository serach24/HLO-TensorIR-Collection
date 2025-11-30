nv_tensor_ir.graph @fused_transpose_224_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(32,128,512)">
) -> (!nv_tensor_ir.tensor<bf16, "(512,4096)">) {
  %bitcast_22626_1 = reshape %arg0 : <bf16, "(32,128,512)"> -> <bf16, "(4096,512)">
  %transpose_4148_1 = transpose %bitcast_22626_1 permutation = [1, 0] : <bf16, "(4096,512)"> -> <bf16, "(512,4096)">
  results %transpose_4148_1 : !nv_tensor_ir.tensor<bf16, "(512,4096)">
}