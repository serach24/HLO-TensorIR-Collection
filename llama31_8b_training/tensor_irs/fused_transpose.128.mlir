nv_tensor_ir.graph @fused_transpose_128_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(32,128,512)">
) -> (!nv_tensor_ir.tensor<bf16, "(512,4096)">) {
  %convert_514_1 = convert %arg0 : <f32, "(32,128,512)"> -> <bf16, "(32,128,512)">
  %bitcast_12511_1 = reshape %convert_514_1 : <bf16, "(32,128,512)"> -> <bf16, "(4096,512)">
  %transpose_2513_1 = transpose %bitcast_12511_1 permutation = [1, 0] : <bf16, "(4096,512)"> -> <bf16, "(512,4096)">
  results %transpose_2513_1 : !nv_tensor_ir.tensor<bf16, "(512,4096)">
}