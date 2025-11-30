nv_tensor_ir.graph @fused_select_clone(
  %arg0: !nv_tensor_ir.tensor<bf16, "(8,4096,2)">,
  %arg1: !nv_tensor_ir.tensor<si32, "(4096)">,
  %arg2: !nv_tensor_ir.tensor<i1, "(1,4096)">,
  %arg3: !nv_tensor_ir.tensor<si32, "(1)">
) -> (!nv_tensor_ir.tensor<bf16, "(8,4096,2)">) {
  %bitcast_145_42 = reshape %arg2 : <i1, "(1,4096)"> -> <i1, "(1,1,4096)">
  %constant_2403_3_scalar = constant -1024 : si32
  %constant_2403_3 = splat %constant_2403_3_scalar : <si32, "(1)">
  %add_4360_2 = add %arg3, %constant_2403_3 : <si32, "(1)">
  %broadcast_8283_243 = broadcast %add_4360_2 : <si32, "(1)"> -> <si32, "(4096)">
  %compare_1802_7 = cmp %arg1 gt %broadcast_8283_243 : !nv_tensor_ir.tensor<si32, "(4096)">
  %constant_2404_3_scalar = constant 1024 : si32
  %constant_2404_3 = splat %constant_2404_3_scalar : <si32, "(1)">
  %add_4359_2 = add %arg3, %constant_2404_3 : <si32, "(1)">
  %broadcast_8287_243 = broadcast %add_4359_2 : <si32, "(1)"> -> <si32, "(4096)">
  %compare_1803_7 = cmp %arg1 lt %broadcast_8287_243 : !nv_tensor_ir.tensor<si32, "(4096)">
  %and_567_5 = and %compare_1802_7, %compare_1803_7 : <i1, "(4096)">
  %bitcast_149_3 = reshape %and_567_5 : <i1, "(4096)"> -> <i1, "(1,1,4096)">
  %and_352_3 = and %bitcast_145_42, %bitcast_149_3 : <i1, "(1,1,4096)">
  %bitcast_150_3 = reshape %and_352_3 : <i1, "(1,1,4096)"> -> <i1, "(4096)">
  %broadcast_8856_3_reshape = reshape %bitcast_150_3 : <i1, "(4096)"> -> <i1, "(1,4096,1)">
  %broadcast_8856_3 = broadcast %broadcast_8856_3_reshape : <i1, "(1,4096,1)"> -> <i1, "(8,4096,2)">
  %constant_1636_2_scalar = constant -2.379000e+38 : bf16
  %constant_1636_2 = splat %constant_1636_2_scalar : <bf16, "(1)">
  %broadcast_8858_1_reshape = reshape %constant_1636_2 : <bf16, "(1)"> -> <bf16, "(1,1,1)">
  %broadcast_8858_1 = broadcast %broadcast_8858_1_reshape : <bf16, "(1,1,1)"> -> <bf16, "(8,4096,2)">
  %select_1323_1 = binary_select %broadcast_8856_3, %arg0, %broadcast_8858_1 : <bf16, "(8,4096,2)">
  results %select_1323_1 : !nv_tensor_ir.tensor<bf16, "(8,4096,2)">
}