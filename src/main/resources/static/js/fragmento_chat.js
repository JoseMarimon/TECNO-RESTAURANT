document.addEventListener("DOMContentLoaded", () => {
  const openChatBtn = document.getElementById("openChatBtn");
  const closeChatBtn = document.getElementById("closeChatBtn");
  const chatContainer = document.getElementById("chatContainer");
  const sendBtn = document.getElementById("sendBtn");
  const chatInput = document.getElementById("chatInput");
  const chatMessages = document.getElementById("chatMessages");

  // Abrir/Cerrar chat
  openChatBtn.onclick = () => {
    chatContainer.classList.remove("hidden");
    chatInput.focus();
  };
  
  closeChatBtn.onclick = () => chatContainer.classList.add("hidden");

  // Enviar con Enter
  chatInput.addEventListener("keydown", (e) => {
    if (e.key === "Enter" && !e.shiftKey) {
      e.preventDefault();
      sendMessage();
    }
  });

  sendBtn.onclick = sendMessage;

  async function sendMessage() {
    const message = chatInput.value.trim();
    if (!message || sendBtn.disabled) return;

    // Mostrar mensaje del usuario
    addMessage("user", message);
    chatInput.value = "";

    // Activar estado de envío
    setSendingState(true);
    const typingId = addTypingIndicator();

    try {
      // Llamar al endpoint de Spring Boot
      const url = `/api/chat?message=${encodeURIComponent(message)}`;
      const response = await fetch(url, { 
        method: "GET",
        headers: {
          'Accept': 'text/plain'
        }
      });

      removeTypingIndicator(typingId);

      if (!response.ok) {
        const errorText = await response.text();
        addMessage("bot", `⚠️ Error: ${errorText || 'Error del servidor'}`);
        return;
      }

      const text = await response.text();
      addMessage("bot", text || "Sin respuesta del asistente.");
      
    } catch (error) {
      removeTypingIndicator(typingId);
      console.error("Error al conectar:", error);
      addMessage("bot", "⚠️ No se pudo conectar con el asistente. Verifica que el servidor esté ejecutándose.");
    } finally {
      setSendingState(false);
      chatInput.focus();
    }
  }

  function addMessage(role, text) {
    const div = document.createElement("div");
    div.classList.add("message", role);
    
    // Para mensajes largos del bot, usar formato con saltos de línea
    if (role === "bot" && text.includes('\n')) {
      div.innerHTML = sanitize(text).replace(/\n/g, '<br>');
    } else {
      div.textContent = text;
    }
    
    chatMessages.appendChild(div);
    chatMessages.scrollTop = chatMessages.scrollHeight;
  }

  function addTypingIndicator() {
    const id = `typing-${Date.now()}`;
    const div = document.createElement("div");
    div.id = id;
    div.classList.add("message", "bot", "typing");
    div.innerHTML = `<span class="dot"></span><span class="dot"></span><span class="dot"></span>`;
    chatMessages.appendChild(div);
    chatMessages.scrollTop = chatMessages.scrollHeight;
    return id;
  }

  function removeTypingIndicator(id) {
    const el = document.getElementById(id);
    if (el) el.remove();
  }

  function setSendingState(sending) {
    sendBtn.disabled = sending;
    chatInput.disabled = sending;
    sendBtn.textContent = sending ? "Enviando..." : "Enviar";
  }

  // Sanitizar texto para evitar XSS
  function sanitize(text) {
    const temp = document.createElement("div");
    temp.textContent = text;
    return temp.innerHTML;
  }

  // Mensaje de bienvenida (opcional)
  setTimeout(() => {
    if (chatMessages.children.length === 0) {
      addMessage("bot", "¡Hola! Soy tu asistente Gemma. ¿En qué puedo ayudarte?");
    }
  }, 500);
});