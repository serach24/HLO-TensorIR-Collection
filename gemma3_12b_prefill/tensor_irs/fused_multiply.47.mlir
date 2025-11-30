nv_tensor_ir.graph @fused_multiply_47_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(30720,11)">
) -> (!nv_tensor_ir.tensor<bf16, "(1,11,15360)">) {
  %bitcast_9712_6 = reshape %arg0 : <bf16, "(30720,11)"> -> <bf16, "(1,11,2,15360)">
  %slice_397_3 = slice %bitcast_9712_6 starts = [0, 0, 0, 0] limits = [1, 11, 1, 15360] strides = [1, 1, 1, 1] : <bf16, "(1,11,2,15360)"> -> <bf16, "(1,11,1,15360)">
  %bitcast_168_16 = reshape %slice_397_3 : <bf16, "(1,11,1,15360)"> -> <bf16, "(1,11,15360)">
  %multiply_1139_11 = mul %bitcast_168_16, %bitcast_168_16 : <bf16, "(1,11,15360)">
  %multiply_1140_9 = mul %multiply_1139_11, %bitcast_168_16 : <bf16, "(1,11,15360)">
  %constant_689_2_scalar = constant 0.04468 : bf16
  %constant_689_2 = splat %constant_689_2_scalar : <bf16, "(1)">
  %broadcast_690_148_reshape = reshape %constant_689_2 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_690_148 = broadcast %broadcast_690_148_reshape : <bf16, "(1,1,1)"> -> <bf16, "(1,11,15360)">
  %multiply_1141_7 = mul %multiply_1140_9, %broadcast_690_148 : <bf16, "(1,11,15360)">
  %add_1142_5 = add %bitcast_168_16, %multiply_1141_7 : <bf16, "(1,11,15360)">
  %constant_687_2_scalar = constant 0.7969 : bf16
  %constant_687_2 = splat %constant_687_2_scalar : <bf16, "(1)">
  %broadcast_688_50_reshape = reshape %constant_687_2 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_688_50 = broadcast %broadcast_688_50_reshape : <bf16, "(1,1,1)"> -> <bf16, "(1,11,15360)">
  %multiply_1143_3 = mul %add_1142_5, %broadcast_688_50 : <bf16, "(1,11,15360)">
  %convert_3118_7 = convert %multiply_1143_3 : <bf16, "(1,11,15360)"> -> <f32, "(1,11,15360)">
  %tanh_1144_7 = tanh_fwd %convert_3118_7 : <f32, "(1,11,15360)">
  %convert_3119_5 = convert %tanh_1144_7 : <f32, "(1,11,15360)"> -> <bf16, "(1,11,15360)">
  %constant_716_4_scalar = constant 1.0 : bf16
  %constant_716_4 = splat %constant_716_4_scalar : <bf16, "(1)">
  %broadcast_686_336_reshape = reshape %constant_716_4 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_686_336 = broadcast %broadcast_686_336_reshape : <bf16, "(1,1,1)"> -> <bf16, "(1,11,15360)">
  %add_1145_7 = add %convert_3119_5, %broadcast_686_336 : <bf16, "(1,11,15360)">
  %constant_683_2_scalar = constant 0.5 : bf16
  %constant_683_2 = splat %constant_683_2_scalar : <bf16, "(1)">
  %broadcast_684_240_reshape = reshape %constant_683_2 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_684_240 = broadcast %broadcast_684_240_reshape : <bf16, "(1,1,1)"> -> <bf16, "(1,11,15360)">
  %multiply_1146_5 = mul %add_1145_7, %broadcast_684_240 : <bf16, "(1,11,15360)">
  %multiply_1147_3 = mul %bitcast_168_16, %multiply_1146_5 : <bf16, "(1,11,15360)">
  %slice_1148_3 = slice %bitcast_9712_6 starts = [0, 0, 1, 0] limits = [1, 11, 2, 15360] strides = [1, 1, 1, 1] : <bf16, "(1,11,2,15360)"> -> <bf16, "(1,11,1,15360)">
  %bitcast_169_1 = reshape %slice_1148_3 : <bf16, "(1,11,1,15360)"> -> <bf16, "(1,11,15360)">
  %multiply_1150_1 = mul %multiply_1147_3, %bitcast_169_1 : <bf16, "(1,11,15360)">
  results %multiply_1150_1 : !nv_tensor_ir.tensor<bf16, "(1,11,15360)">
}