FROM ubuntu:22.04

# Install basic dependencies and tmate
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    tmate openssh-client wget curl git python3 && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Create working directory
WORKDIR /app

# Create a dummy page to fool Railway
RUN echo “VPS with Tmate active 🚀” > index.html

# Startup script: starts tmate and keeps container alive
RUN echo '#!/bin/bash\n\
tmate -F &\n\
python3 -m http.server 8080\n' > /start.sh && chmod +x /start.sh

# Expose fake port for Railway
EXPOSE 8080

CMD [“/bin/bash”, “/start.sh”]
