
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, output: torch.Tensor):
    # param_0.948 -> p0
    constant_46_1 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_304_7 = nv_tensor_ir.broadcast(output.type, constant_46_1)
    multiply_207_7 = nv_tensor_ir.mul(p0, broadcast_304_7)
    constant_14_2 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_399_5 = nv_tensor_ir.broadcast(output.type, constant_14_2)
    add_60_5 = nv_tensor_ir.add(multiply_207_7, broadcast_399_5)
    bitcast_141_1 = add_60_5
    rsqrt_25_1 = nv_tensor_ir.rsqrt(bitcast_141_1)
    return rsqrt_25_1


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((16, 8192, 32), dtype=torch.float32, device="cuda")
    output_gpu = torch.zeros((1, 16, 8192, 32), dtype=torch.float32, device="cuda")
    
    # Compile the kernel
    shader = tensor_ir.compile(
        generated_kernel,
        p0_gpu,
        output=output_gpu,
        backend="tileIR",
    )
    
    # Create execution plan and run
    execution_plan = tensor_ir.create_execution_plan(shader, p0_gpu, output_gpu)
    workspace = tensor_ir.allocate_workspace(execution_plan)
    tensor_ir.launch_execution_plan(execution_plan, workspace)
    tensor_ir.deallocate_workspace(workspace)
    
    print("Kernel executed successfully!")
    print(f"Output shape: {output_gpu.shape}")
    print(f"Output (first 10): {output_gpu.flatten()[:10]}")
    
    return output_gpu, shader


if __name__ == "__main__":
    output, shader = run_kernel()
