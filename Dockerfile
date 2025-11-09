# Utilise l’image de base Ubuntu avec NoVNC
FROM fredblgr/ubuntu-novnc:22.04

# Expose le port sur lequel tourne NoVNC (80 dans le conteneur)
EXPOSE 80

# Met à jour le système et installe les paquets nécessaires
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        qemu-system-x86 \
        openbox \
        firefox \
        tigervnc-standalone-server \
        render \
        sudo \
        && apt-get clean && rm -rf /var/lib/apt/lists/*

# Définit la résolution de l’écran
ENV RESOLUTION=1920x1080

# Démarre supervisord (gère NoVNC, VNC, etc.)
CMD ["supervisord", "-c", "/etc/supervisor/supervisord.conf"]
