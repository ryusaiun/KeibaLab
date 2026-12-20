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
  if (x >= 12.0 && x < 888.0 && y >= 48.0 && y < 117.0) {
   float dx = abs(x-450.0);
   float tick = floor(Time*8.0);
   float sx = floor(x*0.5)*2.0;
   float sy = floor(y*0.5)*2.0;
   float3 rgb = float3(0.025,0.40,0.96);
   // Two drifting banks, quantised to the same pixel grid as the hills.
   float a = frac((sx-2.0*floor(Time*3.0))/292.0)*292.0-72.0;
   float b = frac((sx-2.0*floor(Time*2.0)+63.0)/208.0)*208.0-42.0;
   float h = max(0.0,1.0-abs(a)/48.0);
   float top = 74.0-h*(20.0+5.0*cos(a*0.26));
   if (h>0.0 && sy>=top && sy<=74.0) rgb = sy>70.0 ? float3(0.72,0.89,1.0) : float3(1.0,1.0,0.97);
   if (abs(b)<24.0 && sy>=82.0-(24.0-abs(b))*0.44 && sy<=82.0) rgb = float3(0.87,0.95,1.0);
   float ridge = 96.0+7.0*sin(sx*0.029)+4.0*cos(sx*0.066)+1.5*sin(sx*0.18);
   if (sy>=ridge) rgb = float3(0.05,0.35,0.39);
   float hill = 102.0+9.0*cos(sx*0.036)+3.0*sin(sx*0.083);
   if (sy>=hill) rgb = sy<hill+3.0 ? float3(0.07,0.46,0.26) : float3(0.0,0.24,0.18);
   if (sy>=hill+4.0 && sin(sx*0.93+sy*0.73)>0.86) rgb = float3(0.04,0.36,0.18);
   if (y<83.0 || dx>min(35.0,(y-82.0)*1.18+4.0)) c.rgb = rgb;
   float fx = frac((x-28.0)/38.0)*38.0;
   float fy = y-104.0;
   if (dx<38.0) { fx=x-449.0; fy=y-67.0; }
   if (fx>=0.0 && fx<1.0 && fy>=0.0 && fy<16.0) c.rgb=float3(1.0,0.85,0.52);
   float wave = floor(1.5*sin(fx*0.45-tick*0.8+x*0.012));
   if (fx>=1.0 && fx<15.0 && abs(fy-4.0-wave)<4.2-fx*0.22) c.rgb=float3(0.91,0.10,0.12);
  }
  // Stagger cheers by seating section, keeping railings and clock still.
  if (x>=12.0 && x<888.0 && abs(x-450.0)>37.0 && ((y>=143.0 && y<156.0)||(y>=169.0 && y<182.0))) {
   float seat = floor(x/8.0);
   float lift = floor(1.25+1.24*sin(floor(Time*6.0)+seat*7.7+floor(y/32.0)));
   if (c.r<0.95 || c.g<0.75) c = tex2D(MapTexture,v.uv+float2(0.0,lift/560.0));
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
