nv_tensor_ir.graph @fused_transpose_19_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(4096,8192)">
) -> (!nv_tensor_ir.tensor<bf16, "(8,4096,1024)">) {
  %bitcast_37088_1 = reshape %arg0 : <bf16, "(4096,8192)"> -> <bf16, "(4096,8,1024)">
  %transpose_4264_1 = transpose %bitcast_37088_1 permutation = [1, 0, 2] : <bf16, "(4096,8,1024)"> -> <bf16, "(8,4096,1024)">
  results %transpose_4264_1 : !nv_tensor_ir.tensor<bf16, "(8,4096,1024)">
}