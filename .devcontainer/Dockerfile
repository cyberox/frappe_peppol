FROM frappe/build:version-16@sha256:abda14931d1fcf1fbec32d7796a1d1de61a9425a5fa3e4fe0c907b3c1b835ad0

USER frappe
ENV PATH="/home/frappe/.local/bin:${PATH}"
WORKDIR /home/frappe

RUN python -m pip install --user frappe-bench==5.31.1 \
    && test "$(python -V)" = "Python 3.14.11" \
    && node --version \
    && yarn --version \
    && git config --global --add safe.directory /workspace/frappe_peppol

RUN bench init --frappe-branch v16.65.0 --python /usr/local/bin/python \
        --no-procfile --no-backups --skip-redis-config-generation --skip-assets frappe-bench \
    && cd frappe-bench \
    && test "$(git -C apps/frappe rev-parse HEAD)" = 314dec450f578db4f4cd1987b152563648b32010 \
    && bench get-app --branch v16.63.0 --skip-assets https://github.com/frappe/erpnext.git \
    && test "$(git -C apps/erpnext rev-parse HEAD)" = 316a03a7b660b672b40f23c75c920128a924669e \
    && bench build

WORKDIR /home/frappe/frappe-bench
