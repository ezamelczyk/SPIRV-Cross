#include <metal_stdlib>
#include <simd/simd.h>

using namespace metal;

struct UBO
{
    float4x4 uMVP;
    float4 uOffsets[64];
};

struct spvDescriptorSetBuffer0
{
    constant UBO* m_21 [[id(0)]];
};

struct main0_out
{
    float4 gl_Position [[position]];
};

struct main0_in
{
    float4 aVertex [[attribute(0)]];
};

vertex main0_out main0(main0_in in [[stage_in]], constant spvDescriptorSetBuffer0& spvDescriptorSet0 [[buffer(0)]], constant uint* spvDrawIndex [[buffer(19)]])
{
    main0_out out = {};
    out.gl_Position = (*spvDescriptorSet0.m_21).uMVP * (in.aVertex + (*spvDescriptorSet0.m_21).uOffsets[spvDrawIndex[0]]);
    return out;
}

