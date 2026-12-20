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
  float t = saturate(Offset.x*121.0/120.0);
  float portion = saturate(t / 0.962);
  float x = 286.0 + 284.0*portion + (-42.0)*4.0*portion*(1.0-portion);
  x += 240.0*max(0.0,t-0.962);
  o.vPosition = mul(WorldViewProjectionMatrix,float4(v.vPosition.xyz,1.0));
  o.vPosition += mul(WorldViewProjectionMatrix,float4(x,0.0,0.0,0.0));
  o.uv = v.vTexCoord + Offset;
  return o;
 }
 ]]
}
PixelShader = {
 MainCode Paint
 [[
 float4 main(VS_OUTPUT v) : PDX_COLOR { return tex2D(MapTexture,v.uv)*Color; }
 ]]
}
BlendState BlendState { BlendEnable = yes SourceBlend = "src_alpha" DestBlend = "inv_src_alpha" }
Effect Up { VertexShader = "Move" PixelShader = "Paint" }
Effect Down { VertexShader = "Move" PixelShader = "Paint" }
Effect Over { VertexShader = "Move" PixelShader = "Paint" }
Effect Disable { VertexShader = "Move" PixelShader = "Paint" }
