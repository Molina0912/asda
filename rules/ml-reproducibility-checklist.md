# ml-reproducibility-checklist

// 📦 depends on: [[zero-errors]], [[mcp-documentation]], [[decision-log]]
// 📤 exports to: [[rules-readme]]

## philosophy

**every ML/AI experiment must be 100% reproducible from scratch.**

## REFORMS checklist

### reproducibility

```
□ fixed seed in all random components
□ data versioning (DVC or similar)
□ code versioning (git tag + commit hash in metadata)
□ environment versioning (requirements.txt + Dockerfile)
□ metrics logged with context (dataset, hyperparameters)
□ artifacts saved with checksum for verification
```

### randomness control

```python
# ✅ EVERY source of randomness must have fixed seed
import numpy as np
import random
import torch

SEED = 42

def set_seed(seed=SEED):
    random.seed(seed)
    np.random.seed(seed)
    torch.manual_seed(seed)
    torch.cuda.manual_seed_all(seed)
    torch.backends.cudnn.deterministic = True
    torch.backends.cudnn.benchmark = False

set_seed()
```

### data versioning

```yaml
# dvc.yaml
datasets:
  training_data:
    path: data/train.csv
    hash: sha256:abc123...
    version: v2.1
  validation_data:
    path: data/val.csv
    hash: sha256:def456...
    version: v2.1
```

### experiment tracking

```python
# ✅ register EVERYTHING with MLflow or similar
import mlflow

mlflow.start_run(run_name="experiment_001"):
    mlflow.log_param("model_type", "xgboost")
    mlflow.log_param("learning_rate", 0.01)
    mlflow.log_param("n_estimators", 100)
    mlflow.log_param("seed", SEED)
    mlflow.log_metric("accuracy", 0.87)
    mlflow.log_metric("f1", 0.85)
    # save artifact
    mlflow.log_artifact("model.pkl")
```

### environment lock

```dockerfile
# ✅ versioned environment
FROM python:3.11-slim
COPY requirements.txt .
RUN pip install -r requirements.txt --no-cache-dir

# requirements.txt must have exact versions
# numpy==1.24.0
# pandas==2.0.0
# torch==2.0.0
```

## prohibited

```
❌ "it works on my machine" without specifying environment
❌ results without registering exact hyperparameters
❌ models trained with unversioned data
❌ randomness without fixed seed
❌ dependencies without versions in requirements.txt
```

## final reproducibility checklist

```
□ can you recreate the experiment from scratch with only versioned code and data?
□ is the seed fixed in ALL components (numpy, torch, random)?
□ do the data have unique hash for verification?
□ is the environment containerized or exactly versioned?
□ are exact hyperparameters registered?
□ do metrics include dataset and version used?
```

---

✅ applies: ml_reproducibility + open_science + auditability
