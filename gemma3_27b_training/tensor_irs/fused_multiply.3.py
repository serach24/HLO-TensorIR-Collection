
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, p2: torch.Tensor, output: torch.Tensor):
    # param_0.975 -> p0
    # param_1.1081 -> p1
    # param_2.637 -> p2
    bitcast_222_3 = p1
    constant_46_4 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_304_5 = nv_tensor_ir.broadcast(output.type, constant_46_4)
    multiply_207_5 = nv_tensor_ir.mul(p2, broadcast_304_5)
    constant_14_4 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_399_3 = nv_tensor_ir.broadcast(output.type, constant_14_4)
    add_60_3 = nv_tensor_ir.add(multiply_207_5, broadcast_399_3)
    bitcast_141_6 = add_60_3
    divide_48_5 = nv_tensor_ir.div(p0, bitcast_141_6)
    constant_31_3 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_438_5 = nv_tensor_ir.broadcast(output.type, constant_31_3)
    multiply_292_5 = nv_tensor_ir.mul(divide_48_5, broadcast_438_5)
    multiply_293_3 = nv_tensor_ir.mul(bitcast_222_3, multiply_292_5)
    constant_138_2 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_440_1 = nv_tensor_ir.broadcast(output.type, constant_138_2)
    multiply_294_1 = nv_tensor_ir.mul(multiply_293_3, broadcast_440_1)
    return multiply_294_1


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((1, 16, 8192, 32), dtype=torch.float32, device="cuda")
    p1_gpu = torch.randn((16, 8192, 32), dtype=torch.float32, device="cuda")
    p2_gpu = torch.randn((16, 8192, 32), dtype=torch.float32, device="cuda")
    output_gpu = torch.zeros((1, 16, 8192, 32), dtype=torch.float32, device="cuda")
    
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
