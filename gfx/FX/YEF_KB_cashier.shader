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
  if(x>461.0 && x<598.0 && y>72.0 && y<100.0){
   float lift=floor(3.0*saturate(1.0-abs(frac(t/4.0-floor(x/16.0)*0.08)-0.4)*6.0));
   c=tex2D(MapTexture,v.uv+float2(0.0,lift/146.0));
  }
  if(x>751.0 && c.r>0.75 && abs(x+0.48*y-782.0-250.0*frac(t/4.0))<6.0)c.rgb=lerp(c.rgb,float3(1.0,0.97,0.78),0.75);
  return c*Color;
  }
 ]]
}
BlendState BlendState { BlendEnable = yes SourceBlend = "src_alpha" DestBlend = "inv_src_alpha" }
Effect Up { VertexShader = "Move" PixelShader = "Paint" }
Effect Down { VertexShader = "Move" PixelShader = "Paint" }
Effect Over { VertexShader = "Move" PixelShader = "Paint" }
Effect Disable { VertexShader = "Move" PixelShader = "Paint" }
