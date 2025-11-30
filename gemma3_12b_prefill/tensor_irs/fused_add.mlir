nv_tensor_ir.graph @fused_add_clone(
  %arg0: !nv_tensor_ir.tensor<si32, "(1)">
) -> (!nv_tensor_ir.tensor<si32, "(1)">) {
  %constant_691_5_scalar = constant 11 : si32
  %constant_691_5 = splat %constant_691_5_scalar : <si32, "(1)">
  %add_5320_1 = add %arg0, %constant_691_5 : <si32, "(1)">
  results %add_5320_1 : !nv_tensor_ir.tensor<si32, "(1)">
}