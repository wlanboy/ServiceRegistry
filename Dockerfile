FROM eclipse-temurin:25-jre-noble
VOLUME /tmp
COPY target/serviceregistry-*.jar /app.jar
COPY bootstrap.properties /bootstrap.properties
EXPOSE 8761
USER 1000
ENTRYPOINT ["java","-jar","/app.jar"]
