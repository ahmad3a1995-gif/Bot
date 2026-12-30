FROM python:3.12-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
RUN useradd --create-home --uid 10001 --shell /usr/sbin/nologin appuser
COPY vex-entrypoint /usr/local/bin/vex-entrypoint
COPY vex-dependency-bootstrap.py /usr/local/bin/vex-dependency-bootstrap.py
RUN chmod 0555 /usr/local/bin/vex-entrypoint /usr/local/bin/vex-dependency-bootstrap.py
WORKDIR /workspace
USER appuser
EXPOSE 8000
ENTRYPOINT ["/usr/local/bin/vex-entrypoint"]
CMD ["python"]
