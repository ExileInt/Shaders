Shader "Learn/Dissolve"
{
    Properties
    {
        _BaseColor ("Base Color", Color) = (0.2, 0.5, 0.9, 1)
        [HDR] _EdgeColor ("Edge Color", Color) = (4, 1.2, 0.2, 1)
        _Amount ("Amount", Range(0, 1)) = 0.4
        _EdgeWidth ("Edge Width", Range(0.01, 0.3)) = 0.08
        _NoiseScale ("Noise Scale", Float) = 8
    	_HeightMin ("Height Min", Float) = -0.5
    	_HeightMax ("Height Max", Float) = 0.5
    	_NoiseStrength ("Noise Strength", Range(0, 1)) = 0.1
        _Direction ("Direction", Vector) = (0, 1, 0, 0)
    }

    SubShader
    {
        Tags { "RenderPipeline"="UniversalPipeline" "RenderType"="TransparentCutout" "Queue"="AlphaTest" }
        Cull Off

        HLSLINCLUDE
        #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

        CBUFFER_START(UnityPerMaterial)
            float4 _BaseColor;
            float4 _EdgeColor;
            float _Amount;
            float _EdgeWidth;
            float _NoiseScale;
	        float _HeightMin;
			float _HeightMax;
			float _NoiseStrength;
            float4 _Direction;
        CBUFFER_END
        float CellHash(float3 p)
        {
            p = frac(p * 0.1031);
            p += dot(p, p.yzx + 33.33);
            return frac((p.x + p.y) * p.z);
        }

        float ValueNoise(float3 p)
        {
            float3 i = floor(p);
            float3 f = frac(p);
            f = f * f * (3.0 - 2.0 * f);

            float x00 = lerp(CellHash(i), CellHash(i + float3(1, 0, 0)), f.x);
            float x10 = lerp(CellHash(i + float3(0, 1, 0)), CellHash(i + float3(1, 1, 0)), f.x);
            float x01 = lerp(CellHash(i + float3(0, 0, 1)), CellHash(i + float3(1, 0, 1)), f.x);
            float x11 = lerp(CellHash(i + float3(0, 1, 1)), CellHash(i + float3(1, 1, 1)), f.x);
            return lerp(lerp(x00, x10, f.y), lerp(x01, x11, f.y), f.z);
        }
        float GetDissolve(float3 positionOS)
        {
            float position = dot(positionOS, normalize(_Direction.xyz));
            float height = (position - _HeightMin) / (_HeightMax - _HeightMin);
            float noise = ValueNoise(positionOS * _NoiseScale);
            float pattern = lerp(height, noise, _NoiseStrength);
            return pattern - lerp(-_EdgeWidth, 1.0, _Amount);
        }
        ENDHLSL

        Pass
        {
            Name "Forward"
            Tags { "LightMode"="UniversalForward" }

            HLSLPROGRAM
            #pragma vertex Vert
            #pragma fragment Frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Lighting.hlsl"

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
            };

            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 positionOS : TEXCOORD0;
                float3 normalWS : TEXCOORD1;
            };

            Varyings Vert(Attributes input)
            {
                Varyings output;
                output.positionCS = TransformObjectToHClip(input.positionOS.xyz);
                output.positionOS = input.positionOS.xyz;
                output.normalWS = TransformObjectToWorldNormal(input.normalOS);
                return output;
            }

            float4 Frag(Varyings input, bool isFrontFace : SV_IsFrontFace) : SV_Target
            {
                float dissolve = GetDissolve(input.positionOS);
                clip(dissolve);
                float3 normalWS = normalize(input.normalWS) * (isFrontFace ? 1.0 : -1.0);
                Light mainLight = GetMainLight();
                float diffuse = saturate(dot(normalWS, mainLight.direction));
                float3 color = _BaseColor.rgb * (mainLight.color * diffuse + SampleSH(normalWS));

                float edge = 1.0 - smoothstep(0.0, _EdgeWidth, dissolve);
                color = lerp(color, _EdgeColor.rgb, edge);
                return float4(color, 1.0);
            }
            ENDHLSL
        }
        Pass
        {
            Name "ShadowCaster"
            Tags { "LightMode"="ShadowCaster" }
            ColorMask 0

            HLSLPROGRAM
            #pragma vertex ShadowVert
            #pragma fragment ShadowFrag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Shadows.hlsl"

            float3 _LightDirection;

            struct Attributes
            {
                float4 positionOS : POSITION;
                float3 normalOS : NORMAL;
            };

            struct Varyings
            {
                float4 positionCS : SV_POSITION;
                float3 positionOS : TEXCOORD0;
            };

            Varyings ShadowVert(Attributes input)
            {
                float3 positionWS = TransformObjectToWorld(input.positionOS.xyz);
                float3 normalWS = TransformObjectToWorldNormal(input.normalOS);

                Varyings output;
                output.positionCS = TransformWorldToHClip(ApplyShadowBias(positionWS, normalWS, _LightDirection));
                output.positionCS = ApplyShadowClamping(output.positionCS);
                output.positionOS = input.positionOS.xyz;
                return output;
            }

            float4 ShadowFrag(Varyings input) : SV_Target
            {
                clip(GetDissolve(input.positionOS));
                return 0;
            }
            ENDHLSL
        }
    }
}