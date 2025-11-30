nv_tensor_ir.graph @fused_concatenate_191_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(1,1,4096,64)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(1,1,4096,64)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(4096,1024)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,4096,8,128)">) {
  %bitcast_35193_6 = reshape %arg2 : <bf16, "(4096,1024)"> -> <bf16, "(1,4096,8,128)">
  %slice_130_3 = slice %bitcast_35193_6 starts = [0, 0, 0, 0] limits = [1, 4096, 8, 64] strides = [1, 1, 1, 1] : <bf16, "(1,4096,8,128)"> -> <bf16, "(1,4096,8,64)">
  %bitcast_8_514 = reshape %arg1 : <bf16, "(1,1,4096,64)"> -> <bf16, "(4096,64)">
  %broadcast_5400_257_reshape = reshape %bitcast_8_514 : <bf16, "(4096,64)"> -> <bf16, "(1,4096,1,64)">
  %broadcast_5400_257 = broadcast %broadcast_5400_257_reshape : <bf16, "(1,4096,1,64)"> -> <bf16, "(1,4096,8,64)">
  %multiply_1742_3 = mul %slice_130_3, %broadcast_5400_257 : <bf16, "(1,4096,8,64)">
  %slice_131_3 = slice %bitcast_35193_6 starts = [0, 0, 0, 64] limits = [1, 4096, 8, 128] strides = [1, 1, 1, 1] : <bf16, "(1,4096,8,128)"> -> <bf16, "(1,4096,8,64)">
  %bitcast_9_770 = reshape %arg0 : <bf16, "(1,1,4096,64)"> -> <bf16, "(4096,64)">
  %broadcast_5401_385_reshape = reshape %bitcast_9_770 : <bf16, "(4096,64)"> -> <bf16, "(1,4096,1,64)">
  %broadcast_5401_385 = broadcast %broadcast_5401_385_reshape : <bf16, "(1,4096,1,64)"> -> <bf16, "(1,4096,8,64)">
  %multiply_1744_5 = mul %slice_131_3, %broadcast_5401_385 : <bf16, "(1,4096,8,64)">
  %subtract_66_3 = sub %multiply_1742_3, %multiply_1744_5 : <bf16, "(1,4096,8,64)">
  %multiply_1745_3 = mul %slice_131_3, %broadcast_5400_257 : <bf16, "(1,4096,8,64)">
  %multiply_1746_5 = mul %slice_130_3, %broadcast_5401_385 : <bf16, "(1,4096,8,64)">
  %add_2532_3 = add %multiply_1745_3, %multiply_1746_5 : <bf16, "(1,4096,8,64)">
  %concatenate_1_1 = concatenate %subtract_66_3, %add_2532_3 dimension = 3 : (!nv_tensor_ir.tensor<bf16, "(1,4096,8,64)">, !nv_tensor_ir.tensor<bf16, "(1,4096,8,64)">) -> !nv_tensor_ir.tensor<bf16, "(1,4096,8,128)">
  results %concatenate_1_1 : !nv_tensor_ir.tensor<bf16, "(1,4096,8,128)">
}