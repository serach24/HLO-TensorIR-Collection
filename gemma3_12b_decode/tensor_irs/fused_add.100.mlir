nv_tensor_ir.graph @fused_add_100_clone(
  %arg0: !nv_tensor_ir.tensor<si32, "(1)">
) -> (!nv_tensor_ir.tensor<si32, "(1)">) {
  %constant_1156_4_scalar = constant 1 : si32
  %constant_1156_4 = splat %constant_1156_4_scalar : <si32, "(1)">
  %add_3867_1 = add %arg0, %constant_1156_4 : <si32, "(1)">
  results %add_3867_1 : !nv_tensor_ir.tensor<si32, "(1)">
}