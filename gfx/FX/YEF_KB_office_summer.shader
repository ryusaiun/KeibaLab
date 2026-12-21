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
  float2 p = floor(v.uv*float2(876.0,146.0));
  float x = p.x;
  float y = p.y;
  float t = floor(Time*10.0)*0.1;
  float4 c = tex2D(MapTexture,v.uv);
  if (x>263.0 && x<605.0 && y<100.0 && c.g>c.r && c.g>0.38) {
   c.g*=1.06;

  }
  if(x>801.0 && x<841.0 && y>89.0 && y<125.0 && c.r>0.7) c.rgb*=float3(0.26,0.23,0.35);
  if(x>530.0 && x<556.0 && y>74.0 && y<90.0 && c.g>0.6)c.g*=0.95+0.05*sin(t*1.7);
  if(x>=798.0 && x<853.0 && y>60.0 && y<119.0) {
   float2 d=floor((p-float2(825.0,87.0))/2.0);
   float radius=length(d);
   float a=t*2.0;
   float2 rotor=float2(d.x*cos(a)+d.y*sin(a),d.y*cos(a)-d.x*sin(a));
   if(radius<13.0)c.rgb=float3(0.13,0.2,0.25);
   if(radius<11.0 && min(abs(rotor.x),abs(rotor.y))<2.1)c.rgb=float3(0.58,0.82,0.73);
   if((radius>=11.5 && radius<13.0)||radius<2.2)c.rgb=float3(0.9,0.73,0.42);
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
