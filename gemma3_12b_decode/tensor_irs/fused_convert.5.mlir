nv_tensor_ir.graph @fused_convert_5_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(1,1,8,2)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(8,2)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(8,4096,2)">,
  %arg3: !nv_tensor_ir.tensor<i1, "(1,4096)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,1,8,4096,2)">) {
  %bitcast_364_61 = reshape %arg3 : <i1, "(1,4096)"> -> <i1, "(4096)">
  %broadcast_8864_61_reshape = reshape %bitcast_364_61 : <i1, "(4096)"> -> <i1, "(1,4096,1)">
  %broadcast_8864_61 = broadcast %broadcast_8864_61_reshape : <i1, "(1,4096,1)"> -> <i1, "(8,4096,2)">
  %constant_1636_63_scalar = constant -2.379000e+38 : bf16
  %constant_1636_63 = splat %constant_1636_63_scalar : <bf16, "(1)">
  %broadcast_8858_92_reshape = reshape %constant_1636_63 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_8858_92 = broadcast %broadcast_8858_92_reshape : <bf16, "(1,1,1)"> -> <bf16, "(8,4096,2)">
  %select_1329_3 = binary_select %broadcast_8864_61, %arg2, %broadcast_8858_92 : <bf16, "(8,4096,2)">
  %bitcast_2389_7 = reshape %select_1329_3 : <bf16, "(8,4096,2)"> -> <bf16, "(1,1,8,4096,2)">
  %bitcast_380_9 = reshape %arg1 : <bf16, "(8,2)"> -> <bf16, "(16)">
  %broadcast_6857_9_reshape = reshape %bitcast_380_9 : <bf16, "(16)"> -> <bf16, "(1,1,16,1)">
  %broadcast_6857_9 = broadcast %broadcast_6857_9_reshape : <bf16, "(1,1,16,1)"> -> <bf16, "(1,1,16,4096)">
  %bitcast_4834_7 = reshape %broadcast_6857_9 : <bf16, "(1,1,16,4096)"> -> <bf16, "(8,2,4096)">
  %transpose_1954_7 = transpose %bitcast_4834_7 permutation = [0, 2, 1] : <bf16, "(8,2,4096)"> -> <bf16, "(8,4096,2)">
  %bitcast_4835_7 = reshape %transpose_1954_7 : <bf16, "(8,4096,2)"> -> <bf16, "(1,1,8,4096,2)">
  %subtract_585_7 = sub %bitcast_2389_7, %bitcast_4835_7 : <bf16, "(1,1,8,4096,2)">
  %exponential_197_5 = exp %subtract_585_7 : <bf16, "(1,1,8,4096,2)">
  %convert_6519_4 = convert %exponential_197_5 : <bf16, "(1,1,8,4096,2)"> -> <f32, "(1,1,8,4096,2)">
  %bitcast_382_5 = reshape %arg0 : <bf16, "(1,1,8,2)"> -> <bf16, "(16)">
  %broadcast_6858_5_reshape = reshape %bitcast_382_5 : <bf16, "(16)"> -> <bf16, "(1,1,16,1)">
  %broadcast_6858_5 = broadcast %broadcast_6858_5_reshape : <bf16, "(1,1,16,1)"> -> <bf16, "(1,1,16,4096)">
  %bitcast_4836_3 = reshape %broadcast_6858_5 : <bf16, "(1,1,16,4096)"> -> <bf16, "(8,2,4096)">
  %transpose_1955_3 = transpose %bitcast_4836_3 permutation = [0, 2, 1] : <bf16, "(8,2,4096)"> -> <bf16, "(8,4096,2)">
  %bitcast_4837_3 = reshape %transpose_1955_3 : <bf16, "(8,4096,2)"> -> <bf16, "(1,1,8,4096,2)">
  %convert_6520_3 = convert %bitcast_4837_3 : <bf16, "(1,1,8,4096,2)"> -> <f32, "(1,1,8,4096,2)">
  %divide_1543_3 = div %convert_6519_4, %convert_6520_3 : <f32, "(1,1,8,4096,2)">
  %convert_6521_1 = convert %divide_1543_3 : <f32, "(1,1,8,4096,2)"> -> <bf16, "(1,1,8,4096,2)">
  results %convert_6521_1 : !nv_tensor_ir.tensor<bf16, "(1,1,8,4096,2)">
}