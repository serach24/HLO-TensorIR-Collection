nv_tensor_ir.graph @fused_rsqrt_64_clone(
  %arg0: !nv_tensor_ir.tensor<f32, "(4096)">
) -> (!nv_tensor_ir.tensor<f32, "(1,4096,1)">) {
  %bitcast_31281_7 = reshape %arg0 : <f32, "(4096)"> -> <f32, "(1,4096)">
  %constant_3957_1_scalar = constant 2.441406e-04 : f32
  %constant_3957_1 = splat %constant_3957_1_scalar : <f32, "(1)">
  %broadcast_5380_199_reshape = reshape %constant_3957_1 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5380_199 = broadcast %broadcast_5380_199_reshape : <f32, "(1,1)"> -> <f32, "(1,4096)">
  %multiply_3147_7 = mul %bitcast_31281_7, %broadcast_5380_199 : <f32, "(1,4096)">
  %constant_3958_1_scalar = constant 1.000000e-05 : f32
  %constant_3958_1 = splat %constant_3958_1_scalar : <f32, "(1)">
  %broadcast_5381_69_reshape = reshape %constant_3958_1 : <f32, "(1)"> -> <f32, "(1,1)">
  %broadcast_5381_69 = broadcast %broadcast_5381_69_reshape : <f32, "(1,1)"> -> <f32, "(1,4096)">
  %add_3383_5 = add %multiply_3147_7, %broadcast_5381_69 : <f32, "(1,4096)">
  %bitcast_1519_1 = reshape %add_3383_5 : <f32, "(1,4096)"> -> <f32, "(1,4096,1)">
  %rsqrt_128_1 = rsqrt %bitcast_1519_1 : <f32, "(1,4096,1)">
  results %rsqrt_128_1 : !nv_tensor_ir.tensor<f32, "(1,4096,1)">
}