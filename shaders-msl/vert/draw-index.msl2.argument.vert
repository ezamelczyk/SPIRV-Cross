#version 460
#extension GL_ARB_shader_draw_parameters : require

layout(std140, set = 0, binding = 0) uniform UBO
{
    mat4 uMVP;
    vec4 uOffsets[64];
};

layout(location = 0) in vec4 aVertex;

void main()
{
    gl_Position = uMVP * (aVertex + uOffsets[gl_DrawIDARB]);
}
