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
  if (y<33.0 && x>35.0 && x<835.0) {
   float dxSky = floor(0.5+7.0*sin(0.37*t)*saturate((33.0-y)*0.1)*saturate((abs(x-445.0)-120.0)*0.02)*saturate((380.0-abs(x-435.0))*0.03));
   c=tex2D(MapTexture,v.uv+float2(dxSky/876.0,0.0));
  }
  float pole=-1.0;
  if(x>45.0 && x<61.0 && y>=30.0 && y<45.0) pole=45.0;
  if(x>88.0 && x<104.0 && y>=31.0 && y<46.0) pole=88.0;
  if(x>135.0 && x<151.0 && y>=36.0 && y<51.0) pole=135.0;
  if(x>181.0 && x<197.0 && y>=40.0 && y<55.0) pole=181.0;
  if(x>716.0 && x<732.0 && y>=43.0 && y<58.0) pole=716.0;
  if(x>757.0 && x<773.0 && y>=41.0 && y<56.0) pole=757.0;
  if(x>800.0 && x<816.0 && y>=36.0 && y<51.0) pole=800.0;
  if(x>839.0 && x<855.0 && y>=33.0 && y<48.0) pole=839.0;
  if(pole>0.0)c=tex2D(MapTexture,v.uv+float2(0.0,floor(0.5+1.8*(x-pole)/16.0*sin(x*0.47-t*7.0))/146.0));
  if(y>109.0 && y<130.0 && (x<213.0 || (x>264.0 && x<637.0) || x>699.0))
   c=tex2D(MapTexture,v.uv+float2(0.0,floor(1.1+1.0*sin(floor(x/9.0)*9.3+floor(t*6.0)))/146.0));
  float2 q = floor(p/2.0);
  float lane = floor(q.x/36.0);
  float seed = lane*3.74+sin(lane*34.0);
  float a = frac(seed+t*(0.16+0.036*cos(seed)));
  float dx = fmod(q.x,36.0)-floor(18.0+13.0*sin(seed+a*5.0)+1.8*sin(14.0*a));
  float dy = q.y-floor(75.0*a);
  if (abs(dx)<0.5 && abs(dy)<0.5) c.rgb = float3(1.0,0.78,0.87);
  if (dx==1.0 && dy==floor(1.5*sin(seed+t*4.0))) c.rgb=float3(1.0,0.88,0.55);
  return c*Color;
  }
 ]]
}
BlendState BlendState { BlendEnable = yes SourceBlend = "src_alpha" DestBlend = "inv_src_alpha" }
Effect Up { VertexShader = "Move" PixelShader = "Paint" }
Effect Down { VertexShader = "Move" PixelShader = "Paint" }
Effect Over { VertexShader = "Move" PixelShader = "Paint" }
Effect Disable { VertexShader = "Move" PixelShader = "Paint" }
