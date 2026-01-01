# Apache NiFi Local Training for CDP Cloudera – CDP Data Operator Exam

This repository provides a complete local setup for training Apache NiFi flows focused on CDP Cloudera Data Operator exam preparation. It includes Docker Compose configuration for NiFi, Kafka, Zookeeper, and PostgreSQL, along with ready-to-import NiFi flow templates demonstrating key CDP scenarios.

## Features

- **Fully Local**: Runs entirely on your machine using Docker Compose
- **Production-like**: Deterministic setup with proper networking and configurations
- **Exam-focused**: Flows cover common CDP Data Operator topics
- **HTTPS Enabled**: NiFi UI secured with self-signed certificate
- **Single-user Auth**: Simple authentication for training purposes

## Prerequisites

- Docker
- Docker Compose
- At least 4GB RAM available for containers

## Setup Instructions

1. Clone this repository:
   ```bash
   git clone <repository-url>
   cd nifi-cdp-training
   ```

2. Generate NiFi keystore (one-time setup):
   ```bash
   cd nifi/conf
   ./generate-keystore.sh
   cd ../..
   ```

3. Start the stack:
   ```bash
   docker-compose up -d
   ```

4. Wait for services to initialize (check with `docker-compose logs`).

5. Access NiFi UI:
   - URL: https://localhost:8443
   - Username: admin
   - Password: admin123
   - Accept the self-signed certificate warning

## Starting and Stopping the Stack

- Start: `docker-compose up -d`
- Stop: `docker-compose down`
- View logs: `docker-compose logs -f [service-name]`
- Restart specific service: `docker-compose restart nifi`

## Importing NiFi Templates

1. In NiFi UI, go to the Operate palette
2. Click the upload icon (arrow pointing up)
3. Select "Upload template"
4. Choose one of the XML files from the `flows/` directory
5. Instantiate the template on the canvas
6. Configure processors as needed (e.g., set Kafka brokers to `kafka:9092`, DB connection to PostgreSQL)

## NiFi Flows and CDP Data Operator Topics

### 1. Kafka Ingestion + Ordering (`flows/kafka-ingestion.xml`)
- **Processors**: GenerateFlowFile → UpdateAttribute → MergeContent → PublishKafkaRecord
- **Demonstrates**: Kafka integration, data batching, timestamp-based ordering
- **CDP Topics**: Data ingestion patterns, Kafka connectivity, flow optimization

### 2. Schema Normalization (`flows/schema-normalization.xml`)
- **Processors**: ConvertRecord → UpdateRecord
- **Demonstrates**: Converting JSON/CSV to canonical Avro schema
- **CDP Topics**: Schema management, data transformation, record processing

### 3. Kafka to Database (`flows/kafka-to-db.xml`)
- **Processors**: ConsumeKafkaRecord → PutDatabaseRecord
- **Demonstrates**: Streaming data from Kafka to PostgreSQL with idempotent inserts
- **CDP Topics**: Database integration, streaming ETL, error handling

### 4. Back-pressure Demo (`flows/back-pressure-demo.xml`)
- **Processors**: GenerateFlowFile (high-rate) → Wait (slow sink)
- **Demonstrates**: Queue back-pressure and bottleneck identification
- **CDP Topics**: Flow monitoring, performance tuning, back-pressure management

## Common Failure Scenarios and Observations

### Kafka Connection Failure
- **Trigger**: Stop Kafka container (`docker-compose stop kafka`)
- **Observe**: Publish/Consume processors show connection errors in NiFi UI
- **CDP Relevance**: Network resilience, error handling strategies

### Database Unavailability
- **Trigger**: Stop PostgreSQL (`docker-compose stop postgres`)
- **Observe**: PutDatabaseRecord failures, retry logic in action
- **CDP Relevance**: Database connectivity, transaction handling

### Back-pressure Overload
- **Trigger**: Run back-pressure demo flow with high rates
- **Observe**: Queue sizes grow, processors pause, UI shows back-pressure indicators
- **CDP Relevance**: Flow capacity planning, bottleneck identification

### Schema Mismatch
- **Trigger**: Send data not matching Avro schema
- **Observe**: ConvertRecord failures, data routing to failure relationships
- **CDP Relevance**: Schema validation, data quality assurance

## Troubleshooting

- **Port conflicts**: Ensure ports 2181, 9092, 5432, 8443 are free
- **Memory issues**: Increase Docker memory allocation if containers crash
- **NiFi startup failures**: Check logs with `docker-compose logs nifi`
- **Certificate errors**: Regenerate keystore if needed

## Repository Structure

```
.
├── docker-compose.yml          # Service definitions
├── nifi/
│   ├── conf/
│   │   ├── nifi.properties     # NiFi configuration
│   │   ├── keystore.jks        # SSL keystore
│   │   ├── truststore.jks      # SSL truststore
│   │   └── generate-keystore.sh # Keystore generation script
│   ├── logs/                   # NiFi logs (mounted)
│   ├── flowfile_repository/    # FlowFile storage
│   ├── database_repository/    # DB repository
│   └── content_repository/     # Content storage
├── postgres/
│   └── init.sql                # Database initialization
├── schemas/
│   └── sensor-standard-v1.avsc # Avro schema
├── flows/                      # NiFi templates
│   ├── kafka-ingestion.xml
│   ├── schema-normalization.xml
│   ├── kafka-to-db.xml
│   └── back-pressure-demo.xml
└── README.md                   # This file
```

## Contributing

Feel free to submit issues or pull requests to improve the training scenarios.