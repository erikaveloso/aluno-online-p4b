package br.com.alunoonline.api.dtos;

import jakarta.validation.constraints.NotBlank;

public record CadastrarUsuarioRequestDTO(
        @NotBlank(message = "Login é obrigatório")
        String login,

        @NotBlank(message = "Senha é obrigatório")
        String senha
) {
}