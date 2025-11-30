nv_tensor_ir.graph @fused_transpose_20_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(1,4096,8,1,1024)">
) -> (!nv_tensor_ir.tensor<bf16, "(8,1024,4096)">) {
  %bitcast_37041_1 = reshape %arg0 : <bf16, "(1,4096,8,1,1024)"> -> <bf16, "(8,4096,1024)">
  %transpose_4588_1 = transpose %bitcast_37041_1 permutation = [0, 2, 1] : <bf16, "(8,4096,1024)"> -> <bf16, "(8,1024,4096)">
  results %transpose_4588_1 : !nv_tensor_ir.tensor<bf16, "(8,1024,4096)">
}