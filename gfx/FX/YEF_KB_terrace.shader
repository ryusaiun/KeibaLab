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
  float2 delta = float2(0.0,0.0);
  if (y>=48.0 && y<194.0 && x>=12.0 && x<888.0) {
   // Move each cloud within open sky, away from the skyline.
   if (x>=201.0 && x<342.0 && y>=49.0 && y<84.0) delta.x = floor(0.5+9.0*sin(Time*0.26+0.0)*saturate(min(x-201.0,342.0-x)*0.08));
   if (x>=345.0 && x<415.0 && y>=78.0 && y<98.0) delta.x = floor(0.5+9.0*sin(Time*0.26+1.0)*saturate(min(x-345.0,415.0-x)*0.08));
   if (x>=635.0 && x<789.0 && y>=52.0 && y<89.0) delta.x = floor(0.5+9.0*sin(Time*0.26+2.0)*saturate(min(x-635.0,789.0-x)*0.08));
   if (x>=797.0 && x<886.0 && y>=49.0 && y<84.0) delta.x = floor(0.5+4.0*sin(Time*0.26+3.0)*saturate(min(x-797.0,886.0-x)*0.08));
   float pole = -100.0;
   if (x>450.0 && x<472.0 && y>=50.0 && y<67.0) pole = 450.0;
   if (x>43.0 && x<65.0 && y>=98.0 && y<115.0) pole = 43.0;
   if (x>138.0 && x<160.0 && y>=106.0 && y<123.0) pole = 138.0;
   if (x>211.0 && x<233.0 && y>=106.0 && y<123.0) pole = 211.0;
   if (x>294.0 && x<316.0 && y>=106.0 && y<123.0) pole = 294.0;
   if (x>365.0 && x<387.0 && y>=106.0 && y<123.0) pole = 365.0;
   if (x>535.0 && x<557.0 && y>=106.0 && y<123.0) pole = 535.0;
   if (x>614.0 && x<636.0 && y>=106.0 && y<123.0) pole = 614.0;
   if (x>696.0 && x<718.0 && y>=106.0 && y<123.0) pole = 696.0;
   if (x>762.0 && x<784.0 && y>=106.0 && y<123.0) pole = 762.0;
   if (x>856.0 && x<878.0 && y>=98.0 && y<115.0) pole = 856.0;
   if (pole>0.0) delta.y = floor(0.5+1.6*saturate((x-pole)/16.0)*sin((x-pole)*0.42-floor(Time*9.0)*0.8+pole));
   if ((y>=172.0 && y<184.0) || (y>=155.0 && y<167.0 && ((x>=79.0 && x<405.0) || (x>=495.0 && x<834.0)))) {
    delta.y = floor(1.0+0.99*sin(floor(Time*7.0)+floor(x/7.0)*8.1+floor(y/17.0)));
   }
  }
  return tex2D(MapTexture,v.uv+delta/size)*Color;
 }
 ]]
}
BlendState BlendState { BlendEnable = yes SourceBlend = "src_alpha" DestBlend = "inv_src_alpha" }
Effect Up { VertexShader = "Move" PixelShader = "Paint" }
Effect Down { VertexShader = "Move" PixelShader = "Paint" }
Effect Over { VertexShader = "Move" PixelShader = "Paint" }
Effect Disable { VertexShader = "Move" PixelShader = "Paint" }
