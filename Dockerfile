FROM alpine:3.23 AS builder

RUN apk add --no-cache \
    gcc \
    musl-dev \
    make \
    linux-headers \
    libcap-dev \
    libnetfilter_conntrack-dev \
    libidn-dev \
    nettle-dev \
    curl

RUN curl -L -o dnsmasq.tar.gz http://www.thekelleys.org.uk/dnsmasq/dnsmasq-2.92.tar.gz \
    && tar -xzf dnsmasq.tar.gz \
    && rm dnsmasq.tar.gz \
    && cd dnsmasq-* \
    && make install \
    && cp ./dnsmasq.conf.example /etc/dnsmasq.conf

FROM alpine:3.23

RUN apk add --no-cache \
    libcap \
    libnetfilter_conntrack \
    libidn \
    nettle \
    bind-tools \
    drill \
    tcpdump

COPY --from=builder /usr/local/sbin/dnsmasq /usr/local/sbin/dnsmasq
COPY --from=builder /etc/dnsmasq.conf /etc/dnsmasq.conf

RUN addgroup -S dnsmasq && adduser -S dnsmasq -G dnsmasq

EXPOSE 53/udp
EXPOSE 53/tcp

CMD ["/usr/local/sbin/dnsmasq", "--no-daemon", "-C", "/etc/dnsmasq.conf"]
