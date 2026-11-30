package com.ada.hello;

import static org.junit.jupiter.api.Assertions.assertEquals;

import org.junit.jupiter.api.Test;

class HelloControllerTest {

    @Test
    void deveResponderMensagemPadrao() {
        var resposta = new HelloController().hello();
        assertEquals("Olá do Spring Boot", resposta.get("mensagem"));
    }
}
