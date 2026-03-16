-- ==========================================
-- CYBER AUDIT SYSTEM - SCHEMA DEFINITION
-- ==========================================
-- Este arquivo define a estrutura real do banco de dados
-- simulado pela interface HTML/JS.

CREATE DATABASE IF NOT EXISTS CyberAuditDB;
USE CyberAuditDB;

-- Tabela de Usuários do Sistema
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    role VARCHAR(20) NOT NULL CHECK (role IN ('admin', 'user', 'auditor', 'system')),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

-- Tabela Principal de Logs de Auditoria
CREATE TABLE logs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    timestamp DATETIME NOT NULL,
    ip_address VARCHAR(45) NOT NULL,
    user VARCHAR(50) NOT NULL,
    action VARCHAR(50) NOT NULL,
    target VARCHAR(255),
    status VARCHAR(20) CHECK (status IN ('OK', 'WARNING', 'CRITICAL', 'BLOCKED')),
    details TEXT,
    INDEX idx_user (user),
    INDEX idx_status (status),
    INDEX idx_ip (ip_address)
);

-- ==========================================
-- DADOS INICIAIS (SEED DATA)
-- ==========================================

-- Inserindo logs que correspondem à simulação JS
INSERT INTO logs (id, timestamp, ip_address, user, action, target, status) VALUES 
(101, '2023-10-27 09:14:22', '192.168.1.15', 'jdoe', 'LOGIN_SUCCESS', 'auth_portal', 'OK'),
(102, '2023-10-27 09:45:01', '10.0.0.55', 'system', 'BACKUP_AUTO', '/var/www/data', 'OK'),
(103, '2023-10-27 10:02:11', '45.22.19.112', 'unknown', 'SQL_INJECTION_ATTEMPT', 'login_form', 'CRITICAL'),
(104, '2023-10-27 10:02:12', '45.22.19.112', 'unknown', 'BLOCKED_IP', 'firewall', 'BLOCKED'),
(105, '2023-10-27 11:30:00', '192.168.1.10', 'admin', 'READ_SENSITIVE', '/etc/shadow', 'WARNING'),
(106, '2023-10-27 13:15:44', '192.168.1.22', 'guest', 'FILE_UPLOAD', '/public/uploads', 'OK'),
(107, '2023-10-27 14:20:10', '192.168.1.10', 'admin', 'CHANGE_PERMISSION', '/usr/bin/app', 'OK'),
(108, '2023-10-27 15:00:05', '172.16.0.4', 'service_acc', 'API_CALL', '/api/v1/users', 'OK'),
(109, '2023-10-27 16:55:33', '192.168.1.15', 'jdoe', 'LOGOUT', 'auth_portal', 'OK'),
(110, '2023-10-27 23:11:09', '203.0.113.44', 'root', 'REMOTE_EXEC', 'shell', 'CRITICAL');

-- Exemplo de query para análise de segurança
/*
SELECT * FROM logs 
WHERE status = 'CRITICAL' 
OR action LIKE '%INJECTION%';
*/