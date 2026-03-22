FROM linuxserver/freshrss:latest
RUN mkdir -p /custom-cont-init.d && \
    printf '#!/bin/bash\nmkdir -p /config/nginx\necho "resolver 1.1.1.1 1.0.0.1 valid=30s;" > /config/nginx/resolver.conf\n' \
    > /custom-cont-init.d/99-fix-resolver && \
    chmod +x /custom-cont-init.d/99-fix-resolver
