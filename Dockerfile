FROM ghcr.io/astral-sh/uv:0.14.0 AS uv

FROM python:3.15-slim
LABEL Maintainer="ymmmtym"
ENV HOSTNAME="studb" \
    APP="/app/studb" \
    PS1="[\u@\h \W]# " \
    UV_PROJECT_ENVIRONMENT="/app/studb/.venv" \
    UV_LINK_MODE="copy" \
    PATH="/app/studb/.venv/bin:$PATH"

COPY --from=uv /uv /uvx /bin/

COPY ["pyproject.toml", "uv.lock", "${APP}/"]
WORKDIR ${APP}
RUN uv sync --frozen --no-dev --no-install-project

COPY [".", "${APP}"]

EXPOSE 8000
CMD [ "sh", "-c", "python manage.py migrate --noinput && exec python manage.py runserver 0:8000" ]
