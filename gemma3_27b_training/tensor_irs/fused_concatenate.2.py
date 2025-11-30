
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, p2: torch.Tensor, p3: torch.Tensor, p4: torch.Tensor, p5: torch.Tensor, output: torch.Tensor):
    # param_0.560 -> p0
    # param_1.615 -> p1
    # param_2.291 -> p2
    # param_3.164 -> p3
    # param_4.81 -> p4
    # param_5.40 -> p5
    bitcast_692_15 = p2
    convert_231_15 = nv_tensor_ir.convert(output.type, bitcast_692_15)
    bitcast_90_5 = p1
    broadcast_277_5 = nv_tensor_ir.broadcast(output.type, bitcast_90_5)
    multiply_122_3 = nv_tensor_ir.mul(convert_231_15, broadcast_277_5)
    concatenate_5_4 = nv_tensor_ir.concatenate(output.type, [p4, p5], dimension=3)
    bitcast_36_11 = p3
    broadcast_71_11 = nv_tensor_ir.broadcast(output.type, bitcast_36_11)
    multiply_117_3 = nv_tensor_ir.mul(concatenate_5_4, broadcast_71_11)
    convert_65_6 = nv_tensor_ir.convert(output.type, multiply_117_3)
    bitcast_35_9 = p0
    broadcast_67_9 = nv_tensor_ir.broadcast(output.type, bitcast_35_9)
    multiply_123_3 = nv_tensor_ir.mul(convert_65_6, broadcast_67_9)
    add_37_1 = nv_tensor_ir.add(multiply_122_3, multiply_123_3)
    convert_66_1 = nv_tensor_ir.convert(output.type, add_37_1)
    return convert_66_1


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((1, 16, 8192, 32), dtype=torch.float32, device="cuda")
    p1_gpu = torch.randn((1, 16, 8192, 32), dtype=torch.float32, device="cuda")
    p2_gpu = torch.randn((131072, 4096), dtype=torch.bfloat16, device="cuda")
    p3_gpu = torch.randn((1, 128), dtype=torch.bfloat16, device="cuda")
    p4_gpu = torch.randn((16, 8192, 32, 64), dtype=torch.bfloat16, device="cuda")
    p5_gpu = torch.randn((16, 8192, 32, 64), dtype=torch.bfloat16, device="cuda")
    output_gpu = torch.zeros((16, 8192, 32, 128), dtype=torch.bfloat16, device="cuda")
    
    # Compile the kernel
    shader = tensor_ir.compile(
        generated_kernel,
        p0_gpu, p1_gpu, p2_gpu, p3_gpu, p4_gpu, p5_gpu,
        output=output_gpu,
        backend="tileIR",
    )
    
    # Create execution plan and run
    execution_plan = tensor_ir.create_execution_plan(shader, p0_gpu, p1_gpu, p2_gpu, p3_gpu, p4_gpu, p5_gpu, output_gpu)
    workspace = tensor_ir.allocate_workspace(execution_plan)
    tensor_ir.launch_execution_plan(execution_plan, workspace)
    tensor_ir.deallocate_workspace(workspace)
    
    print("Kernel executed successfully!")
    print(f"Output shape: {output_gpu.shape}")
    print(f"Output (first 10): {output_gpu.flatten()[:10]}")
    
    return output_gpu, shader


if __name__ == "__main__":
    output, shader = run_kernel()
