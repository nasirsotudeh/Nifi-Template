CREATE TABLE sensor_data (
    sensor_id VARCHAR(255) NOT NULL,
    timestamp BIGINT NOT NULL,
    value DOUBLE PRECISION NOT NULL,
    type VARCHAR(255) NOT NULL,
    PRIMARY KEY (sensor_id, timestamp)
);