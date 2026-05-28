# Stage 1 – Build
FROM gradle:8.7-jdk21 AS builder

WORKDIR /app

COPY gradlew gradlew
COPY gradle gradle
COPY build.gradle settings.gradle ./

RUN ./gradlew dependencies --no-daemon || true

COPY src src

RUN ./gradlew clean bootWar --no-daemon

# Stage 2 – Tomcat binaries (only used to copy into the JRE image)
FROM tomcat:10.1-jdk21-temurin AS tomcat

# Stage 3 – Runtime (JRE 21 only, no compiler)
FROM eclipse-temurin:21-jre-jammy

ENV CATALINA_HOME=/usr/local/tomcat
ENV PATH=$CATALINA_HOME/bin:$PATH

COPY --from=tomcat /usr/local/tomcat $CATALINA_HOME

RUN rm -rf /usr/local/tomcat/webapps/*

COPY --from=builder /app/build/libs/*.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
