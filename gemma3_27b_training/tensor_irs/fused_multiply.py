
import torch
import nv_tensor_ir.tensor_ir_dsl as tensor_ir
from nv_tensor_ir._mlir.dialects import nv_tensor_ir
from nv_tensor_ir._mlir import ir

@tensor_ir.kernel
def generated_kernel(p0: torch.Tensor, p1: torch.Tensor, output: torch.Tensor):
    # param_0.52 -> p0
    # param_1.29 -> p1
    bitcast_740_6 = p1
    multiply_263_3 = nv_tensor_ir.mul(bitcast_740_6, bitcast_740_6)
    multiply_264_3 = nv_tensor_ir.mul(multiply_263_3, bitcast_740_6)
    constant_116_1 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.BF16Type.get(), 0.0))
    broadcast_377_1 = nv_tensor_ir.broadcast(output.type, constant_116_1)
    multiply_265_1 = nv_tensor_ir.mul(multiply_264_3, broadcast_377_1)
    add_55_3 = nv_tensor_ir.add(bitcast_740_6, multiply_265_1)
    constant_118_1 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.BF16Type.get(), 0.0))
    broadcast_378_1 = nv_tensor_ir.broadcast(output.type, constant_118_1)
    multiply_266_1 = nv_tensor_ir.mul(add_55_3, broadcast_378_1)
    convert_274_11 = nv_tensor_ir.convert(output.type, multiply_266_1)
    tanh_2_11 = nv_tensor_ir.tanh_fwd(convert_274_11)
    convert_275_9 = nv_tensor_ir.convert(output.type, tanh_2_11)
    constant_120_1 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.BF16Type.get(), 0.0))
    broadcast_379_1 = nv_tensor_ir.broadcast(output.type, constant_120_1)
    add_56_7 = nv_tensor_ir.add(convert_275_9, broadcast_379_1)
    constant_122_1 = nv_tensor_ir.constant(ir.FloatAttr.get(ir.BF16Type.get(), 0.0))
    broadcast_381_1 = nv_tensor_ir.broadcast(output.type, constant_122_1)
    multiply_267_5 = nv_tensor_ir.mul(add_56_7, broadcast_381_1)
    multiply_268_3 = nv_tensor_ir.mul(bitcast_740_6, multiply_267_5)
    bitcast_743_1 = p0
    multiply_269_1 = nv_tensor_ir.mul(multiply_268_3, bitcast_743_1)
    return multiply_269_1


# ============================================================
# Execution code
# ============================================================

def run_kernel():
    """Run the generated TensorIR kernel"""
    p0_gpu = torch.randn((131072, 21504), dtype=torch.bfloat16, device="cuda")
    p1_gpu = torch.randn((131072, 21504), dtype=torch.bfloat16, device="cuda")
    output_gpu = torch.zeros((16, 8192, 21504), dtype=torch.bfloat16, device="cuda")
    
    # Compile the kernel
    shader = tensor_ir.compile(
        generated_kernel,
        p0_gpu, p1_gpu,
        output=output_gpu,
        backend="tileIR",
    )
    
    # Create execution plan and run
    execution_plan = tensor_ir.create_execution_plan(shader, p0_gpu, p1_gpu, output_gpu)
    workspace = tensor_ir.allocate_workspace(execution_plan)
    tensor_ir.launch_execution_plan(execution_plan, workspace)
    tensor_ir.deallocate_workspace(workspace)
    
    print("Kernel executed successfully!")
    print(f"Output shape: {output_gpu.shape}")
    print(f"Output (first 10): {output_gpu.flatten()[:10]}")
    
    return output_gpu, shader


if __name__ == "__main__":
    output, shader = run_kernel()
