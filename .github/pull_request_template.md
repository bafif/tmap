## Qué cambia · What changes

## Cómo lo probé · How I tested it

- [ ] `tools/godot/tmap.py revisar` (compilan todos los scripts · all scripts compile)
- [ ] La parte de la prueba que toca este cambio, con `tools/godot/tmap.py prueba --parte …`, termina «sin cortes»; el CI
      corre las tres en los dos idiomas · The part of the test this change touches ends "sin cortes"; the CI runs all
      three in both languages
- [ ] `tools/godot/tmap.py registros --errores` termina en «ningún nodo suelto sin liberar» · ends with "ningún nodo
      suelto sin liberar"
- [ ] `python3 tools/enciclopedia/validar.py`, si toqué la enciclopedia · if I touched the encyclopedia
- [ ] `python3 tools/traduccion/interfaz.py revisar`, si cambié textos de la interfaz · if I changed interface texts
- [ ] `python3 tools/traduccion/documentos.py`, si cambié la documentación (en los dos idiomas) · if I changed the
      documentation (in both languages)
- [ ] Capturas, si cambia algo que se ve · Screenshots, if something visible changes
- [ ] `ROADMAP.md` y `docs/es/versiones.md`, con sus pares en inglés, si termina algo de la hoja de ruta · and their
      English pairs, if it finishes something on the roadmap
