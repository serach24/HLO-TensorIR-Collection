"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(21504,1)"}, {nv_tensor_ir.stride = "(21504,1)"}], function_type = (!nv_tensor_ir.tensor<bf16, "(131072,21504)">, !nv_tensor_ir.tensor<bf16, "(131072,21504)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">, res_attrs = [{nv_tensor_ir.stride = "(176160768,21504,1)"}], sym_name = "kernel_generated_kernel_10"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<bf16, "(131072,21504)">, %arg1: !nv_tensor_ir.tensor<bf16, "(131072,21504)">):
    %0 = "nv_tensor_ir.mul"(%arg1, %arg1) : (!nv_tensor_ir.tensor<bf16, "(131072,21504)">, !nv_tensor_ir.tensor<bf16, "(131072,21504)">) -> !nv_tensor_ir.tensor<bf16, "(131072,21504)">
    %1 = "nv_tensor_ir.mul"(%0, %arg1) : (!nv_tensor_ir.tensor<bf16, "(131072,21504)">, !nv_tensor_ir.tensor<bf16, "(131072,21504)">) -> !nv_tensor_ir.tensor<bf16, "(131072,21504)">
    %2 = "nv_tensor_ir.constant"() <{value = 0.000000e+00 : bf16}> : () -> bf16
    %3 = "nv_tensor_ir.broadcast"(%2) : (bf16) -> !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">
    %4 = "nv_tensor_ir.mul"(%1, %3) : (!nv_tensor_ir.tensor<bf16, "(131072,21504)">, !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">) -> !nv_tensor_ir.tensor<bf16, "(131072,21504)">
    %5 = "nv_tensor_ir.add"(%arg1, %4) : (!nv_tensor_ir.tensor<bf16, "(131072,21504)">, !nv_tensor_ir.tensor<bf16, "(131072,21504)">) -> !nv_tensor_ir.tensor<bf16, "(131072,21504)">
    %6 = "nv_tensor_ir.constant"() <{value = 0.000000e+00 : bf16}> : () -> bf16
    %7 = "nv_tensor_ir.broadcast"(%6) : (bf16) -> !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">
    %8 = "nv_tensor_ir.mul"(%5, %7) : (!nv_tensor_ir.tensor<bf16, "(131072,21504)">, !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">) -> !nv_tensor_ir.tensor<bf16, "(131072,21504)">
    %9 = "nv_tensor_ir.convert"(%8) : (!nv_tensor_ir.tensor<bf16, "(131072,21504)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">
    %10 = "nv_tensor_ir.tanh_fwd"(%9) : (!nv_tensor_ir.tensor<bf16, "(16,8192,21504)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">
    %11 = "nv_tensor_ir.convert"(%10) : (!nv_tensor_ir.tensor<bf16, "(16,8192,21504)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">
    %12 = "nv_tensor_ir.constant"() <{value = 0.000000e+00 : bf16}> : () -> bf16
    %13 = "nv_tensor_ir.broadcast"(%12) : (bf16) -> !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">
    %14 = "nv_tensor_ir.add"(%11, %13) : (!nv_tensor_ir.tensor<bf16, "(16,8192,21504)">, !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">
    %15 = "nv_tensor_ir.constant"() <{value = 0.000000e+00 : bf16}> : () -> bf16
    %16 = "nv_tensor_ir.broadcast"(%15) : (bf16) -> !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">
    %17 = "nv_tensor_ir.mul"(%14, %16) : (!nv_tensor_ir.tensor<bf16, "(16,8192,21504)">, !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">
    %18 = "nv_tensor_ir.mul"(%arg1, %17) : (!nv_tensor_ir.tensor<bf16, "(131072,21504)">, !nv_tensor_ir.tensor<bf16, "(16,8192,21504)">) -> !nv_tensor_ir.tensor<bf16, "(131072,21504)">
    %19 = "nv_tensor_ir.mul"(%18, %arg0) : (!nv_tensor_ir.tensor<bf16, "(131072,21504)">, !nv_tensor_ir.tensor<bf16, "(131072,21504)">) -> !nv_tensor_ir.tensor<bf16, "(131072,21504)">
    "nv_tensor_ir.results"(%19) : (!nv_tensor_ir.tensor<bf16, "(131072,21504)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
