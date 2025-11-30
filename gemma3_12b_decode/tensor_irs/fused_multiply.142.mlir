nv_tensor_ir.graph @fused_multiply_142_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(1,1,2,15360)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,1,15360)">) {
  %slice_855_1 = slice %arg0 starts = [0, 0, 0, 0] limits = [1, 1, 1, 15360] strides = [1, 1, 1, 1] : <bf16, "(1,1,2,15360)"> -> <bf16, "(1,1,1,15360)">
  %bitcast_181_6 = reshape %slice_855_1 : <bf16, "(1,1,1,15360)"> -> <bf16, "(1,1,15360)">
  %multiply_3897_3 = mul %bitcast_181_6, %bitcast_181_6 : <bf16, "(1,1,15360)">
  %multiply_3898_3 = mul %multiply_3897_3, %bitcast_181_6 : <bf16, "(1,1,15360)">
  %constant_1055_2_scalar = constant 0.04468 : bf16
  %constant_1055_2 = splat %constant_1055_2_scalar : <bf16, "(1)">
  %broadcast_6643_1_reshape = reshape %constant_1055_2 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_6643_1 = broadcast %broadcast_6643_1_reshape : <bf16, "(1,1,1)"> -> <bf16, "(1,1,15360)">
  %multiply_3899_1 = mul %multiply_3898_3, %broadcast_6643_1 : <bf16, "(1,1,15360)">
  %add_2667_3 = add %bitcast_181_6, %multiply_3899_1 : <bf16, "(1,1,15360)">
  %constant_1056_2_scalar = constant 0.7969 : bf16
  %constant_1056_2 = splat %constant_1056_2_scalar : <bf16, "(1)">
  %broadcast_6644_1_reshape = reshape %constant_1056_2 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_6644_1 = broadcast %broadcast_6644_1_reshape : <bf16, "(1,1,1)"> -> <bf16, "(1,1,15360)">
  %multiply_3900_1 = mul %add_2667_3, %broadcast_6644_1 : <bf16, "(1,1,15360)">
  %convert_6441_1 = convert %multiply_3900_1 : <bf16, "(1,1,15360)"> -> <f32, "(1,1,15360)">
  %tanh_96_9 = tanh_fwd %convert_6441_1 : <f32, "(1,1,15360)">
  %convert_6442_9 = convert %tanh_96_9 : <f32, "(1,1,15360)"> -> <bf16, "(1,1,15360)">
  %constant_1040_4_scalar = constant 1.0 : bf16
  %constant_1040_4 = splat %constant_1040_4_scalar : <bf16, "(1)">
  %broadcast_6645_1_reshape = reshape %constant_1040_4 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_6645_1 = broadcast %broadcast_6645_1_reshape : <bf16, "(1,1,1)"> -> <bf16, "(1,1,15360)">
  %add_2668_7 = add %convert_6442_9, %broadcast_6645_1 : <bf16, "(1,1,15360)">
  %constant_1058_2_scalar = constant 0.5 : bf16
  %constant_1058_2 = splat %constant_1058_2_scalar : <bf16, "(1)">
  %broadcast_6646_1_reshape = reshape %constant_1058_2 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_6646_1 = broadcast %broadcast_6646_1_reshape : <bf16, "(1,1,1)"> -> <bf16, "(1,1,15360)">
  %multiply_3901_5 = mul %add_2668_7, %broadcast_6646_1 : <bf16, "(1,1,15360)">
  %multiply_3902_3 = mul %bitcast_181_6, %multiply_3901_5 : <bf16, "(1,1,15360)">
  %slice_856_1 = slice %arg0 starts = [0, 0, 1, 0] limits = [1, 1, 2, 15360] strides = [1, 1, 1, 1] : <bf16, "(1,1,2,15360)"> -> <bf16, "(1,1,1,15360)">
  %bitcast_182_1 = reshape %slice_856_1 : <bf16, "(1,1,1,15360)"> -> <bf16, "(1,1,15360)">
  %multiply_3903_1 = mul %multiply_3902_3, %bitcast_182_1 : <bf16, "(1,1,15360)">
  results %multiply_3903_1 : !nv_tensor_ir.tensor<bf16, "(1,1,15360)">
}