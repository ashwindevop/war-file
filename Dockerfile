FROM tomcat:9-jdk17

# Tomcat ke default ROOT webapp ko clean karna (optional but recommended)
#RUN rm -rf /usr/local/tomcat/webapps/*

# WAR file ko Tomcat ke webapps folder me copy karo
COPY target/vlc6.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]

