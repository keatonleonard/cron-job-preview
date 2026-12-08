FROM debian:12-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        cron procps less nano ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN useradd -m -s /bin/bash analyst

COPY lab/run_report.sh /usr/local/bin/run_report.sh

RUN mkdir -p /opt/cron
COPY lab/very_important_script /opt/cron/very_important_script

RUN mkdir -p /usr/local/share/lab
COPY lab/very_important_script /usr/local/share/lab/very_important_script

COPY lab/lab_health.sh /usr/local/bin/lab_health.sh
COPY lab/lab_status.sh /usr/local/bin/lab_status.sh

COPY docker/gen_flag.sh /usr/local/sbin/gen_flag.sh

RUN sed -i 's/\r$//' \
        /usr/local/bin/run_report.sh \
        /usr/local/bin/lab_health.sh \
        /usr/local/bin/lab_status.sh \
        /usr/local/sbin/gen_flag.sh \
        /usr/local/share/lab/very_important_script \
        /opt/cron/very_important_script \
    && chown root:root \
        /usr/local/bin/run_report.sh \
        /usr/local/bin/lab_health.sh \
        /usr/local/bin/lab_status.sh \
        /usr/local/share/lab/very_important_script \
    && chmod 755 \
        /usr/local/bin/run_report.sh \
        /usr/local/bin/lab_health.sh \
        /usr/local/bin/lab_status.sh \
        /usr/local/share/lab/very_important_script \
    && chown root:root /opt/cron /opt/cron/very_important_script \
    && chmod 777 /opt/cron \
    && chmod 777 /opt/cron/very_important_script \
    && chmod +x /usr/local/sbin/gen_flag.sh \
    && /usr/local/sbin/gen_flag.sh \
    && rm -f /usr/local/sbin/gen_flag.sh \
    && printf '\nif [ -r /usr/local/bin/lab_status.sh ]; then . /usr/local/bin/lab_status.sh; fi\n' >> /etc/bash.bashrc \
    && printf '* * * * * root /usr/local/bin/run_report.sh >> /var/log/report.log 2>&1\n' >> /etc/crontab \
    && printf '* * * * * root /usr/local/bin/lab_health.sh >/dev/null 2>&1\n' >> /etc/crontab

COPY docker/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN sed -i 's/\r$//' /usr/local/bin/entrypoint.sh \
    && chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
