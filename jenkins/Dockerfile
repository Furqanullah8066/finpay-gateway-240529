FROM jenkins/jenkins:lts-jdk21
USER root
RUN apt-get update && apt-get install -y curl jq unzip git \
 && curl -fsSL -o /tmp/s.zip https://binaries.sonarsource.com/Distribution/sonar-scanner-cli/sonar-scanner-cli-6.2.1.4610-linux-x64.zip \
 && unzip -q /tmp/s.zip -d /opt && ln -s /opt/sonar-scanner-*/bin/sonar-scanner /usr/local/bin/sonar-scanner \
 && git config --system --add safe.directory '*'
COPY --from=docker:cli /usr/local/bin/docker /usr/local/bin/docker
COPY --from=docker:cli /usr/local/libexec/docker/cli-plugins/docker-buildx /usr/local/libexec/docker/cli-plugins/docker-buildx
RUN jenkins-plugin-cli --plugins workflow-aggregator git
