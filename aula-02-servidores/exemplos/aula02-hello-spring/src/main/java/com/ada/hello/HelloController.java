package com.ada.hello;

import java.util.Map;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
public class HelloController {

    @GetMapping("/")
    public Map<String, String> hello() {
        return Map.of(
                "mensagem", "Olá do Spring Boot",
                "host", System.getenv().getOrDefault("HOSTNAME", "local"));
    }
}
