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
  if (x>=12.0 && x<888.0 && y>=49.0 && y<195.0) {
   float t = floor(Time*10.0)*0.1;
   // Steam rises faster near the locomotive. Keep the chimney rims fixed.
   if ((x>100.0 && x<277.0 && y<117.0) || (x>406.0 && x<610.0 && y<80.0)) {
    float train = 1.0-step(280.0,x);
    float lift = saturate((lerp(78.0,115.0,train)-y)*0.09);
    float wave = sin(x*0.092+y*0.04+t*(2.0*train-1.0)*2.8);
    float2 shift = floor(float2(2.0*wave,2.7*wave)*lift*saturate((y-49.0)*0.3)+0.5);
    float4 plume = tex2D(MapTexture,v.uv+shift/size);
    if (c.b>0.42 || plume.b>0.42) c = plume;
   }
   if (x>688.0 && y>=184.0 && y<195.0) {
    float phase = x*0.18+floor(y/3.0)*4.0+t*2.3;
    if (sin(phase)>0.7 && cos(phase*0.47+t)>0.12)
     c.rgb = lerp(c.rgb,float3(1.0,0.87,0.39),0.72);
   }
   if (x>=823.0 && x<876.0 && y>=176.0 && y<195.0) {
    float strip = floor(y/3.0);
    if (abs(x-849.0-6.0*sin(t*2.5+strip*2.1))<6.0+4.0*sin(strip+t*3.3))
     c.rgb = float3(1.0,0.91,0.51);
   }
   // Locomotive headlight and ship signal.
   if (abs(y-135.0)<3.0 && (abs(x-274.0)<3.0 || abs(x-762.0)<3.0))
    c.rgb = lerp(float3(1.0,0.33,0.09),float3(1.0,0.98,0.66),step(0.0,sin(t*3.0+x)));
   if(c.r>0.83 && c.g>0.5 && c.b<0.61 && y<157.0)c.rgb=lerp(float3(0.83,0.91,1.0),float3(0.44,0.54,0.75),saturate((151.0-y)/100.0));
   c.rgb=lerp(c.rgb,float3(0.63,0.77,0.95),0.16);
   float lane=floor(x/31.0);
   float flake=frac(t*0.16+lane*0.37+sin(lane*2.5));
   if(abs(fmod(x,31.0)-15.0-9.0*sin(flake*7.0+lane))<1.5 && abs(49.0+148.0*flake-y)<1.5)c.rgb=float3(0.94,0.97,1.0);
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
