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
  float2 size = float2(900.0,700.0);
  float2 p = floor(v.uv*size);
  float x = p.x;
  float y = p.y;
  float2 delta = float2(0.0,0.0);
  if (y>=48.0 && y<194.0 && x>=12.0 && x<888.0) {
   // Move each cloud within open sky, away from the skyline.
   if (x>=20.0 && x<111.0 && y>=57.0 && y<82.0) delta.x = floor(0.5+9.0*sin(Time*0.26+0.0)*saturate(min(x-20.0,111.0-x)*0.08));
   if (x>=116.0 && x<268.0 && y>=55.0 && y<84.0) delta.x = floor(0.5+9.0*sin(Time*0.26+1.0)*saturate(min(x-116.0,268.0-x)*0.08));
   if (x>=270.0 && x<382.0 && y>=60.0 && y<88.0) delta.x = floor(0.5+9.0*sin(Time*0.26+2.0)*saturate(min(x-270.0,382.0-x)*0.08));
   if (x>=516.0 && x<637.0 && y>=56.0 && y<84.0) delta.x = floor(0.5+9.0*sin(Time*0.26+3.0)*saturate(min(x-516.0,637.0-x)*0.08));
   if (x>=645.0 && x<751.0 && y>=55.0 && y<82.0) delta.x = floor(0.5+9.0*sin(Time*0.26+4.0)*saturate(min(x-645.0,751.0-x)*0.08));
   if (x>=794.0 && x<887.0 && y>=56.0 && y<83.0) delta.x = floor(0.5+4.0*sin(Time*0.26+5.0)*saturate(min(x-794.0,887.0-x)*0.08));
   float pole = -100.0;
   if (x>450.0 && x<472.0 && y>=50.0 && y<67.0) pole = 450.0;
   if (x>134.0 && x<156.0 && y>=87.0 && y<104.0) pole = 134.0;
   if (x>250.0 && x<272.0 && y>=103.0 && y<120.0) pole = 250.0;
   if (x>346.0 && x<368.0 && y>=103.0 && y<120.0) pole = 346.0;
   if (x>548.0 && x<570.0 && y>=103.0 && y<120.0) pole = 548.0;
   if (x>642.0 && x<664.0 && y>=103.0 && y<120.0) pole = 642.0;
   if (x>725.0 && x<747.0 && y>=87.0 && y<104.0) pole = 725.0;
   if (pole>0.0) delta.y = floor(0.5+1.6*saturate((x-pole)/16.0)*sin((x-pole)*0.42-floor(Time*9.0)*0.8+pole));
   if ((y>=172.0 && y<184.0) || (y>=155.0 && y<167.0 && ((x>=169.0 && x<378.0) || (x>=523.0 && x<687.0) || (x>=763.0 && x<864.0)))) {
    delta.y = floor(1.0+0.99*sin(floor(Time*7.0)+floor(x/7.0)*8.1+floor(y/17.0)));
   }
  }
  float4 c=tex2D(MapTexture,v.uv+delta/size);
  if(x>=12.0 && x<888.0 && y>=49.0 && y<191.0) {
   float t=floor(Time*9.0)/9.0;
   float2 local=floor((p-float2(frac(t/44.0)*1240.0-130.0,66.0+3.0*sin(t*0.4)))/2.0);
   if(abs(local.x)<15.0 && abs(local.y)<4.0 && local.x*local.x+local.y*local.y*17.0<217.0)
    c.rgb=local.y<0.0?float3(1.0,0.93,0.76):float3(0.63,0.44,0.47);
   if((abs(local.x)<4.0 && local.y==4.0)||(local.x<-11.0 && local.x>-16.0 && abs(local.y)<5.0))c.rgb=float3(0.29,0.19,0.30);
   float seed=floor(x/82.0);
   float fall=frac(t*0.15+seed*1.57);
   if(abs(fmod(x,82.0)-40.0-24.0*sin(seed+fall*7.0))<2.5 && abs(y-50.0-139.0*fall)<2.0)c.rgb=float3(1.0,0.64,0.16);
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
