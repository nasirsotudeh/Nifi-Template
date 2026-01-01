#!/bin/bash

# Clean up existing files
rm -f keystore.jks truststore.jks nifi.crt

# Generate self-signed certificate for NiFi HTTPS
keytool -genkeypair -alias nifi -keyalg RSA -keysize 2048 -storetype JKS -keystore keystore.jks -storepass nifiKeystore123 -keypass nifiKeystore123 -dname "CN=nifi, OU=NiFi, O=Apache, L=Unknown, ST=Unknown, C=US" -validity 365

# Export certificate
keytool -exportcert -alias nifi -keystore keystore.jks -storepass nifiKeystore123 -file nifi.crt

# Import into truststore
keytool -importcert -alias nifi -keystore truststore.jks -storepass nifiKeystore123 -file nifi.crt -noprompt

# Clean up
rm nifi.crt