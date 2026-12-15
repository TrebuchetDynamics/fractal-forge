#include <flutter/runtime_effect.glsl>
precision highp float;
// Complex Hénon Julia slice: H_{a,c}(z,w)=(z^2+c-a*w, z).
uniform float uTime; uniform vec2 uResolution; uniform vec2 uCenter; uniform float uZoom; uniform float uIterations; uniform float uBailout; uniform float uColorScheme; uniform float uTransparentBg; uniform float uA; uniform vec2 uC;
out vec4 fragColor;
vec3 linearToSRGB(vec3 x){x=clamp(x,0.0,1.0);bvec3 c=lessThan(x,vec3(0.0031308));return mix(1.055*pow(max(x,vec3(0.0031308)),vec3(1.0/2.4))-0.055,x*12.92,vec3(c));}
vec3 pal(float t){return 0.5+0.5*cos(6.28318*(t+vec3(0.0,0.33,0.67)));}
vec2 cmul(vec2 a, vec2 b){return vec2(a.x*b.x-a.y*b.y,a.x*b.y+a.y*b.x);}
vec3 iqPalette(float t, vec3 a, vec3 b, vec3 c, vec3 d) {
  return a + b * cos(6.28318 * (c * t + d));
}

vec3 getPaletteColor(float t, int scheme) {
  t = fract(t);
  if (scheme == 0) return iqPalette(t, vec3(0.5), vec3(0.5), vec3(1.0), vec3(0.00, 0.33, 0.67));
  if (scheme == 1) return iqPalette(t, vec3(0.5), vec3(0.5), vec3(1.0), vec3(0.50, 0.30, 0.00));
  if (scheme == 2) return iqPalette(t, vec3(0.5), vec3(0.5), vec3(1.0, 0.7, 0.4), vec3(0.00, 0.15, 0.20));
  if (scheme == 3) { float g = 0.5 + 0.5 * cos(6.28318 * t); return vec3(g); }

  float s = float(scheme);
  vec3 a = 0.55 + 0.15 * sin(vec3(1.0, 2.0, 3.0) * (0.37 * s + 0.1));
  vec3 b = 0.45 + 0.25 * cos(vec3(1.7, 2.3, 2.9) * (0.29 * s + 0.2));
  vec3 c = 1.0  + 0.80 * sin(vec3(0.8, 1.3, 1.7) * (0.11 * s + 0.3));
  vec3 d = fract(sin(vec3(12.9898, 78.233, 37.719) * (s + 0.5)) * 43758.5453);
  return clamp(iqPalette(t, a, b, c, d), 0.0, 1.0);
}

void main(){vec2 fc=FlutterFragCoord().xy;float sc=min(uResolution.x,uResolution.y);vec2 uv=(fc-.5*uResolution)/max(1.0,sc);vec2 z=uv/max(uZoom,1e-6)+uCenter;vec2 w=vec2(0.0);float b2=max(4.0,uBailout*uBailout);int target=int(clamp(uIterations,1.0,500.0));int it=target;for(int i=0;i<500;i++){if(i>=target)break;vec2 nz=cmul(z,z)+uC-uA*w;w=z;z=nz;if(dot(z,z)+dot(w,w)>b2){it=i;break;}}float t= it>=target?0.65:float(it)/float(target)+0.08*log(1.0+dot(z,z));vec3 color=pal(fract(t+uTime*0.0001));if(it>=target)color*=0.35;if(length(color)<0.02&&uTransparentBg>0.5){fragColor=vec4(0);return;}
  if (uColorScheme > 0.0) {
    float shade = fract(t + uTime * 0.0001);
    color = getPaletteColor(shade, int(uColorScheme)) * (it >= target ? 0.35 : 1.0);
  }
  fragColor = vec4(linearToSRGB(color), 1.0);
}
