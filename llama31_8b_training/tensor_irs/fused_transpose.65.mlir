nv_tensor_ir.graph @fused_transpose_65_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(1)">,
  %arg1: !nv_tensor_ir.tensor<f32, "(512,32,128)">,
  %arg2: !nv_tensor_ir.tensor<f32, "(1)">,
  %arg3: !nv_tensor_ir.tensor<f32, "(32,128,512)">,
  %arg4: !nv_tensor_ir.tensor<f32, "(512,32,128)">,
  %arg5: !nv_tensor_ir.tensor<f32, "(1)">
) -> (!nv_tensor_ir.tensor<f32, "(512,32,128)">) {
  %bitcast_12823_3 = reshape %arg3 : <f32, "(32,128,512)"> -> <f32, "(4096,512)">
  %transpose_2669_3 = transpose %bitcast_12823_3 permutation = [1, 0] : <f32, "(4096,512)"> -> <f32, "(512,4096)">
  %bitcast_12824_1 = reshape %transpose_2669_3 : <f32, "(512,4096)"> -> <f32, "(512,32,128)">
  %broadcast_50_66_reshape = reshape %arg0 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_50_66 = broadcast %broadcast_50_66_reshape : <f32, "(1,1,1)"> -> <f32, "(512,32,128)">
  %broadcast_55_320_reshape = reshape %arg2 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_55_320 = broadcast %broadcast_55_320_reshape : <f32, "(1,1,1)"> -> <f32, "(512,32,128)">
  %broadcast_58_130_reshape = reshape %arg5 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_58_130 = broadcast %broadcast_58_130_reshape : <f32, "(1,1,1)"> -> <f32, "(512,32,128)">
  %divide_288_3 = div %arg4, %broadcast_58_130 : <f32, "(512,32,128)">
  %sqrt_358_1 = sqrt %divide_288_3 : <f32, "(512,32,128)">
  %constant_5660_6_scalar = constant 1.000000e-08 : f32
  %constant_5660_6 = splat %constant_5660_6_scalar : <f32, "(1)">
  %broadcast_59_66_reshape = reshape %constant_5660_6 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_59_66 = broadcast %broadcast_59_66_reshape : <f32, "(1,1,1)"> -> <f32, "(512,32,128)">
  %add_317_3 = add %sqrt_358_1, %broadcast_59_66 : <f32, "(512,32,128)">
  %multiply_773_5 = mul %broadcast_55_320, %add_317_3 : <f32, "(512,32,128)">
  %divide_289_3 = div %arg1, %multiply_773_5 : <f32, "(512,32,128)">
  %constant_13810_5_scalar = constant 0.1 : f32
  %constant_13810_5 = splat %constant_13810_5_scalar : <f32, "(1)">
  %broadcast_53_448_reshape = reshape %constant_13810_5 : <f32, "(1)"> -> <f32, "(1,1,1)">
  %broadcast_53_448 = broadcast %broadcast_53_448_reshape : <f32, "(1,1,1)"> -> <f32, "(512,32,128)">
  %multiply_774_5 = mul %bitcast_12824_1, %broadcast_53_448 : <f32, "(512,32,128)">
  %add_318_3 = add %divide_289_3, %multiply_774_5 : <f32, "(512,32,128)">
  %multiply_775_3 = mul %broadcast_50_66, %add_318_3 : <f32, "(512,32,128)">
  %add_319_1 = add %bitcast_12824_1, %multiply_775_3 : <f32, "(512,32,128)">
  results %add_319_1 : !nv_tensor_ir.tensor<f32, "(512,32,128)">
}