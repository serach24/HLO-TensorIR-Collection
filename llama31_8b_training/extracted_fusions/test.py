import sys
sys.path.insert(0, '/path/to/xla/bazel-bin/xla/tools')

from xla.tools.run_hlo_module_pb2 import RunHloModuleLiterals

# Read the proto
literals = RunHloModuleLiterals()
with open('./outputs/xla_output.xla', 'rb') as f:
    literals.ParseFromString(f.read())

# Print the result
result = literals.iterations[0].result
print("Shape info:", result.shape)
print("F32 values:", list(result.f32s)[:10])  # First 10 values
