nv_tensor_ir.graph @fused_slice_47_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(2,2048,11)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,1,11,8,256)">) {
  %transpose_1154_1 = transpose %arg0 permutation = [0, 2, 1] : <bf16, "(2,2048,11)"> -> <bf16, "(2,11,2048)">
  %bitcast_5038_2 = reshape %transpose_1154_1 : <bf16, "(2,11,2048)"> -> <bf16, "(2,1,11,8,256)">
  %slice_804_1 = slice %bitcast_5038_2 starts = [1, 0, 0, 0, 0] limits = [2, 1, 11, 8, 256] strides = [1, 1, 1, 1, 1] : <bf16, "(2,1,11,8,256)"> -> <bf16, "(1,1,11,8,256)">
  results %slice_804_1 : !nv_tensor_ir.tensor<bf16, "(1,1,11,8,256)">
}