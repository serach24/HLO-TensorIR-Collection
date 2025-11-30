nv_tensor_ir.graph @fused_transpose_65_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(512,32,128)">
) -> (!nv_tensor_ir.tensor<bf16, "(4096,512)">) {
  %bitcast_23396_1 = reshape %arg0 : <bf16, "(512,32,128)"> -> <bf16, "(512,4096)">
  %transpose_4533_1 = transpose %bitcast_23396_1 permutation = [1, 0] : <bf16, "(512,4096)"> -> <bf16, "(4096,512)">
  results %transpose_4533_1 : !nv_tensor_ir.tensor<bf16, "(4096,512)">
}