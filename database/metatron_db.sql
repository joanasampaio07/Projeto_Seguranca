-- METATRON DATABASE SCHEMA - FIEPE SECURITY
-- Estabiliza o banco de dados para gestão de inventário e vulnerabilidades

CREATE DATABASE IF NOT EXISTS metatron;
USE metatron;

-- 1. Criação de Usuário
CREATE USER IF NOT EXISTS 'metatron'@'localhost' IDENTIFIED BY 'FiepeSec2026!';
GRANT ALL PRIVILEGES ON metatron.* TO 'metatron'@'localhost';

-- 2. Tabela de Ativos (Assets)
CREATE TABLE IF NOT EXISTS assets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    hostname VARCHAR(255) NOT NULL,
    ip_address VARCHAR(45) NOT NULL,
    os_type ENUM('Windows', 'Linux') NOT NULL,
    agent_id VARCHAR(50), -- Wazuh Agent ID
    last_scan TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 3. Tabela de Vulnerabilidades Encontradas
CREATE TABLE IF NOT EXISTS vulnerabilities (
    id INT AUTO_INCREMENT PRIMARY KEY,
    asset_id INT,
    vulnerability_name VARCHAR(255),
    severity ENUM('Low', 'Medium', 'High', 'Critical'),
    source ENUM('Scanner', 'Wazuh', 'Manual'),
    description TEXT,
    fix_status ENUM('Open', 'In Progress', 'Resolved') DEFAULT 'Open',
    FOREIGN KEY (asset_id) REFERENCES assets(id)
);

-- 4. Inserção de Dados Iniciais (FIEPE)
INSERT INTO assets (hostname, ip_address, os_type) VALUES 
('fiepe-web-prod', '186.250.xxx.xxx', 'Linux'),
('ielpe-web-prod', '186.250.xxx.xxx', 'Linux'),
('sesipe-web-prod', '186.250.xxx.xxx', 'Linux');

FLUSH PRIVILEGES;
