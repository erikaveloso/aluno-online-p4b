package br.com.alunoonline.api.config;

import io.swagger.v3.oas.models.Components;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Contact;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.info.License;
import io.swagger.v3.oas.models.security.SecurityRequirement;
import io.swagger.v3.oas.models.security.SecurityScheme;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;


@Configuration
public class SwaggerConfig {

    // Nome que o Swagger usará internamente para o esquema
    public static final String SECURITY_SCHEME_NAME = "bearerAuth";

    @Bean
    public OpenAPI customOpenAPI() {
        return new OpenAPI()
                .components(new Components()
                        // 1. Definição do Esquema (Header/Tipo)
                        .addSecuritySchemes(SECURITY_SCHEME_NAME,
                                new SecurityScheme()
                                        .type(SecurityScheme.Type.HTTP)
                                        .scheme("bearer")
                                        .bearerFormat("JWT")))

                // 2. Aplicação Global do Esquema
                // Isso diz ao Swagger para anexar o token a TODAS as requisições
                .addSecurityItem(new SecurityRequirement().addList(SECURITY_SCHEME_NAME))

                .info(new Info()
                        .title("Aluno Online API")
                        .description("Projeto back-end desenvolvido com Spring Boot para gerenciar alunos, professores, disciplinas e matrículas em uma instituição de ensino.")
                        .contact(new Contact()
                                .name("Time Backend")
                                .email("backend@aluno.online"))
                        .license(new License()
                                .name("Apache 2.0")
                                .url("http://aluno-online/api/licenca")));
    }
}