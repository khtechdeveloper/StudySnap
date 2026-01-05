# Use Tomcat image with Java 17
FROM tomcat:10.1-jdk17

# Remove default ROOT app (optional)
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Copy your WAR file (from same folder)
COPY StudySnap.war /usr/local/tomcat/webapps/StudySnap.war

# Expose Tomcat port
EXPOSE 8080

# Start Tomcat
CMD ["catalina.sh", "run"]
