FROM postgres:17-alpine

RUN apk add --no-cache openssl

COPY ./certs/v3.cnf /etc/postgresql/v3.cnf
RUN mkdir -p /var/lib/postgresql/certs

## Generate root cert & key
RUN openssl req -new -nodes -text -days 365 -newkey "rsa:8192" -subj "/CN=localhost" -out /var/lib/postgresql/certs/root.csr -keyout /var/lib/postgresql/certs/root.key
RUN chmod og-rwx /var/lib/postgresql/certs/root.key
RUN chown postgres:postgres /var/lib/postgresql/certs/root.key

RUN openssl x509 -req -text -days 365 -in /var/lib/postgresql/certs/root.csr -extfile <(cat /etc/ssl/openssl.cnf /etc/postgresql/v3.cnf) -extensions v3_mtls_root -signkey /var/lib/postgresql/certs/root.key -out /var/lib/postgresql/certs/root.crt

## Generate server cert & key
RUN openssl req -nodes -text -days 365 -newkey "rsa:8192" -subj "/CN=localhost" -out /var/lib/postgresql/certs/server.csr -keyout /var/lib/postgresql/certs/server.key
RUN chmod og-rwx /var/lib/postgresql/certs/server.key
RUN chown postgres:postgres /var/lib/postgresql/certs/server.key

RUN openssl x509 -req -text -CAcreateserial -days 365 -in /var/lib/postgresql/certs/server.csr -extfile <(cat /etc/ssl/openssl.cnf /etc/postgresql/v3.cnf) -extensions v3_mtls_server -CA /var/lib/postgresql/certs/root.crt -CAkey /var/lib/postgresql/certs/root.key -out /var/lib/postgresql/certs/server.crt

## Generate client cert & key
RUN openssl req -text -nodes -days 365 -newkey "rsa:8192" -subj "/CN=pguser" -out /var/lib/postgresql/certs/pguser.csr -keyout /var/lib/postgresql/certs/pguser.key
RUN chmod 600 /var/lib/postgresql/certs/pguser.key

RUN openssl x509 -req -text -CAcreateserial -days 365 -in /var/lib/postgresql/certs/pguser.csr -extfile <(cat /etc/ssl/openssl.cnf /etc/postgresql/v3.cnf) -extensions v3_mtls_client -CA /var/lib/postgresql/certs/root.crt -CAkey /var/lib/postgresql/certs/root.key -out /var/lib/postgresql/certs/pguser.crt