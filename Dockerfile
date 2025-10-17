FROM ubuntu AS build

RUN apt-get update -y && apt-get install -y --no-install-suggests build-essential unzip wget
RUN wget -O /wfdb.zip https://www.physionet.org/content/wfdb/get-zip/10.7.0/ \
    && unzip /wfdb.zip \
    && rm /wfdb.zip \
    && mv /wfdb* /wfdb

WORKDIR /wfdb
RUN ./configure && make


FROM ubuntu AS run

COPY --from=build /wfdb/build/bin /wfdb/bin
COPY --from=build /wfdb/build/lib/libwfdb.so.0 /usr/lib/libwfdb.so.0

ENV PATH=/wfdb/bin:$PATH
WORKDIR /wfdb/bin

