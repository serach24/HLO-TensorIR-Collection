nv_tensor_ir.graph @fused_concatenate_158_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(1,1,4096,64)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(1,1,4096,64)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(1,4096,8,128)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,4096,8,128)">) {
  %slice_392_1 = slice %arg2 starts = [0, 0, 0, 64] limits = [1, 4096, 8, 128] strides = [1, 1, 1, 1] : <bf16, "(1,4096,8,128)"> -> <bf16, "(1,4096,8,64)">
  %bitcast_1535_42 = reshape %arg0 : <bf16, "(1,1,4096,64)"> -> <bf16, "(4096,64)">
  %broadcast_7233_17_reshape = reshape %bitcast_1535_42 : <bf16, "(4096,64)"> -> <bf16, "(1,4096,1,64)">
  %broadcast_7233_17 = broadcast %broadcast_7233_17_reshape : <bf16, "(1,4096,1,64)"> -> <bf16, "(1,4096,8,64)">
  %multiply_3232_5 = mul %slice_392_1, %broadcast_7233_17 : <bf16, "(1,4096,8,64)">
  %slice_393_1 = slice %arg2 starts = [0, 0, 0, 0] limits = [1, 4096, 8, 64] strides = [1, 1, 1, 1] : <bf16, "(1,4096,8,128)"> -> <bf16, "(1,4096,8,64)">
  %bitcast_1534_30 = reshape %arg1 : <bf16, "(1,1,4096,64)"> -> <bf16, "(4096,64)">
  %broadcast_7232_13_reshape = reshape %bitcast_1534_30 : <bf16, "(4096,64)"> -> <bf16, "(1,4096,1,64)">
  %broadcast_7232_13 = broadcast %broadcast_7232_13_reshape : <bf16, "(1,4096,1,64)"> -> <bf16, "(1,4096,8,64)">
  %multiply_3234_3 = mul %slice_393_1, %broadcast_7232_13 : <bf16, "(1,4096,8,64)">
  %add_3432_3 = add %multiply_3232_5, %multiply_3234_3 : <bf16, "(1,4096,8,64)">
  %multiply_3235_3 = mul %slice_392_1, %broadcast_7232_13 : <bf16, "(1,4096,8,64)">
  %convert_3339_5 = convert %slice_393_1 : <bf16, "(1,4096,8,64)"> -> <f32, "(1,4096,8,64)">
  %negate_193_5 = neg %convert_3339_5 : <f32, "(1,4096,8,64)">
  %convert_3340_3 = convert %negate_193_5 : <f32, "(1,4096,8,64)"> -> <bf16, "(1,4096,8,64)">
  %multiply_3236_5 = mul %convert_3340_3, %broadcast_7233_17 : <bf16, "(1,4096,8,64)">
  %add_3433_3 = add %multiply_3235_3, %multiply_3236_5 : <bf16, "(1,4096,8,64)">
  %concatenate_199_1 = concatenate %add_3432_3, %add_3433_3 dimension = 3 : (!nv_tensor_ir.tensor<bf16, "(1,4096,8,64)">, !nv_tensor_ir.tensor<bf16, "(1,4096,8,64)">) -> !nv_tensor_ir.tensor<bf16, "(1,4096,8,128)">
  results %concatenate_199_1 : !nv_tensor_ir.tensor<bf16, "(1,4096,8,128)">
}