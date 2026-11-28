# ServiceRegistry [DEPRECATED]
Spring Framework based Service Registry. It runs a Netflix Eureka server with Spring Cloud (Spring Boot 4.1, Java 25) on port 8761. DO NOT USE THIS ANY LONGER.

Based on https://projects.spring.io/spring-cloud/ and https://github.com/spring-cloud-samples/eureka.

## Dependencies
At least: Java 25 and Maven 3.9

## Build Service Registry
mvn package -DskipTests=true

## Run Service Registry
### Environment variables
export DOCKERHOST=192.168.0.100

#### EUREKA_ZONE 
Default value: http://127.0.0.1:8761/eureka/
Defining all available Eureka Instances.

### Windows
java -jar target\serviceregistry-0.1.1-SNAPSHOT.jar

### Linux
java -jar target/serviceregistry-0.1.1-SNAPSHOT.jar

## Docker build
docker build -t serviceregistry:latest .

## Docker run
docker run --name serviceregistry -m 512M -d -p 8761:8761 -v /tmp:/tmp -e DOCKERHOST=$DOCKERHOST -e EUREKA_ZONE=http://$DOCKERHOST:8761/eureka/ serviceregistry:latest

## Docker Hub
https://hub.docker.com/repository/docker/wlanboy/serviceregistry

## Check Service Registry
http://127.0.0.1:8761/
