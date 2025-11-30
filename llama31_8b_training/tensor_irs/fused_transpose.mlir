nv_tensor_ir.graph @fused_transpose_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(512,32,128)">
) -> (!nv_tensor_ir.tensor<f32, "(4096,512)">) {
  %bitcast_12959_1 = reshape %arg0 : <f32, "(512,32,128)"> -> <f32, "(512,4096)">
  %transpose_2737_1 = transpose %bitcast_12959_1 permutation = [1, 0] : <f32, "(512,4096)"> -> <f32, "(4096,512)">
  results %transpose_2737_1 : !nv_tensor_ir.tensor<f32, "(4096,512)">
}