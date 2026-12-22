// Read the 4x4 render target after a rectangle clear. Each lane reads one
// texel so the visibility test is independent of filtering and samplers.
cbuffer Indices : register(b0) { uint source_index; uint output_index; };

[RootSignature("RootFlags(CBV_SRV_UAV_HEAP_DIRECTLY_INDEXED), RootConstants(num32BitConstants=2, b0)")]
[numthreads(4, 4, 1)]
void main(uint3 id : SV_DispatchThreadID)
{
    Texture2D<float4> tex = ResourceDescriptorHeap[source_index];
    RWByteAddressBuffer result = ResourceDescriptorHeap[output_index];
    result.Store4((id.y * 4 + id.x) * 16, asuint(tex.Load(int3(id.xy, 0))));
}
