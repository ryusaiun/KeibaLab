Includes = { "buttonstate.fxh" }
PixelShader = { Samplers = { MapTexture = { Index = 0 MagFilter = "linear" MinFilter = "linear" MipFilter = "None" AddressU = "Clamp" AddressV = "Clamp" } } }
VertexStruct VS_OUTPUT {
 float4 vPosition : PDX_POSITION;
 float2 uv : TEXCOORD0;
};
VertexShader = {
 MainCode Move
 [[
 VS_OUTPUT main(const VS_INPUT v) {
  VS_OUTPUT o;
  o.vPosition = mul(WorldViewProjectionMatrix,float4(v.vPosition.xyz,1.0));
  o.uv = v.vTexCoord;
  return o;
 }
 ]]
}
PixelShader = {
 MainCode Paint
 [[
 float4 main(VS_OUTPUT v) : PDX_COLOR {
  float2 size = float2(900.0,560.0);
  float2 p = floor(v.uv*size);
  float x = p.x;
  float y = p.y;
  float4 c = tex2D(MapTexture,v.uv);
  if (x>=12.0 && x<888.0 && y>=49.0 && y<226.0) {
   float t = floor(Time*10.0)*0.1;
   // Stagger the four embroidered stars.
   if ((abs(x-186.0)<12.0 && abs(y-178.0)<12.0) ||
       (abs(x-355.0)<12.0 && abs(y-85.0)<14.0) ||
       (abs(x-570.0)<12.0 && abs(y-156.0)<12.0) ||
       (abs(x-717.0)<12.0 && abs(y-193.0)<12.0)) {
    float pulse = sin(t*2.45+floor(x/60.0)*4.1);
    c.rgb=lerp(float3(0.012,0.020,0.157),c.rgb,0.63+0.37*pulse);
   }
   if (x>220.0 && x<680.0 && c.r>0.68 && c.g>0.28) {
    float d = abs(floor((x+y*0.45)/3.0)*3.0-lerp(210.0,1780.0,frac(t/6.8)));
    if (d<22.0) c.rgb=lerp(c.rgb,float3(1.0,0.98,0.79),d<7.0?0.88:0.34);
   }
  }
  return c*Color;
 }
 ]]
}
BlendState BlendState { BlendEnable = yes SourceBlend = "src_alpha" DestBlend = "inv_src_alpha" }
Effect Up { VertexShader = "Move" PixelShader = "Paint" }
Effect Down { VertexShader = "Move" PixelShader = "Paint" }
Effect Over { VertexShader = "Move" PixelShader = "Paint" }
Effect Disable { VertexShader = "Move" PixelShader = "Paint" }
