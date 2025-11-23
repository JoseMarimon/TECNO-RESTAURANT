package com.aplicacionweb.restaurante.Controllers;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.*;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.client.RestTemplate;
import java.util.*;

@RestController
@RequestMapping("/api/chat")
public class ChatController {

    @Value("${groq.api.key}")
    private String groqApiKey;

    @Value("${groq.model}")
    private String groqModel;

    private static final String GROQ_API_URL = "https://api.groq.com/openai/v1/chat/completions";

    @GetMapping
    public ResponseEntity<String> chat(@RequestParam("message") String userMessage) {
        if (userMessage == null || userMessage.isBlank()) {
            return ResponseEntity.badRequest().body("⚠️ Mensaje vacío");
        }

        RestTemplate restTemplate = new RestTemplate();

        // Construir cuerpo JSON para la API de Groq
        Map<String, Object> requestBody = new HashMap<>();
        requestBody.put("model", groqModel);
        requestBody.put("messages", List.of(
                Map.of("role", "user", "content", userMessage)
        ));

        // Configurar cabeceras HTTP
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        headers.setBearerAuth(groqApiKey);

        HttpEntity<Map<String, Object>> entity = new HttpEntity<>(requestBody, headers);

        try {
            ResponseEntity<Map> response = restTemplate.postForEntity(GROQ_API_URL, entity, Map.class);
            Map<String, Object> body = response.getBody();

            if (body == null || body.get("choices") == null) {
                return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                        .body("⚠️ Respuesta inválida de la API de Groq");
            }

            List<Map<String, Object>> choices = (List<Map<String, Object>>) body.get("choices");
            String reply = (String) ((Map<String, Object>) choices.get(0).get("message")).get("content");

            return ResponseEntity.ok(reply.trim());

        } catch (Exception e) {
            e.printStackTrace();
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body("⚠️ Error: " + e.getMessage());
        }
    }
}
