FROM debian:bookworm-slim

RUN apt-get update && \
    apt-get install -y cron bash python3 python3-pip nodejs npm && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* && \
    mkdir -p /scripts/{minutely,hourly,daily,weekly,monthly} /logs /setup-once

COPY crontab.txt /etc/cron.d/cron-jobs
COPY entrypoint.sh /entrypoint.sh
COPY runner.sh /runner.sh

RUN chmod 0644 /etc/cron.d/cron-jobs && \
    chmod +x /entrypoint.sh /runner.sh && \
    touch /var/log/cron.log

CMD ["/entrypoint.sh"]
