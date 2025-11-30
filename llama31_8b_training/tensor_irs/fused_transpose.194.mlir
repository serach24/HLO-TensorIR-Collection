nv_tensor_ir.graph @fused_transpose_194_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(128256,512)">
) -> (!nv_tensor_ir.tensor<bf16, "(512,128256)">) {
  %convert_386_1 = convert %arg0 : <f32, "(128256,512)"> -> <bf16, "(128256,512)">
  %transpose_1866_1 = transpose %convert_386_1 permutation = [1, 0] : <bf16, "(128256,512)"> -> <bf16, "(512,128256)">
  results %transpose_1866_1 : !nv_tensor_ir.tensor<bf16, "(512,128256)">
}