
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, p2: torch.Tensor, output: torch.Tensor):
    # param_0.834 -> p0
    # param_1.1080 -> p1
    # param_2.636 -> p2
    bitcast_207_3 = p0
    constant_46_5 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_308_3 = nv_tensor_ir.broadcast(output.type, constant_46_5)
    multiply_208_3 = nv_tensor_ir.mul(p2, broadcast_308_3)
    constant_14_5 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_401_3 = nv_tensor_ir.broadcast(output.type, constant_14_5)
    add_61_3 = nv_tensor_ir.add(multiply_208_3, broadcast_401_3)
    bitcast_153_6 = add_61_3
    divide_47_5 = nv_tensor_ir.div(p1, bitcast_153_6)
    constant_31_2 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_434_3 = nv_tensor_ir.broadcast(output.type, constant_31_2)
    multiply_289_3 = nv_tensor_ir.mul(divide_47_5, broadcast_434_3)
    multiply_290_3 = nv_tensor_ir.mul(bitcast_207_3, multiply_289_3)
    constant_138_1 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.F32Type.get(), 0.0))
    broadcast_436_1 = nv_tensor_ir.broadcast(output.type, constant_138_1)
    multiply_291_1 = nv_tensor_ir.mul(multiply_290_3, broadcast_436_1)
    return multiply_291_1


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((16, 8192, 16), dtype=torch.float32, device="cuda")
    p1_gpu = torch.randn((1, 16, 8192, 16), dtype=torch.float32, device="cuda")
    p2_gpu = torch.randn((16, 8192, 16), dtype=torch.float32, device="cuda")
    output_gpu = torch.zeros((1, 16, 8192, 16), dtype=torch.float32, device="cuda")
    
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
