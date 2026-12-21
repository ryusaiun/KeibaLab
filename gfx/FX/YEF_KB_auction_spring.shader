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
  if (y<73.0 && (x<43.0 || (x>252.0 && x<347.0) || (x>583.0 && x<720.0) || x>828.0) && c.g>c.r && c.g>0.38) {
   if(c.g>c.b)c.rgb=lerp(c.rgb,float3(1.0,0.69,0.82),0.58);
     float2 q = floor(p/2.0);
  float lane = floor(q.x/36.0);
  float seed = lane*3.74+sin(lane*34.0);
  float a = frac(seed+t*(0.16+0.036*cos(seed)));
  float dx = fmod(q.x,36.0)-floor(18.0+13.0*sin(seed+a*5.0)+1.8*sin(14.0*a));
  float dy = q.y-floor(75.0*a);
  if (abs(dx)<0.5 && abs(dy)<0.5) c.rgb = float3(1.0,0.78,0.87);
  if (dx==1.0 && dy==floor(1.5*sin(seed+t*4.0))) c.rgb=float3(1.0,0.88,0.55);
  }
  if (x>214.0 && x<249.0 && y>52.0 && y<112.0) {
   float lift=floor(4.0+4.0*sin(t*2.1));
   c=tex2D(MapTexture,v.uv+float2(0.0,lift/146.0));
  }
  if(x>144.0 && x<181.0 && y<43.0){
   float hit=saturate(1.0-abs(frac(t/4.0)-0.7)*13.0);
   float2 off=float2(x-145.0,y-34.0);
   float2 src=float2(145.0,34.0)+float2(off.x*cos(hit)-off.y*(-sin(hit)),off.y*cos(hit)-off.x*sin(hit));
   if(x<174.0 && y<32.0 && (c.r<0.54 || c.g>0.56))c.rgb=float3(0.75,0.42,0.19);
   if(src.x>145.0 && src.x<177.0 && src.y>0.0 && src.y<34.0)c=tex2D(MapTexture,(floor(src)+0.5)/float2(876.0,146.0));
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
