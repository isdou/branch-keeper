FROM python:3.12-slim

WORKDIR /app

COPY plugins/branch-keeper ./plugins/branch-keeper

ENV BRANCH_KEEPER_DATA_DIR=/tmp/branch-keeper-data

CMD ["python3", "plugins/branch-keeper/scripts/branch_keeper_mcp.py"]
