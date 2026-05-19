# Intra-Class Mixup for Out-of-Distribution Detection

A computer vision project studying **same-class pixel mixup** and **same-class manifold mixup** for CIFAR-10 classification and out-of-distribution (OOD) detection.

The project trains a CIFAR-style ResNet-18 on CIFAR-10 and evaluates whether confidence scores can separate in-distribution images from OOD inputs such as Gaussian noise, uniform noise, SVHN, and CIFAR-100.

## Repository contents

```text
.
├── notebooks/
│   └── compute_vision_2_80_epochs.ipynb
├── docs/
│   ├── project_report.pdf
│   └── project_presentation.pdf
├── results/
│   └── README.md
├── scripts/
│   ├── push_to_github.ps1
│   └── create_release_notes.md
├── requirements.txt
├── .gitignore
└── README.md
```

## Project summary

### Research question

Can intra-class mixup improve OOD-aware confidence while preserving clean CIFAR-10 classification accuracy?

### Training variants

The notebook evaluates the following model families:

- ERM baseline
- Pixel IntraMix
- All-layer Manifold IntraMix
- Input + Layer 1 Manifold IntraMix
- Layer 1 Manifold IntraMix
- Layer 2 Manifold IntraMix
- Layer 3 Manifold IntraMix
- Layer 1 + Layer 2 Manifold IntraMix
- Layer 2 + Layer 3 Manifold IntraMix

### OOD scoring methods

- Maximum softmax probability (MSP)
- Energy score
- Cosine-angle confidence
- MSP + Cosine fixed fusion
- Energy + Cosine fixed fusion

### Main results from the 80-epoch run

| Finding | Result |
|---|---:|
| Best clean CIFAR-10 accuracy | ERM baseline, 93.48% |
| Best clean manifold model | Input + Layer 1 Manifold IntraMix, 93.47% |
| Best aggregate OOD AUROC | Pixel IntraMix + MSP/Cosine, 0.9336 |
| Best manifold aggregate OOD AUROC | Layer 2 Manifold IntraMix + Energy/Cosine, 0.9308 |
| Best mean FPR@95 | Layer 3 Manifold IntraMix + Energy/Cosine, 0.3416 |

The main takeaway is that there is no single universal winner. Early manifold mixing is strongest for preserving clean accuracy, while mid/late manifold mixing is stronger for OOD rejection. Pixel IntraMix remains the aggregate AUROC baseline in this run.

## Reproducing the experiment

The notebook was designed for Kaggle with GPU acceleration.

Recommended Kaggle setup:

- Accelerator: 2×T4 GPU
- Mode: `paperlike`
- Epochs: 80
- Global batch size: 1024
- Evaluation batch size: 4096

Open:

```text
notebooks/compute_vision_2_80_epochs.ipynb
```

Then run all cells.

The notebook writes experiment artifacts to a run directory similar to:

```text
/kaggle/working/compute_vision_2_runs/compute_vision_2_paperlike_80ep_2t4_<timestamp>/
```

At the end, it creates a downloadable zip file containing tables, plots, checkpoints, logs, and configuration files.

## Large artifact policy

Do **not** commit the generated experiment zip file directly to GitHub if it is large.

For this project, the generated artifact mentioned in the local folder is approximately 919 MB:

```text
compute_vision_2_paperlike_80ep_2t4_20260518_104008.zip
```

Recommended workflow:

1. Keep the notebook, report, presentation, README, and lightweight source files in Git.
2. Upload the large generated zip as a **GitHub Release asset**.
3. Link the release from this README after uploading.

Suggested release title:

```text
80-Epoch Paperlike Run Artifacts
```

Suggested tag:

```text
v1.0-results
```

## Installation

For a local Python environment:

```bash
pip install -r requirements.txt
```

Kaggle normally already includes most of these packages.

## Citation

If this repository is used in coursework or later research, cite the project report in `docs/project_report.pdf`.

## Author

Masoud Jafarlou  
Computer Vision Project Report  
Istanbul Technical University  
May 2026
