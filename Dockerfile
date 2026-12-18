FROM tsl0922/ttyd:1.7.8

# 1. Basis-Tools + Locales
RUN apt-get update && \
    apt-get install -y --no-install-recommends curl ca-certificates joe locales git && \
    locale-gen de_DE.UTF-8 && \
    useradd --create-home --home-dir /home/pplx --shell /bin/bash pplx && \
    mkdir -p /workspace /home/pplx/.pplx && \
    chown -R pplx:pplx /workspace /home/pplx && \
    rm -rf /var/lib/apt/lists/*

ENV HOME=/home/pplx \
    LANG=de_DE.UTF-8 \
    LC_ALL=de_DE.UTF-8 \
    PPLX_HOME=/home/pplx/.pplx \
    PERPLEXITY_NO_MODIFY_PATH=1 \
    PATH=/home/pplx/.local/bin:$PATH

USER pplx
WORKDIR /workspace

# 2. Perplexity CLI installieren (offizielles Install-Script)
RUN curl -fsSL https://releases.perplexity.ai/install.sh | sh && perplexity --version

# 3. ttyd-Port
EXPOSE 8833

# 4. Entrypoint: ttyd Basic-Auth + Start der Shell
COPY --chown=pplx:pplx entrypoint.sh /home/pplx/entrypoint.sh
RUN chmod +x /home/pplx/entrypoint.sh
ENTRYPOINT ["/home/pplx/entrypoint.sh"]
