# kube/

Manifests for a single-node k0s cluster at `192.168.31.101`.

## Apply

```bash
./kube/apply.sh
```

## Structure

```
kube/
├── apply.sh
├── README.md
├── infrastructure/
│   ├── storage/
│   │   └── local-path-provisioner.yaml
│   └── traefik/
│       ├── rbac.yaml
│       ├── deployment.yaml
│       ├── service.yaml
│       └── ingressroute.yaml
└── apps/
    └── adguard/
        ├── pvc.yaml
        ├── deployment.yaml
        └── network.yaml
```

## Access

| URL | What |
|---|---|
| `http://192.168.31.101/dashboard/` | Traefik dashboard |
| `http://192.168.31.101/adguard` | AdGuard admin UI |
| `192.168.31.101:53` | AdGuard DNS |

## Components

- **Traefik**: v3.3 reverse proxy with `kubernetesingress` + `kubernetescrd` providers, `hostNetwork`
- **AdGuard Home**: DNS + ad blocking, `hostNetwork`, admin UI on port 8000
- **local-path-provisioner**: Storage provisioner, `local-path` StorageClass

All pods use `hostNetwork` — services are ClusterIP for internal DNS resolution.
