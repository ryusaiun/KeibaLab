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
  if (y<76.0 && (x<44.0 || (x>253.0 && x<347.0) || (x>399.0 && x<503.0) || (x>549.0 && x<645.0) || (x>697.0 && x<790.0) || x>850.0) && c.g>c.r && c.g>0.38) {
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
  // Warm lamps gently flicker. Auctioneer, paddles and spectators remain aligned.
  if(y<35.0 && c.r>0.80 && c.g>0.60 && c.b<0.62) {
   float glow=0.975+0.025*sin(1.8*t+floor(x/80.0)*2.1);
   c.rgb*=glow;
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
