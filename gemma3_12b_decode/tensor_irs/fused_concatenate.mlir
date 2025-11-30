nv_tensor_ir.graph @fused_concatenate_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(128)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(128)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(256)">,
  %arg3: !nv_tensor_ir.tensor<f32, "(16)">,
  %arg4: !nv_tensor_ir.tensor<bf16, "(4096,1)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,1,16,256)">) {
  %bitcast_8655_8 = reshape %arg4 : <bf16, "(4096,1)"> -> <bf16, "(4096)">
  %bitcast_7155_7 = reshape %arg3 : <f32, "(16)"> -> <f32, "(1,1,16)">
  %constant_1178_5_scalar = constant 0.00390625 : f32
  %constant_1178_5 = splat %constant_1178_5_scalar : <f32, "(1)">
  %broadcast_8299_242_reshape = reshape %constant_1178_5 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_8299_242 = broadcast %broadcast_8299_242_reshape : <f32, "(1,1,1)"> -> <f32, "(1,1,16)">
  %multiply_6393_7 = mul %bitcast_7155_7, %broadcast_8299_242 : <f32, "(1,1,16)">
  %convert_4641_5 = convert %multiply_6393_7 : <f32, "(1,1,16)"> -> <bf16, "(1,1,16)">
  %constant_1047_99_scalar = constant 9.984000e-07 : bf16
  %constant_1047_99 = splat %constant_1047_99_scalar : <bf16, "(1)">
  %broadcast_8849_146_reshape = reshape %constant_1047_99 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_8849_146 = broadcast %broadcast_8849_146_reshape : <bf16, "(1,1,1)"> -> <bf16, "(1,1,16)">
  %add_4363_5 = add %convert_4641_5, %broadcast_8849_146 : <bf16, "(1,1,16)">
  %convert_6432_3 = convert %add_4363_5 : <bf16, "(1,1,16)"> -> <f32, "(1,1,16)">
  %rsqrt_869_5 = rsqrt %convert_6432_3 : <f32, "(1,1,16)">
  %convert_6433_5 = convert %rsqrt_869_5 : <f32, "(1,1,16)"> -> <bf16, "(1,1,16)">
  %bitcast_160_7 = reshape %convert_6433_5 : <bf16, "(1,1,16)"> -> <bf16, "(16)">
  %broadcast_6714_7_reshape = reshape %bitcast_160_7 : <bf16, "(16)"> -> <bf16, "(1,1,16,1)">
  %broadcast_6714_7 = broadcast %broadcast_6714_7_reshape : <bf16, "(1,1,16,1)"> -> <bf16, "(1,1,16,256)">
  %bitcast_161_5 = reshape %broadcast_6714_7 : <bf16, "(1,1,16,256)"> -> <bf16, "(4096)">
  %multiply_6009_5 = mul %bitcast_8655_8, %bitcast_161_5 : <bf16, "(4096)">
  %constant_1040_244_scalar = constant 1.0 : bf16
  %constant_1040_244 = splat %constant_1040_244_scalar : <bf16, "(1)">
  %broadcast_8294_386 = broadcast %constant_1040_244 : <bf16, "(1)"> -> <bf16, "(256)">
  %add_3973_5 = add %arg2, %broadcast_8294_386 : <bf16, "(256)">
  %broadcast_6715_3_reshape = reshape %add_3973_5 : <bf16, "(256)"> -> <bf16, "(1,1,1,256)">
  %broadcast_6715_3 = broadcast %broadcast_6715_3_reshape : <bf16, "(1,1,1,256)"> -> <bf16, "(1,1,16,256)">
  %bitcast_162_3 = reshape %broadcast_6715_3 : <bf16, "(1,1,16,256)"> -> <bf16, "(4096)">
  %multiply_6700_3 = mul %multiply_6009_5, %bitcast_162_3 : <bf16, "(4096)">
  %bitcast_163_29 = reshape %multiply_6700_3 : <bf16, "(4096)"> -> <bf16, "(1,1,16,256)">
  %convert_5999_29 = convert %bitcast_163_29 : <bf16, "(1,1,16,256)"> -> <f32, "(1,1,16,256)">
  %slice_1241_13 = slice %convert_5999_29 starts = [0, 0, 0, 0] limits = [1, 1, 16, 128] strides = [1, 1, 1, 1] : <f32, "(1,1,16,256)"> -> <f32, "(1,1,16,128)">
  %broadcast_6718_402_reshape = reshape %arg1 : <f32, "(128)"> -> <f32, "(1,1,1,128)">
  %broadcast_6718_402 = broadcast %broadcast_6718_402_reshape : <f32, "(1,1,1,128)"> -> <f32, "(1,1,16,128)">
  %multiply_3886_7 = mul %slice_1241_13, %broadcast_6718_402 : <f32, "(1,1,16,128)">
  %slice_1243_13 = slice %convert_5999_29 starts = [0, 0, 0, 128] limits = [1, 1, 16, 256] strides = [1, 1, 1, 1] : <f32, "(1,1,16,256)"> -> <f32, "(1,1,16,128)">
  %broadcast_6719_242_reshape = reshape %arg0 : <f32, "(128)"> -> <f32, "(1,1,1,128)">
  %broadcast_6719_242 = broadcast %broadcast_6719_242_reshape : <f32, "(1,1,1,128)"> -> <f32, "(1,1,16,128)">
  %multiply_3887_5 = mul %slice_1243_13, %broadcast_6719_242 : <f32, "(1,1,16,128)">
  %subtract_381_5 = sub %multiply_3886_7, %multiply_3887_5 : <f32, "(1,1,16,128)">
  %convert_5797_3 = convert %subtract_381_5 : <f32, "(1,1,16,128)"> -> <bf16, "(1,1,16,128)">
  %multiply_3888_7 = mul %slice_1243_13, %broadcast_6718_402 : <f32, "(1,1,16,128)">
  %multiply_3889_5 = mul %slice_1241_13, %broadcast_6719_242 : <f32, "(1,1,16,128)">
  %add_2660_5 = add %multiply_3888_7, %multiply_3889_5 : <f32, "(1,1,16,128)">
  %convert_5798_3 = convert %add_2660_5 : <f32, "(1,1,16,128)"> -> <bf16, "(1,1,16,128)">
  %concatenate_389_1 = concatenate %convert_5797_3, %convert_5798_3 dimension = 3 : (!nv_tensor_ir.tensor<bf16, "(1,1,16,128)">, !nv_tensor_ir.tensor<bf16, "(1,1,16,128)">) -> !nv_tensor_ir.tensor<bf16, "(1,1,16,256)">
  results %concatenate_389_1 : !nv_tensor_ir.tensor<bf16, "(1,1,16,256)">
}