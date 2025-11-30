"builtin.module"() ({
  "nv_tensor_ir.graph"() <{arg_attrs = [{nv_tensor_ir.stride = "(1)"}, {nv_tensor_ir.stride = "(1)"}, {nv_tensor_ir.stride = "(1)"}, {nv_tensor_ir.stride = "(1)"}, {nv_tensor_ir.stride = "(1)"}], function_type = (!nv_tensor_ir.tensor<f32, "(1)">, !nv_tensor_ir.tensor<f32, "(1)">, !nv_tensor_ir.tensor<bf16, "(1)">, !nv_tensor_ir.tensor<bf16, "(1)">, !nv_tensor_ir.tensor<bf16, "(1)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">, res_attrs = [{nv_tensor_ir.stride = "(44040192,5376,1)"}], sym_name = "kernel_generated_kernel_22"}> ({
  ^bb0(%arg0: !nv_tensor_ir.tensor<f32, "(1)">, %arg1: !nv_tensor_ir.tensor<f32, "(1)">, %arg2: !nv_tensor_ir.tensor<bf16, "(1)">, %arg3: !nv_tensor_ir.tensor<bf16, "(1)">, %arg4: !nv_tensor_ir.tensor<bf16, "(1)">):
    %0 = "nv_tensor_ir.convert"(%arg2) : (!nv_tensor_ir.tensor<bf16, "(1)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %1 = "nv_tensor_ir.broadcast"(%arg1) : (!nv_tensor_ir.tensor<f32, "(1)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %2 = "nv_tensor_ir.mul"(%0, %1) : (!nv_tensor_ir.tensor<bf16, "(16,8192,5376)">, !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %3 = "nv_tensor_ir.broadcast"(%arg4) : (!nv_tensor_ir.tensor<bf16, "(1)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %4 = "nv_tensor_ir.mul"(%arg3, %3) : (!nv_tensor_ir.tensor<bf16, "(1)">, !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">) -> !nv_tensor_ir.tensor<bf16, "(1)">
    %5 = "nv_tensor_ir.convert"(%4) : (!nv_tensor_ir.tensor<bf16, "(1)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %6 = "nv_tensor_ir.broadcast"(%arg0) : (!nv_tensor_ir.tensor<f32, "(1)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %7 = "nv_tensor_ir.mul"(%5, %6) : (!nv_tensor_ir.tensor<bf16, "(16,8192,5376)">, !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %8 = "nv_tensor_ir.add"(%2, %7) : (!nv_tensor_ir.tensor<bf16, "(16,8192,5376)">, !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    %9 = "nv_tensor_ir.convert"(%8) : (!nv_tensor_ir.tensor<bf16, "(16,8192,5376)">) -> !nv_tensor_ir.tensor<bf16, "(16,8192,5376)">
    "nv_tensor_ir.results"(%9) : (!nv_tensor_ir.tensor<bf16, "(16,8192,5376)">) -> ()
  }) : () -> ()
}) {gpu.container_module} : () -> ()
