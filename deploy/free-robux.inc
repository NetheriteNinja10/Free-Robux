# Static parody page served at /free-robux/. Included in the :443 vhost BEFORE cubeland-proxy.inc so the
# game proxy (ProxyPass /) does not swallow it. Pure static files: no CGI, no proxying, no uploads.
ProxyPass /free-robux !
Alias /free-robux /var/www/free-robux
<Directory /var/www/free-robux>
    Options None
    AllowOverride None
    Require all granted
    DirectoryIndex index.html
</Directory>
