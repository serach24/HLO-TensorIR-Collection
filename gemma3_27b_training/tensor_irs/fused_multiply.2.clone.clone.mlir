"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(5376,1)"}, {nv_tensor_ir.stride = "(131072,8192,1)"}, {nv_tensor_ir.stride = "(44040192,5376,1)"}], function_type = (!nv_tensor_ir.tensor<bf16, "(1,5376)">, !nv_tensor_ir.tensor<f32, "(1,16,8192)">, !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">, res_attrs = [{nv_tensor_ir.stride = "(44040192,5376,1)"}], sym_name = "kernel_generated_kernel_14"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<bf16, "(1,5376)">, %arg1: !nv_tensor_ir.tensor<f32, "(1,16,8192)">, %arg2: !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">):
    %0 = "nv_tensor_ir.convert"(%arg2) : (!nv_tensor_ir.tensor<bf16, "(16,8192,5376)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %1 = "nv_tensor_ir.broadcast"(%arg1) : (!nv_tensor_ir.tensor<f32, "(1,16,8192)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %2 = "nv_tensor_ir.mul"(%0, %1) : (!nv_tensor_ir.tensor<bf16, "(16,8192,5376)">, !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %3 = "nv_tensor_ir.convert"(%2) : (!nv_tensor_ir.tensor<bf16, "(16,8192,5376)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %4 = "nv_tensor_ir.broadcast"(%arg0) : (!nv_tensor_ir.tensor<bf16, "(1,5376)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %5 = "nv_tensor_ir.mul"(%3, %4) : (!nv_tensor_ir.tensor<bf16, "(16,8192,5376)">, !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    "nv_tensor_ir.results"(%5) : (!nv_tensor_ir.tensor<bf16, "(16,8192,5376)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
