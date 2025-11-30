nv_tensor_ir.graph @fused_concatenate_33_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(1,1,4096,64)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(1,1,4096,64)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(1,4096,32,128)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,4096,32,128)">) {
  %slice_394_1 = slice %arg2 starts = [0, 0, 0, 64] limits = [1, 4096, 32, 128] strides = [1, 1, 1, 1] : <bf16, "(1,4096,32,128)"> -> <bf16, "(1,4096,32,64)">
  %bitcast_1535_24 = reshape %arg0 : <bf16, "(1,1,4096,64)"> -> <bf16, "(4096,64)">
  %broadcast_7226_23_reshape = reshape %bitcast_1535_24 : <bf16, "(4096,64)"> -> <bf16, "(1,4096,1,64)">
  %broadcast_7226_23 = broadcast %broadcast_7226_23_reshape : <bf16, "(1,4096,1,64)"> -> <bf16, "(1,4096,32,64)">
  %multiply_3238_5 = mul %slice_394_1, %broadcast_7226_23 : <bf16, "(1,4096,32,64)">
  %slice_395_1 = slice %arg2 starts = [0, 0, 0, 0] limits = [1, 4096, 32, 64] strides = [1, 1, 1, 1] : <bf16, "(1,4096,32,128)"> -> <bf16, "(1,4096,32,64)">
  %bitcast_1534_18 = reshape %arg1 : <bf16, "(1,1,4096,64)"> -> <bf16, "(4096,64)">
  %broadcast_7225_17_reshape = reshape %bitcast_1534_18 : <bf16, "(4096,64)"> -> <bf16, "(1,4096,1,64)">
  %broadcast_7225_17 = broadcast %broadcast_7225_17_reshape : <bf16, "(1,4096,1,64)"> -> <bf16, "(1,4096,32,64)">
  %multiply_3240_3 = mul %slice_395_1, %broadcast_7225_17 : <bf16, "(1,4096,32,64)">
  %add_3435_3 = add %multiply_3238_5, %multiply_3240_3 : <bf16, "(1,4096,32,64)">
  %multiply_3241_3 = mul %slice_394_1, %broadcast_7225_17 : <bf16, "(1,4096,32,64)">
  %convert_3341_5 = convert %slice_395_1 : <bf16, "(1,4096,32,64)"> -> <f32, "(1,4096,32,64)">
  %negate_194_5 = neg %convert_3341_5 : <f32, "(1,4096,32,64)">
  %convert_3342_3 = convert %negate_194_5 : <f32, "(1,4096,32,64)"> -> <bf16, "(1,4096,32,64)">
  %multiply_3242_5 = mul %convert_3342_3, %broadcast_7226_23 : <bf16, "(1,4096,32,64)">
  %add_3436_3 = add %multiply_3241_3, %multiply_3242_5 : <bf16, "(1,4096,32,64)">
  %concatenate_200_1 = concatenate %add_3435_3, %add_3436_3 dimension = 3 : (!nv_tensor_ir.tensor<bf16, "(1,4096,32,64)">, !nv_tensor_ir.tensor<bf16, "(1,4096,32,64)">) -> !nv_tensor_ir.tensor<bf16, "(1,4096,32,128)">
  results %concatenate_200_1 : !nv_tensor_ir.tensor<bf16, "(1,4096,32,128)">
}