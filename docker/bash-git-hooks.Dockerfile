FROM node:lts

RUN apt-get update \
  && apt-get install --no-install-recommends --yes \
    shfmt \
    shellcheck \
    bats \
    python3 \
    python3-venv \
  && rm --force --recursive /var/lib/apt/lists/*

RUN ln --symbolic /usr/bin/python3 /usr/bin/python

USER node

COPY --from=astral/uv /uv /bin/

ENV NPM_CONFIG_PREFIX=/home/node/.npm-global
ENV PATH="$NPM_CONFIG_PREFIX/bin:$PATH"
COPY --chown=node package.json /home/node/git-hooks/
WORKDIR /home/node/git-hooks/
RUN npm install --global markdownlint-cli2 \
  && npm install \
  && npm cache clean --force

COPY --chown=node pyproject.toml /home/node/git-hooks/
RUN uv sync --no-cache

COPY --chown=node \
  --exclude=package*.json \
  --exclude=pyproject.toml \
  --exclude=uv.lock \
  . /home/node/git-hooks/

SHELL ["/bin/bash", "-o", "errexit", "-o", "pipefail", "-c"]
CMD source './src/ci.sh' && run_ci_bash
