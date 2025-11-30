nv_tensor_ir.graph @fused_convert_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(1,1,8,2)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(8,2)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(8,4096,2)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,1,8,4096,2)">) {
  %bitcast_2254_7 = reshape %arg2 : <bf16, "(8,4096,2)"> -> <bf16, "(1,1,8,4096,2)">
  %bitcast_167_9 = reshape %arg1 : <bf16, "(8,2)"> -> <bf16, "(16)">
  %broadcast_6722_9_reshape = reshape %bitcast_167_9 : <bf16, "(16)"> -> <bf16, "(1,1,16,1)">
  %broadcast_6722_9 = broadcast %broadcast_6722_9_reshape : <bf16, "(1,1,16,1)"> -> <bf16, "(1,1,16,4096)">
  %bitcast_4794_7 = reshape %broadcast_6722_9 : <bf16, "(1,1,16,4096)"> -> <bf16, "(8,2,4096)">
  %transpose_1934_7 = transpose %bitcast_4794_7 permutation = [0, 2, 1] : <bf16, "(8,2,4096)"> -> <bf16, "(8,4096,2)">
  %bitcast_4795_7 = reshape %transpose_1934_7 : <bf16, "(8,4096,2)"> -> <bf16, "(1,1,8,4096,2)">
  %subtract_580_7 = sub %bitcast_2254_7, %bitcast_4795_7 : <bf16, "(1,1,8,4096,2)">
  %exponential_192_5 = exp %subtract_580_7 : <bf16, "(1,1,8,4096,2)">
  %convert_6434_4 = convert %exponential_192_5 : <bf16, "(1,1,8,4096,2)"> -> <f32, "(1,1,8,4096,2)">
  %bitcast_169_5 = reshape %arg0 : <bf16, "(1,1,8,2)"> -> <bf16, "(16)">
  %broadcast_6723_5_reshape = reshape %bitcast_169_5 : <bf16, "(16)"> -> <bf16, "(1,1,16,1)">
  %broadcast_6723_5 = broadcast %broadcast_6723_5_reshape : <bf16, "(1,1,16,1)"> -> <bf16, "(1,1,16,4096)">
  %bitcast_4796_3 = reshape %broadcast_6723_5 : <bf16, "(1,1,16,4096)"> -> <bf16, "(8,2,4096)">
  %transpose_1935_3 = transpose %bitcast_4796_3 permutation = [0, 2, 1] : <bf16, "(8,2,4096)"> -> <bf16, "(8,4096,2)">
  %bitcast_4797_3 = reshape %transpose_1935_3 : <bf16, "(8,4096,2)"> -> <bf16, "(1,1,8,4096,2)">
  %convert_6435_3 = convert %bitcast_4797_3 : <bf16, "(1,1,8,4096,2)"> -> <f32, "(1,1,8,4096,2)">
  %divide_1538_3 = div %convert_6434_4, %convert_6435_3 : <f32, "(1,1,8,4096,2)">
  %convert_6436_1 = convert %divide_1538_3 : <f32, "(1,1,8,4096,2)"> -> <bf16, "(1,1,8,4096,2)">
  results %convert_6436_1 : !nv_tensor_ir.tensor<bf16, "(1,1,8,4096,2)">
}