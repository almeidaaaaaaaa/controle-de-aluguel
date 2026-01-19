FROM tomcat:9.0-jdk17

# Remove apps padrão
RUN rm -rf /usr/local/tomcat/webapps/*

# Copia o WAR gerado pelo Maven
COPY target/ControleAluguel-ControleAluguel.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080

CMD ["catalina.sh", "run"]
