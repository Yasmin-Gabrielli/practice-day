import json, os, shutil
from pathlib import Path
from playwright.sync_api import sync_playwright

base = r"C:\xampp\htdocs\2025\practice-day"
out = os.path.join(base, r"outputs\manual-utilizacao\imagens")
os.makedirs(out, exist_ok=True)
state = os.path.join(base, r".tmp-planilha\state-C.json")
chrome = r"C:\Program Files\Google\Chrome\Application\chrome.exe"
root = "http://localhost/2025/practice-day/public"

def shot(page, name, full=True):
    page.screenshot(path=os.path.join(out, name), full_page=full)

with sync_playwright() as p:
    browser = p.chromium.launch(executable_path=chrome, headless=True)
    context = browser.new_context(storage_state=state, viewport={"width":1366,"height":768}, locale="pt-BR")
    page = context.new_page()

    # 01 login
    page.goto(root + "/login", wait_until="networkidle")
    shot(page, "01-login.png")

    # login as C
    if "/login" in page.url():
        page.fill('#email', 'qa.c@practiceday.test')
        page.fill('#senha', 'Teste1234')
        page.click('form.auth-form button[type=submit]')
        page.wait_for_load_state('networkidle')

    # 02 dashboard
    page.goto(root + "/dashboard", wait_until="networkidle")
    shot(page, "02-dashboard.png")

    # 03 disciplinas
    page.goto(root + "/disciplinas", wait_until="networkidle")
    shot(page, "03-disciplinas.png")
    # open new discipline modal
    try:
        page.locator('button[data-bs-target="#new-discipline"]').first.click()
        page.wait_for_selector('#new-discipline.show', timeout=3000)
        shot(page, "04-nova-disciplina.png")
        page.keyboard.press('Escape')
    except Exception:
        pass

    # 05 arquivos
    page.goto(root + "/arquivos", wait_until="networkidle")
    shot(page, "05-arquivos.png")
    # upload modal
    try:
        page.locator('button[data-bs-target="#upload-modal"]').first.click()
        page.wait_for_selector('#upload-modal.show', timeout=3000)
        shot(page, "06-upload-arquivo.png")
        page.keyboard.press('Escape')
    except Exception:
        pass

    # 07 favoritos
    page.goto(root + "/favoritos", wait_until="networkidle")
    shot(page, "07-favoritos.png")
    # 08 lixeira
    page.goto(root + "/lixeira", wait_until="networkidle")
    shot(page, "08-lixeira.png")

    # 09 biblioteca
    page.goto(root + "/biblioteca", wait_until="networkidle")
    shot(page, "09-biblioteca.png")

    # 10 leitor epub (use known file)
    page.goto(root + "/arquivos/visualizar/0f4f1ac3-f6cf-47b1-8c66-084f3dffb2f5", wait_until="domcontentloaded")
    page.wait_for_timeout(2500)
    shot(page, "10-leitor.png")

    # 11 camera
    page.goto(root + "/scanner", wait_until="networkidle")
    shot(page, "11-camera.png")

    # 12 planner
    page.goto(root + "/planner", wait_until="networkidle")
    shot(page, "12-planner.png")
    try:
        page.locator('button[data-bs-target="#taskModal"]').first.click()
        page.wait_for_selector('#taskModal.show', timeout=3000)
        shot(page, "13-nova-tarefa.png")
        page.keyboard.press('Escape')
    except Exception:
        pass

    # 14 calendario
    page.goto(root + "/calendario", wait_until="networkidle")
    page.wait_for_timeout(1500)
    shot(page, "14-calendario.png")

    # 15 notas
    page.goto(root + "/notas", wait_until="networkidle")
    shot(page, "15-notas.png")

    # 16 busca
    page.goto(root + "/busca?q=Resumo", wait_until="networkidle")
    shot(page, "16-busca.png")

    # 17 estatisticas
    page.goto(root + "/estatisticas", wait_until="networkidle")
    shot(page, "17-estatisticas.png")

    # 18 notificacoes
    page.goto(root + "/notificacoes", wait_until="networkidle")
    shot(page, "18-notificacoes.png")

    # 19 configuracoes
    page.goto(root + "/configuracoes", wait_until="networkidle")
    shot(page, "19-configuracoes.png")

    # 20 pomodoro
    page.goto(root + "/pomodoro", wait_until="networkidle")
    shot(page, "20-pomodoro.png")

    context.close(); browser.close()
    print('ok')
