nv_tensor_ir.graph @fused_transpose_259_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(14336,512)">
) -> (!nv_tensor_ir.tensor<bf16, "(512,14336)">) {
  %convert_513_1 = convert %arg0 : <f32, "(14336,512)"> -> <bf16, "(14336,512)">
  %transpose_1993_1 = transpose %convert_513_1 permutation = [1, 0] : <bf16, "(14336,512)"> -> <bf16, "(512,14336)">
  results %transpose_1993_1 : !nv_tensor_ir.tensor<bf16, "(512,14336)">
}