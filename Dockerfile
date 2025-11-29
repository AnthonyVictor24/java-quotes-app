#creating base image
FROM eclipse-temurin:17-jdk-alpine

#Working dir
WORKDIR /app

#copy the code
COPY src/Main.java /app/Main.java

COPY quotes.txt /app/quotes.txt

#run to build
RUN javac Main.java

#Expose port
EXPOSE 8000

#serve the application
CMD ["java","Main"]
