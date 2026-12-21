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
  if (y<33.0 && x>215.0 && x<665.0) {
   float dxSky = floor(0.5+7.0*sin(0.37*t)*saturate((33.0-y)*0.1)*saturate((abs(x-445.0)-120.0)*0.02)*saturate((214.0-abs(x-435.0))*0.03));
   c=tex2D(MapTexture,v.uv+float2(dxSky/876.0,0.0));
  }
  if(x>90.0 && x<114.0 && y<27.0) c=tex2D(MapTexture,v.uv+float2(floor(2.4*sin(t*2.5+y*0.31))/876.0,0.0));
  if(x<185.0 && y>50.0 && c.r>0.9 && c.g>0.59 && c.b<0.45)c.g*=0.91+0.09*sin(t*2.8);
  float2 q = floor(p/2.0);
  float lane = floor(q.x/13.0);
  float seed = lane*3.74+sin(lane*34.0);
  float a = frac(seed+t*(0.16+0.036*cos(seed)));
  float dx = fmod(q.x,13.0)-floor(6.0+4.0*sin(seed+a*5.0)+1.8*sin(14.0*a));
  float dy = q.y-floor(75.0*a);
  if (abs(dx)<0.5 && abs(dy)<0.5) c.rgb = float3(0.94,0.98,1.0);

  return c*Color;
  }
 ]]
}
BlendState BlendState { BlendEnable = yes SourceBlend = "src_alpha" DestBlend = "inv_src_alpha" }
Effect Up { VertexShader = "Move" PixelShader = "Paint" }
Effect Down { VertexShader = "Move" PixelShader = "Paint" }
Effect Over { VertexShader = "Move" PixelShader = "Paint" }
Effect Disable { VertexShader = "Move" PixelShader = "Paint" }
