using System;
using System.Threading;
using UnityEngine;
using Random = System.Random;

public sealed class DissolveAnimator : MonoBehaviour
{
    private static readonly int AmountId = Shader.PropertyToID("_Amount");
    private static readonly int NoiseScaleId = Shader.PropertyToID("_NoiseScale");

    [SerializeField] private float duration = 3f;

    private Material material;

    private void Awake()
    {
        material = GetComponent<Renderer>().material;
    }

    private void Update()
    {
        material.SetFloat(AmountId, Mathf.PingPong(Time.time / duration, 1f));
        if (material.GetFloat(AmountId) <= 0.01f || material.GetFloat(AmountId) >= 0.99f)
        {
            Random random = new Random();
            material.SetFloat(NoiseScaleId, 4f*(float)random.NextDouble()+4f);
        }
    }

    private void OnDestroy()
    {
        Destroy(material);
    }
}