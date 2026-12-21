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
   // The cloud band ends above the ridge and the stable roof.
   if (x>=208.0 && x<448.0 && y>=52.0 && y<85.0) {
    float drift = floor(12.0*sin(0.31*t)+0.5);
    c = tex2D(MapTexture,v.uv-float2(drift,0.0)/size);
   }
   // Extend the empty pasture under both animated sprites.
   if ((x>=336.0 && x<552.0 && y>=117.0 && y<192.0) ||
       (x>=354.0 && x<552.0 && y>=96.0 && y<117.0) ||
       (x>=414.0 && x<552.0 && y>=83.0 && y<96.0)) {
    float sx = 552.0+floor((551.0-x)*0.39);
    if (y<117.0) {
     sx=floor(lerp(max(481.0,x),481.0+(x-414.0)*71.0/138.0,saturate((y-83.0)/16.0)));
     if (x<414.0) sx=330.0+floor((x-354.0)*0.39);
    }
    if (y>=149.0) sx=552.0+abs(72.0-abs(479.0-x));
    c=tex2D(MapTexture,float2((sx+0.5)/900.0,v.uv.y));
   }
   // Three passing swallows, alternating wing positions.
   float flight = frac(t/17.0)*1290.0;
   if (y<84.0 && x>155.0 && x<707.0 && flight<650.0) {
    float bird = floor((flight-x+222.0)/24.0);
    float bx = floor((x-flight-210.0+24.0*bird)/2.0);
    float by = floor((y-62.0-7.0*bird-3.0*sin(t*2.0+bird))/2.0);
    float wing = step(0.0,sin(t*10.0+bird*1.6));
    if (bird>=0.0 && bird<3.0 && abs(bx)<=3.0 && by==floor(abs(bx)*0.6)*(1.0-2.0*wing))
     c.rgb=float3(0.08,0.14,0.27);
   }
   // Small flocks of petals, with independently timed gusts.
   if (x<346.0 || (x>640.0 && x<808.0)) {
    float farTree = step(640.0,x);
    float lane = floor((x-farTree*640.0)/86.0);
    float seed = lane*2.71+farTree*4.2;
    float a = frac(t*(0.18+0.023*sin(seed))+seed);
    float b = frac(a+0.49);
    float2 origin = float2(640.0*farTree+86.0*lane,lerp(60.0+17.0*lane,136.0,farTree));
    float fall = 130.0-origin.y+60.0;
    float2 petal = floor((p-origin)/3.0);
    float2 da = petal-floor(float2(5.0+17.0*a+3.0*sin(a*12.0+seed),a*fall/3.0));
    float2 db = petal-floor(float2(8.0+15.0*b+3.0*cos(b*14.0+seed),b*fall/3.0));
    if (abs(da.x-0.5)<1.0 && abs(da.y)<0.5 && a>0.04 && a<0.96) c.rgb=float3(1.0,0.77,0.86);
    if (abs(db.y-0.5)<1.0 && abs(db.x)<0.5 && b>0.04 && b<0.96) c.rgb=float3(1.0,0.91,0.95);
   }
   // A breeze travels through patches of foreground grass.
   if (y>174.0 && y<194.0 && x>242.0 && c.g>c.r+0.12 && c.b<0.36) {
    float glint = sin(x*0.037-t*2.4+floor(y/3.0)*0.52);
    if (glint>0.86) c.rgb+=float3(0.11,0.055,0.0);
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
