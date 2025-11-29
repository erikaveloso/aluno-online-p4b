-- V2__Create_usuario_table.sql
-- Adiciona a tabela Usuario para autenticação.

CREATE TABLE usuario (
    id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    login VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL
) ENGINE=InnoDB;-- V3__Rename_usuario_to_usuarios.sql
                -- Correção: Renomeia a tabela 'usuario' para 'usuarios'

                RENAME TABLE usuario TO usuarios;