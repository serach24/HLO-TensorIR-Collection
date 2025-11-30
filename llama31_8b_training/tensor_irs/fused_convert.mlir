nv_tensor_ir.graph @fused_convert_clone(
  %arg0: !nv_tensor_ir.tensor<si32, "(2)">
) -> (!nv_tensor_ir.tensor<f32, "(128)">) {
  %broadcast_in_dim_655_1_reshape = reshape %arg0 : <si32, "(2)"> -> <si32, "(1,2)">
  %broadcast_in_dim_655_1 = broadcast %broadcast_in_dim_655_1_reshape : <si32, "(1,2)"> -> <si32, "(64,2)">
  %bitcast_1601_1 = reshape %broadcast_in_dim_655_1 : <si32, "(64,2)"> -> <si32, "(128)">
  %convert_element_type_3357_1 = convert %bitcast_1601_1 : <si32, "(128)"> -> <f32, "(128)">
  results %convert_element_type_3357_1 : !nv_tensor_ir.tensor<f32, "(128)">
}