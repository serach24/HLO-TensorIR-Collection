
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, p2: torch.Tensor, output: torch.Tensor):
    # param_0.972 -> p0
    # param_1.1077 -> p1
    # param_2.633 -> p2
    bitcast_175_3 = p1
    constant_45_6 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_302_18 = nv_tensor_ir.broadcast(output.type, constant_45_6)
    multiply_210_5 = nv_tensor_ir.mul(p2, broadcast_302_18)
    constant_14_10 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_397_10 = nv_tensor_ir.broadcast(output.type, constant_14_10)
    add_63_3 = nv_tensor_ir.add(multiply_210_5, broadcast_397_10)
    bitcast_159_6 = add_63_3
    divide_45_5 = nv_tensor_ir.div(p0, bitcast_159_6)
    constant_31_5 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_431_16 = nv_tensor_ir.broadcast(output.type, constant_31_5)
    multiply_283_5 = nv_tensor_ir.mul(divide_45_5, broadcast_431_16)
    multiply_284_3 = nv_tensor_ir.mul(bitcast_175_3, multiply_283_5)
    constant_132_2 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_432_1 = nv_tensor_ir.broadcast(output.type, constant_132_2)
    multiply_285_1 = nv_tensor_ir.mul(multiply_284_3, broadcast_432_1)
    return multiply_285_1


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((1, 16, 8192), dtype=torch.float32, device="cuda")
    p1_gpu = torch.randn((16, 8192), dtype=torch.float32, device="cuda")
    p2_gpu = torch.randn((16, 8192), dtype=torch.float32, device="cuda")
    output_gpu = torch.zeros((1, 16, 8192), dtype=torch.float32, device="cuda")
    
    # Compile the kernel
    shader = tensor_ir.compile(
        generated_kernel,
        p0_gpu, p1_gpu, p2_gpu,
        output=output_gpu,
        backend="tileIR",
    )
    
    # Create execution plan and run
    execution_plan = tensor_ir.create_execution_plan(shader, p0_gpu, p1_gpu, p2_gpu, output_gpu)
    workspace = tensor_ir.allocate_workspace(execution_plan)
    tensor_ir.launch_execution_plan(execution_plan, workspace)
    tensor_ir.deallocate_workspace(workspace)
    
    print("Kernel executed successfully!")
    print(f"Output shape: {output_gpu.shape}")
    print(f"Output (first 10): {output_gpu.flatten()[:10]}")
    
    return output_gpu, shader


if __name__ == "__main__":
    output, shader = run_kernel()
