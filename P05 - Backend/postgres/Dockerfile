# Imagen oficial de PostgreSQL 18
FROM postgres:18.7-bookworm

# Incorporar los scripts comunes
COPY --chmod=644 init/common/ /docker-entrypoint-initdb.d/

# Incorporar los datos de demostración de desarrollo
COPY --chmod=644 init/dev/ /docker-entrypoint-initdb.d/