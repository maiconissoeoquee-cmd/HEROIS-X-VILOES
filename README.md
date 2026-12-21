# HERÓIS × VILÕES

Jogo de luta **2.5D para Android**: combate lateral, personagens e arenas em 3D, elenco masculino e apresentação cinematográfica.

> **Estado atual:** projeto Godot 4.8 criado e primeiro núcleo de combate enviado para a branch main. A cena inicial está configurada para Superman contra Hulk, com arena 3D procedural, movimento lateral, pulo, soco, chute, especial, defesa, CPU, HUD e controles de toque. O smoke test e a importação dos modelos ainda precisam passar no CI e a aparência precisa ser conferida no Android. **Ainda não existe APK validado.**

## Tecnologia escolhida

- Godot 4.8 stable e GDScript.
- GLB / glTF 2.0 para personagens 3D.
- Renderer Compatibility para priorizar compatibilidade Android.
- Combate no eixo X, profundidade travada e câmera lateral em perspectiva.
- Projeto em paisagem, resolução lógica inicial 1280 × 720.

Godot 4.8 stable foi publicado em 10 de dezembro de 2026. A documentação oficial confirma suporte a GLB/glTF 2.0 e exportação para Android:
- [Godot 4.8 stable](https://godotengine.org/download/archive/4.8-stable/)
- [Formatos 3D disponíveis](https://docs.godotengine.org/en/stable/tutorials/assets_pipeline/importing_3d_scenes/available_formats.html)
- [Exportação Android](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html)

## Primeiro combate

- Superman controlado pelo jogador.
- Hulk controlado pela CPU.
- Arena 3D criada por código: plataforma, skyline, iluminação e câmera.
- Movimento lateral, salto, soco, chute, especial e defesa.
- Dano por alcance e direção, barras de vida, cronômetro, vitória e reinício.
- Botões de toque e controles de teclado para teste.

### Controles

| Ação | Teclado | Tela |
|---|---|---|
| Mover | A/D ou setas | ◀ ▶ |
| Pular | W / Espaço | PULO |
| Soco | J | SOCO |
| Chute | K | CHUTE |
| Especial | U | ESPECIAL |
| Defesa | L (segurar) | DEFESA (segurar) |

## Modelos 3D incluídos

Os nove GLBs abaixo foram confirmados em assets/characters:

| Personagem | Arquivo |
|---|---|
| Batman | batman.glb |
| Capitão América | captain_americatexturedrigged.glb |
| Deadpool | deadpool_-_high_3d_ploy_ready_for_games.glb |
| Gavião Arqueiro | hawkeye_-_marvel_rivals.glb |
| Hulk | hulk_rigged.glb |
| Coringa | joker_textured_rigged.glb |
| Superman | superman_textured_rigged.glb |
| Flash | the_flash_rigged_hatchxr.glb |
| Thor | thortexturedrigged.glb |

**Homem-Aranha foi excluído por decisão do usuário.** O projeto não depende desse arquivo.

## Abrir o projeto

1. Instale Godot 4.8 Standard (não precisa da versão .NET).
2. Baixe o ZIP deste repositório e extraia.
3. Abra project.godot no Godot.
4. Aguarde a importação dos arquivos GLB.
5. Execute com F6/F5 ou pelo botão Play.

## Validação automatizada

O workflow em .github/workflows/validate.yml importa os recursos com Godot headless e executa tests/smoke_test.gd para conferir a cena, os nós dos lutadores e os caminhos do Superman e Hulk.

## Limitações conhecidas

- A importação dos GLBs e a execução do primeiro combate ainda precisam passar no CI.
- Escala, orientação, materiais e enquadramento de Superman e Hulk precisam de inspeção visual.
- Os outros sete modelos ainda não têm seleção e integração completa.
- As poses de ataque atuais são feedback procedural; não são animações finais de combate nem um sistema de frame data.
- Batman e Deadpool vieram sem skin e precisam de rigging para animação esquelética.
- Vários modelos com skin não têm clips de luta.
- Ainda não há fatalities, campanha, multiplayer ou APK validado.
- Licenças dos modelos e direitos dos personagens não foram verificados para redistribuição ou monetização.

Consulte docs/roadmap.md, docs/technical-design.md e docs/asset-audit.md.
