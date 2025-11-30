nv_tensor_ir.graph @fused_concatenate_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(1,1,4096,64)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(1,1,4096,64)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(4096,4096)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,4096,32,128)">) {
  %bitcast_35190_6 = reshape %arg2 : <bf16, "(4096,4096)"> -> <bf16, "(1,4096,32,128)">
  %slice_128_3 = slice %bitcast_35190_6 starts = [0, 0, 0, 0] limits = [1, 4096, 32, 64] strides = [1, 1, 1, 1] : <bf16, "(1,4096,32,128)"> -> <bf16, "(1,4096,32,64)">
  %bitcast_8_262 = reshape %arg1 : <bf16, "(1,1,4096,64)"> -> <bf16, "(4096,64)">
  %broadcast_5389_133_reshape = reshape %bitcast_8_262 : <bf16, "(4096,64)"> -> <bf16, "(1,4096,1,64)">
  %broadcast_5389_133 = broadcast %broadcast_5389_133_reshape : <bf16, "(1,4096,1,64)"> -> <bf16, "(1,4096,32,64)">
  %multiply_1734_3 = mul %slice_128_3, %broadcast_5389_133 : <bf16, "(1,4096,32,64)">
  %slice_129_3 = slice %bitcast_35190_6 starts = [0, 0, 0, 64] limits = [1, 4096, 32, 128] strides = [1, 1, 1, 1] : <bf16, "(1,4096,32,128)"> -> <bf16, "(1,4096,32,64)">
  %bitcast_9_388 = reshape %arg0 : <bf16, "(1,1,4096,64)"> -> <bf16, "(4096,64)">
  %broadcast_5391_259_reshape = reshape %bitcast_9_388 : <bf16, "(4096,64)"> -> <bf16, "(1,4096,1,64)">
  %broadcast_5391_259 = broadcast %broadcast_5391_259_reshape : <bf16, "(1,4096,1,64)"> -> <bf16, "(1,4096,32,64)">
  %multiply_1736_5 = mul %slice_129_3, %broadcast_5391_259 : <bf16, "(1,4096,32,64)">
  %subtract_65_3 = sub %multiply_1734_3, %multiply_1736_5 : <bf16, "(1,4096,32,64)">
  %multiply_1737_3 = mul %slice_129_3, %broadcast_5389_133 : <bf16, "(1,4096,32,64)">
  %multiply_1738_5 = mul %slice_128_3, %broadcast_5391_259 : <bf16, "(1,4096,32,64)">
  %add_2531_3 = add %multiply_1737_3, %multiply_1738_5 : <bf16, "(1,4096,32,64)">
  %concatenate_0_1 = concatenate %subtract_65_3, %add_2531_3 dimension = 3 : (!nv_tensor_ir.tensor<bf16, "(1,4096,32,64)">, !nv_tensor_ir.tensor<bf16, "(1,4096,32,64)">) -> !nv_tensor_ir.tensor<bf16, "(1,4096,32,128)">
  results %concatenate_0_1 : !nv_tensor_ir.tensor<bf16, "(1,4096,32,128)">
}