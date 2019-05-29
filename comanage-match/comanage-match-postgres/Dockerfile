# COmanage Match Dockerfile for PostgreSQL
#
# Portions licensed to the University Corporation for Advanced Internet
# Development, Inc. ("UCAID") under one or more contributor license agreements.
# See the NOTICE file distributed with this work for additional information
# regarding copyright ownership.
#
# UCAID licenses this file to you under the Apache License, Version 2.0
# (the "License"); you may not use this file except in compliance with the
# License. You may obtain a copy of the License at:
#
# http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
FROM postgres:11.3
#FROM postgres:9.6.13

#RUN apt-get update && apt-get install -y \
    #         postgresql-contrib-9.6 \
    #  && apt-get clean

ENV INIT_DIR /docker-entrypoint-initdb.d

RUN mkdir -p "$INIT_DIR"

COPY init-comanage-match-database.sh "$INIT_DIR/init-comanage-match-database.sh"
COPY create-pg_hba.conf.sh "$INIT_DIR/create-pg_hba.conf.sh"
COPY comanage-match-postgres-entrypoint.sh /usr/local/bin/comanage-match-postgres-entrypoint.sh

RUN chmod 0755 "$INIT_DIR/init-comanage-match-database.sh"
RUN chmod 0755 "$INIT_DIR/create-pg_hba.conf.sh"
RUN chmod 0755 /usr/local/bin/comanage-match-postgres-entrypoint.sh

ARG COMANAGE_MATCH_POSTGRES_DATABASE
ARG COMANAGE_MATCH_POSTGRES_USER
ARG COMANAGE_MATCH_POSTGRES_USER_PASSWORD

ENV COMANAGE_MATCH_POSTGRES_DATABASE ${COMANAGE_MATCH_POSTGRES_DATABASE:-match}
ENV COMANAGE_MATCH_POSTGRES_USER ${COMANAGE_MATCH_POSTGRES_USER:-match_user}
ENV COMANAGE_MATCH_POSTGRES_USER_PASSWORD ${COMANAGE_MATCH_POSTGRES_USER_PASSWORD:-}

ENTRYPOINT ["/usr/local/bin/comanage-match-postgres-entrypoint.sh"]

CMD ["postgres"]
