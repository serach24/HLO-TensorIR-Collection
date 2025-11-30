nv_tensor_ir.graph @fused_add_96_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(1,1,3840)">,
  %arg1: !nv_tensor_ir.tensor<bf16, "(3840)">,
  %arg2: !nv_tensor_ir.tensor<bf16, "(3840)">,
  %arg3: !nv_tensor_ir.tensor<f32, "(1)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,1,3840)">) {
  %constant_2456_2_scalar = constant 2.604167e-04 : f32
  %constant_2456_2 = splat %constant_2456_2_scalar : <f32, "(1)">
  %multiply_6895_3 = mul %arg3, %constant_2456_2 : <f32, "(1)">
  %convert_5269_3 = convert %multiply_6895_3 : <f32, "(1)"> -> <bf16, "(1)">
  %constant_1047_4_scalar = constant 9.984000e-07 : bf16
  %constant_1047_4 = splat %constant_1047_4_scalar : <bf16, "(1)">
  %add_4684_3 = add %convert_5269_3, %constant_1047_4 : <bf16, "(1)">
  %convert_6443_5 = convert %add_4684_3 : <bf16, "(1)"> -> <f32, "(1)">
  %rsqrt_1157_5 = rsqrt %convert_6443_5 : <f32, "(1)">
  %convert_6444_3 = convert %rsqrt_1157_5 : <f32, "(1)"> -> <bf16, "(1)">
  %broadcast_8309_5 = broadcast %convert_6444_3 : <bf16, "(1)"> -> <bf16, "(3840)">
  %multiply_6013_5 = mul %arg2, %broadcast_8309_5 : <bf16, "(3840)">
  %constant_1040_54_scalar = constant 1.0 : bf16
  %constant_1040_54 = splat %constant_1040_54_scalar : <bf16, "(1)">
  %broadcast_8280_763 = broadcast %constant_1040_54 : <bf16, "(1)"> -> <bf16, "(3840)">
  %add_3977_5 = add %arg1, %broadcast_8280_763 : <bf16, "(3840)">
  %multiply_6702_3 = mul %multiply_6013_5, %add_3977_5 : <bf16, "(3840)">
  %bitcast_184_1 = reshape %multiply_6702_3 : <bf16, "(3840)"> -> <bf16, "(1,1,3840)">
  %add_2672_1 = add %bitcast_184_1, %arg0 : <bf16, "(1,1,3840)">
  results %add_2672_1 : !nv_tensor_ir.tensor<bf16, "(1,1,3840)">
}