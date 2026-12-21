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
   // Slide the top abacus beads up their own wires in sequence.
   if (x>=88.0 && x<244.0 && y>=97.0 && y<124.0) {
    float rod = floor((x-85.0)/32.0);
    float beat = frac(t/6.0-rod*0.093);
    float lift = 3.0*floor(0.5+3.0*saturate(min(beat,0.29-beat)*12.0));
    if (lift>0.0 && abs(x-(101.0+rod*32.0))<14.0) {
     if (y+lift<124.0) c=tex2D(MapTexture,v.uv+float2(0.0,lift)/size);
     else c=tex2D(MapTexture,float2(v.uv.x,98.5/size.y));
    }
   }
   if (x>=707.0 && x<843.0 && y>79.0 && y<217.0 && c.r>0.73 && c.g>0.51) {
    float shine = abs(floor((x+0.36*y)/3.0)*3.0-730.0-650.0*frac(t/4.8));
    if (shine<10.0) c.rgb=lerp(c.rgb,float3(1.0,0.99,0.83),0.84);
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
