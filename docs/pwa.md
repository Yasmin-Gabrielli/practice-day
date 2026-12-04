# PWA do Practice Day

O Practice Day agora pode ser instalado como aplicativo no celular e no computador, com página offline e cache dos arquivos principais do site.

## O que foi implementado

- **Manifesto** em `public/manifest.webmanifest` com nome, ícones, cores, atalhos e tela inicial.
- **Service Worker** em `public/sw.js` com:
  - cache dos arquivos principais (CSS, JavaScript, ícones, fontes e Bootstrap);
  - navegação com estratégia “rede primeiro”, usando a última página visitada como fallback;
  - página offline em `public/offline.html` quando a página não está no cache;
  - cache separado para páginas autenticadas, apagado no logout e ao voltar para o login;
  - atualização em segundo plano dos arquivos estáticos;
  - suporte a notificações push (o envio depende de um servidor com VAPID).
- **Interface de instalação** em `assets/js/pwa.js` e `assets/css/pwa.css`:
  - convite para instalar no canto da tela;
  - instruções para iPhone/iPad e para o menu do navegador;
  - aviso de nova versão com botão “Atualizar agora”;
  - indicador de “sem conexão”;
  - cartão “Instale o PracticeDay” em Configurações.
- **Ícones** em `public/icons/` (192, 512, maskable, Apple Touch e favicons).
- **Metadados** no layout principal: manifest, `theme-color`, ícones e suporte a Web App no iOS.

## Como testar

1. Abra o site por `http://localhost/...` ou por HTTPS. Service Workers só funcionam em contexto seguro (`localhost` ou HTTPS).
2. No Chrome, abra **DevTools → Application → Service Workers** e confirme que `sw.js` está ativo.
3. Em **Application → Manifest**, confira o nome, os ícones e os atalhos.
4. Use **Application → Storage → Cache Storage** para ver os caches `practice-day-static-*` e `practice-day-pages-*`.
5. No DevTools, ative **Network → Offline**, recarregue o dashboard e depois tente abrir uma página ainda não visitada. A primeira deve abrir pelo cache; a segunda deve mostrar a página “Sem conexão”.
6. Faça logout e confirme que os caches `practice-day-pages-*` e `practice-day-runtime-*` foram removidos.

## Atualização de versão

O Service Worker usa a constante `VERSION` em `public/sw.js`. Ao alterar a lógica do Service Worker, aumente a versão para criar novos caches e remover os antigos. Arquivos estáticos comuns são atualizados em segundo plano sem precisar mudar a versão.

## Observações de implantação

- O site precisa ser servido por **HTTPS** em produção para que a instalação e o Service Worker funcionem.
- O `.htaccess` de `public/` define o MIME `application/manifest+json` para o manifesto e impede cache agressivo de `sw.js`, `manifest.webmanifest` e `offline.html`.
- Em instalações atrás de subdiretório, os caminhos são resolvidos a partir de `public/`, então o manifesto e o Service Worker continuam funcionando.
- O cache offline cobre as páginas já visitadas e os arquivos estáticos. Download de arquivos grandes e conteúdo dinâmico (notificações, agenda e APIs) continua dependendo de conexão.
- Notificações push exigem configuração de VAPID e um servidor de envio; o Service Worker já possui os handlers de exibição e clique.
