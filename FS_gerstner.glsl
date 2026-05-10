#version 300 es
precision highp float;

in vec2 v_uv;
out vec4 FragColor;

uniform float aspect;
uniform float time;

const float PI			= 3.14159265359;
const float AMPLITUDE	= 0.5;
const float STEEPNESS	= 5.0;
const float GRAVITY		= 9.81;


vec3 wave(vec2 p, vec2 dir, float waveLen)
{
	float amplitude	= AMPLITUDE;
	float steepness	= STEEPNESS;
	float waveNum	= 2.0 * PI / waveLen;
	float angFreq	= sqrt(GRAVITY * waveNum);
	float waveAngle = dot(normalize(dir), p) * waveNum - angFreq * time;
	
	return vec3(	p.x + steepness * 	amplitude * dir.x 	* cos(waveAngle)
				,						amplitude			* sin(waveAngle)
				,	p.y + steepness * 	amplitude * dir.y 	* cos(waveAngle));
}

void main()
{
	vec2 uv 	= v_uv;
	uv.x		= uv.x * aspect;
	vec2 p		= uv * 10.0;
	vec3 g		= vec3(0.0);

	g += wave(p, vec2( 0.00, 1.00),  20.0 * 0.5);
	g += wave(p, vec2( 0.20,-0.06),  15.0 * 0.5);
	g += wave(p, vec2(-0.80, 0.12),  25.0 * 0.5);
	g += wave(p, vec2( 0.10,-0.90),  10.0 * 0.5);
	g += wave(p, vec2(-0.70, 0.80),   8.0 * 0.5);

	FragColor	= vec4(uv, 0.0, 1.0);
	FragColor	= vec4(g, 1.0);
}
