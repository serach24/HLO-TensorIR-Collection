nv_tensor_ir.graph @fused_slice_46_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(2,11,2048)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,1,11,8,256)">) {
  %bitcast_5048_2 = reshape %arg0 : <bf16, "(2,11,2048)"> -> <bf16, "(2,1,11,8,256)">
  %slice_1202_1 = slice %bitcast_5048_2 starts = [1, 0, 0, 0, 0] limits = [2, 1, 11, 8, 256] strides = [1, 1, 1, 1, 1] : <bf16, "(2,1,11,8,256)"> -> <bf16, "(1,1,11,8,256)">
  results %slice_1202_1 : !nv_tensor_ir.tensor<bf16, "(1,1,11,8,256)">
}