FROM node

ARG REPO_NAME=repo
ARG CI_SCRIPT_PATH=./git-hooks/src/ci.sh
ENV CI_SCRIPT_PATH=$CI_SCRIPT_PATH

USER node

ENV NPM_CONFIG_PREFIX=/home/node/.npm-global
ENV PATH="$NPM_CONFIG_PREFIX/bin:$PATH"
RUN npm install --global markdownlint-cli2 \
  && npm cache clean --force

WORKDIR /home/node/$REPO_NAME/
COPY --chown=node . /home/node/$REPO_NAME/

SHELL ["/bin/bash", "-o", "errexit", "-o", "pipefail", "-c"]
CMD source "$CI_SCRIPT_PATH" && run_ci_markdown
