# CyberChef for Takosumi / Takoform Edge

The Cyber Swiss Army Knife — a browser-based web app for encryption, encoding, compression, hashing, and data analysis.

This repository is a Takosumi-packaged fork of [gchq/CyberChef](https://github.com/gchq/CyberChef) by GCHQ (Crown Copyright), licensed under the **Apache-2.0** license.

## Deployment Architecture (Static-Only `WorkerVersion`)

This package deploys CyberChef to [Takosumi](https://takosumi.com) / Takoform Edge using a **true static-only `WorkerVersion`** (`handlers = []`, `run_worker_first = false`, zero Worker code bundles, zero WfP scripts):

- Built directly from upstream source into `deploy/takoform-edge-v1/artifacts/assets/`.
- Pinned via an immutable SHA-256 `StaticAssetBundle/1.0.0` manifest (`deploy/takoform-edge-v1/artifacts/assets-manifest.json`).
- OpenTofu module in `deploy/takoform-edge-v1/` targeting `registry.opentofu.org/takos-inc/edge` (`~> 1.0`).
- Runs 100% client-side in your browser — no backend server or external storage required.

## Upstream & License

- **Upstream repository**: https://github.com/gchq/CyberChef
- **Upstream author / copyright**: GCHQ (Crown Copyright)
- **License**: Apache-2.0 (see upstream license file in this repository)
