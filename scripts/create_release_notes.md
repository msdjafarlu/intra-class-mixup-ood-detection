# Release notes: 80-Epoch Paperlike Run Artifacts

Suggested tag: `v1.0-results`

## Contents

This release contains the full generated artifact zip from the 80-epoch paperlike Kaggle run.

Expected asset:

```text
compute_vision_2_paperlike_80ep_2t4_20260518_104008.zip
```

## Experiment configuration

- Backbone: CIFAR-style ResNet-18
- Dataset: CIFAR-10 in-distribution
- OOD datasets: Gaussian noise, uniform noise, SVHN, CIFAR-100
- Epochs: 80
- Training variants: ERM, Pixel IntraMix, Manifold IntraMix ablations
- Scores: MSP, Energy, Cosine, MSP+Cosine, Energy+Cosine
- Main metrics: Clean accuracy, AUROC, AUPR-In, FPR@95TPR

## Headline results

- Best clean accuracy: ERM baseline, 93.48%
- Best clean manifold model: Input + Layer 1 Manifold IntraMix, 93.47%
- Best aggregate OOD AUROC: Pixel IntraMix + MSP/Cosine, 0.9336
- Best manifold aggregate OOD AUROC: Layer 2 Manifold IntraMix + Energy/Cosine, 0.9308
- Best mean FPR@95: Layer 3 Manifold IntraMix + Energy/Cosine, 0.3416
