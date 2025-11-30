nv_tensor_ir.graph @fused_multiply_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(8192,14336)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(8192,14336)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,8,1024,14336)">) {
  %bitcast_35981_12 = reshape %arg1 : <bf16, "(8192,14336)"> -> <bf16, "(1,8,1024,14336)">
  %constant_4121_66_scalar = constant 1.0 : bf16
  %constant_4121_66 = splat %constant_4121_66_scalar : <bf16, "(1)">
  %convert_8927_33 = convert %constant_4121_66 : <bf16, "(1)"> -> <f32, "(1)">
  %broadcast_6096_320_reshape = reshape %convert_8927_33 : <f32, "(1)"> -> <f32, "(1,1,1,1)">
  %broadcast_6096_320 = broadcast %broadcast_6096_320_reshape : <f32, "(1,1,1,1)"> -> <f32, "(1,8,1024,14336)">
  %convert_3329_11 = convert %bitcast_35981_12 : <bf16, "(1,8,1024,14336)"> -> <f32, "(1,8,1024,14336)">
  %negate_190_9 = neg %convert_3329_11 : <f32, "(1,8,1024,14336)">
  %convert_3330_7 = convert %negate_190_9 : <f32, "(1,8,1024,14336)"> -> <bf16, "(1,8,1024,14336)">
  %exponential_189_5 = exp %convert_3330_7 : <bf16, "(1,8,1024,14336)">
  %broadcast_5440_353_reshape = reshape %constant_4121_66 : <bf16, "(1)"> -> <bf16, "(1,1,1,1)">
  %broadcast_5440_353 = broadcast %broadcast_5440_353_reshape : <bf16, "(1,1,1,1)"> -> <bf16, "(1,8,1024,14336)">
  %add_3381_3 = add %exponential_189_5, %broadcast_5440_353 : <bf16, "(1,8,1024,14336)">
  %convert_3332_5 = convert %add_3381_3 : <bf16, "(1,8,1024,14336)"> -> <f32, "(1,8,1024,14336)">
  %divide_672_7 = div %broadcast_6096_320, %convert_3332_5 : <f32, "(1,8,1024,14336)">
  %convert_3333_5 = convert %divide_672_7 : <f32, "(1,8,1024,14336)"> -> <bf16, "(1,8,1024,14336)">
  %multiply_3141_3 = mul %bitcast_35981_12, %convert_3333_5 : <bf16, "(1,8,1024,14336)">
  %bitcast_35984_1 = reshape %arg0 : <bf16, "(8192,14336)"> -> <bf16, "(1,8,1024,14336)">
  %multiply_3143_1 = mul %multiply_3141_3, %bitcast_35984_1 : <bf16, "(1,8,1024,14336)">
  results %multiply_3143_1 : !nv_tensor_ir.tensor<bf16, "(1,8,1024,14336)">
}