# Development environment

Use Docker Engine with Linux containers, the Docker Compose v2 plugin, and VS Code with the Dev Containers extension. Start Docker before opening the checkout. On Windows with a Docker engine inside WSL 2, open the checkout from a WSL terminal using `code .` and ensure your WSL user can access Docker. The initial build downloads the pinned images and upstream app sources, installs dependencies, and builds assets.

## Start a synthetic site

Open the checkout in VS Code and select **Dev Containers: Reopen in Container**. The post-create command bootstraps `peppol.localhost` and prints its installed apps. The same setup works from a host terminal at the repository root.

```sh
docker compose -f .devcontainer/compose.yaml up --build --wait
docker compose -f .devcontainer/compose.yaml exec -T bench bash /workspace/frappe_peppol/.devcontainer/bootstrap.sh
```

The script registers the checkout as an editable Bench app, creates the site if absent, installs the apps, and checks their names in `bench list-apps`. A successful run lists `erpnext`, `frappe`, and `frappe_peppol`. Repeat the bootstrap command to reuse the existing synthetic site. If site creation fails and leaves partial state, inspect the error and reset the disposable stack before trying again.

To serve the site in the Dev Container, run `cd /home/frappe/frappe-bench && bench --site peppol.localhost serve --port 8000`. Use the VS Code forwarded port at `http://peppol.localhost:8000`. Sign in as `Administrator` with `synthetic-admin`. The Compose database and site credentials are for this disposable stack.

Run `docker compose -f .devcontainer/compose.yaml down` to stop the terminal-managed stack and keep its database and site volumes. Only for a disposable stack, add `--volumes` to delete its database and site and then run the startup commands again. Use the same Compose project name for startup and teardown. Use a separate project name, such as `-p peppol-smoke-local`, to exercise the fresh-site workflow alongside a development site.

## Pinned baseline

| Component | Pin and upstream source |
|---|---|
| Frappe | [v16.65.0](https://github.com/frappe/frappe/tree/314dec450f578db4f4cd1987b152563648b32010), commit `314dec450f578db4f4cd1987b152563648b32010` |
| ERPNext | [v16.63.0](https://github.com/frappe/erpnext/tree/316a03a7b660b672b40f23c75c920128a924669e), commit `316a03a7b660b672b40f23c75c920128a924669e` |
| Build image | [Frappe build image](https://hub.docker.com/r/frappe/build/tags), `frappe/build:version-16@sha256:abda14931d1fcf1fbec32d7796a1d1de61a9425a5fa3e4fe0c907b3c1b835ad0` |
| Python, Node, Yarn and uv | Python 3.14.11, Node 24.24.0, Yarn 1.22.22 and uv 0.13.13 from the pinned build image, observed on Linux x86-64 |
| Bench | [frappe-bench 5.31.1](https://pypi.org/project/frappe-bench/5.31.1/) |
| MariaDB and Redis | [MariaDB 11.8.6](https://hub.docker.com/_/mariadb) and [Redis 7.4.8](https://hub.docker.com/_/redis), with manifest digests in [compose.yaml](../.devcontainer/compose.yaml) |

ERPNext declares Frappe `>=16.60.0,<17.0.0`. Frappe requires Python `>=3.14,<3.15` and Node `>=24`. The Docker build verifies each app's commit before building assets. CI and local development share the Dockerfile, Compose configuration, and site bootstrap. Upstream transitive dependencies still follow the pins and version ranges published by those projects. [ERPNext metadata](https://github.com/frappe/erpnext/blob/316a03a7b660b672b40f23c75c920128a924669e/pyproject.toml) · [Frappe Python metadata](https://github.com/frappe/frappe/blob/314dec450f578db4f4cd1987b152563648b32010/pyproject.toml) · [Frappe Node metadata](https://github.com/frappe/frappe/blob/314dec450f578db4f4cd1987b152563648b32010/package.json)

## Verification status

Verified on Windows with Ubuntu under WSL 2 (Linux x86-64), Docker Engine 29.1.3 and Compose 2.40.3. The startup and bootstrap commands above ran in an isolated Compose project using fresh database and site volumes. The smoke check and a repeat run both returned `peppol.localhost: erpnext, frappe, frappe_peppol`. Docker commands used the WSL root account because the regular WSL user lacked Docker socket access.

Hosted GitHub Actions verification is pending a branch push. Native Linux, Docker Desktop, macOS, ARM64 and the VS Code attach flow have yet to be verified.
