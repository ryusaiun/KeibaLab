Includes = { "buttonstate.fxh" }
PixelShader = { Samplers = { MapTexture = { Index = 0 MagFilter = "Point" MinFilter = "Point" MipFilter = "None" AddressU = "Clamp" AddressV = "Clamp" } } }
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
  // Only the transparent tail silhouette moves. Feet and surrounding scenery stay fixed.
  float2 uv = v.uv;
  float phase = frac(Time/5.1);
  float swish = sin(phase*32.0)*saturate(1.0-abs(phase-0.42)*7.0);
  float tailMask = saturate((0.29-uv.x)*18.0)*saturate((uv.y-0.37)*6.0)*saturate((0.79-uv.y)*10.0);
  uv.x += 0.017*swish*tailMask;
  return tex2D(MapTexture,uv)*Color;
 }
 ]]
}
BlendState BlendState { BlendEnable = yes SourceBlend = "src_alpha" DestBlend = "inv_src_alpha" }
Effect Up { VertexShader = "Move" PixelShader = "Paint" }
Effect Down { VertexShader = "Move" PixelShader = "Paint" }
Effect Over { VertexShader = "Move" PixelShader = "Paint" }
Effect Disable { VertexShader = "Move" PixelShader = "Paint" }
