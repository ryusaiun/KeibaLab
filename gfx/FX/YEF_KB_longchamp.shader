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
  float4 ink = tex2D(MapTexture,v.uv);
  // Light catches the gold leaf of the arch on the printed programme.
  if (x>=95.0 && x<273.0 && y>=53.0 && y<193.0) {
   float band = floor(frac(Time*0.125)*1440.0)-140.0;
   float light = saturate(1.0-abs(x+floor(y*0.36)-band)/16.0);
   float gold = saturate((ink.r-ink.b-0.3)*3.0)*saturate((ink.g-0.53)*5.0);
   ink.rgb = saturate(ink.rgb+float3(0.07,0.16,0.28)*light*gold);
  }
  return ink*Color;
 }
 ]]
}
BlendState BlendState { BlendEnable = yes SourceBlend = "src_alpha" DestBlend = "inv_src_alpha" }
Effect Up { VertexShader = "Move" PixelShader = "Paint" }
Effect Down { VertexShader = "Move" PixelShader = "Paint" }
Effect Over { VertexShader = "Move" PixelShader = "Paint" }
Effect Disable { VertexShader = "Move" PixelShader = "Paint" }
