FROM tomcat:10.1-jdk17-temurin

# Remove default ROOT app
RUN rm -rf /usr/local/tomcat/webapps.dist /usr/local/tomcat/webapps/ROOT

# Copy the WAR with correct name
COPY target/hello-webapp-1.0-SNAPSHOT.war /usr/local/tomcat/webapps/ROOT.war

# Expose port
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
