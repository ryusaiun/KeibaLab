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
  float birdX=frac(t/18.0)*1270.0-94.0;
  float bird=floor((birdX-x+16.0)/32.0);
  float bx=floor((x-birdX+32.0*bird)/2.0);
  float by=floor((y-16.0-6.0*bird-3.0*sin(t*2.0+bird))/2.0);
  if(bird>=0.0 && bird<3.0 && abs(bx)<=3.0 && by==floor(abs(bx)*0.6)*sign(sin(t*10.0+bird)))c.rgb=float3(0.05,0.11,0.22);
  if(y>117.0 && c.g>c.r+0.1 && sin(x*0.042+floor(y/4.0)-t*2.4)>0.91)c.rgb+=float3(0.08,0.06,0.0);

  return c*Color;
  }
 ]]
}
BlendState BlendState { BlendEnable = yes SourceBlend = "src_alpha" DestBlend = "inv_src_alpha" }
Effect Up { VertexShader = "Move" PixelShader = "Paint" }
Effect Down { VertexShader = "Move" PixelShader = "Paint" }
Effect Over { VertexShader = "Move" PixelShader = "Paint" }
Effect Disable { VertexShader = "Move" PixelShader = "Paint" }
