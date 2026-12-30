# 基础镜像默认为上游 keking/kkfileview-base，发布流程会用 ARG 覆盖为自建镜像
ARG BASE_IMAGE=keking/kkfileview-base:5.0.0
FROM ${BASE_IMAGE}
ADD server/target/kkFileView-*.tar.gz /opt/
# 归一化版本目录与 jar 名，避免 Dockerfile 硬编码版本号
RUN mv /opt/kkFileView-* /opt/kkFileView \
    && mv /opt/kkFileView/bin/kkFileView-*.jar /opt/kkFileView/bin/kkFileView.jar
ENV KKFILEVIEW_BIN_FOLDER=/opt/kkFileView/bin
WORKDIR /opt/kkFileView/bin
ENTRYPOINT ["java","-Dfile.encoding=UTF-8","-Dspring.config.location=/opt/kkFileView/config/application.properties","-jar","/opt/kkFileView/bin/kkFileView.jar"]
