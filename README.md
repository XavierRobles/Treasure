# Treasure <img width="60" height="60" alt="cofre" src="https://github.com/user-attachments/assets/397760bf-2181-40d5-b9db-a3e67a5f5c11" />

**Version:** 1.1.9\
**Author:** Waky  
**License:** GNU General Public License v3  
**Link:** <https://github.com/XavierRobles/treasure>

---

> ### 📢 Notice
>
> Treasure runs locally and does **not** modify game files or transmit data to external services. It reads local game chat, packets and memory needed for tracking. Party-chat reports are sent to the game server only when the user explicitly runs a reporting command.
>
> ---
>
> Treasure funciona localmente y **no** modifica archivos del juego ni transmite datos a servicios externos. Lee el chat, paquetes y memoria local necesarios para el seguimiento. Los reportes al chat de party solo se envían al servidor del juego cuando el usuario ejecuta explícitamente un comando de reporte.

---

## Combat Log

Treasure includes an optional Combat Log that is **off by default**. Open its per-character visual configurator with:

```text
/tr combat config
```

The interface includes a single enable switch, presets, per-group category filters, grouping controls, display details, semantic colors and a live preview. Quick commands are also available:

```text
/tr combat on|off
/tr combat status
/tr combat reset
```

When enabled, Treasure replaces the game's combat chat with condensed, easier-to-read lines while preserving the game's floating combat text. Repeated compatible results are grouped and summed by default in every preset. Messages it does not support keep the original game text, and non-combat chat and system messages are never touched. Filters can be configured independently for you, party members, alliance members, other players and enemies.

Turning the Combat Log off immediately restores the original game combat chat. Everything runs locally on your PC: no combat messages or settings are ever sent to the server.

## 📌 Changelog
### v1.1.9 (English)

- Fixed an error in the **Combat Log** that showed duplicate combat messages.

### v1.1.9 (Español)

- Corregido un error del **Combat Log** que mostraba mensajes de combate duplicados.

### v1.1.8 (English)

- Item names now appear in light green in the **Combat Log** when an item is prepared or used. You can change or turn off the color under **Colors → Item names**.
- The **Combat Log** now shows **prepares** when a player starts using an item. Improved pet name accuracy and fixed cases where the wrong target's combat message could be hidden.
- Improved performance in busy combat, during Limbus runs and when browsing saved sessions or resizing the window and its columns.
- Treasure now saves session updates that arrive in quick succession, so several drops close together are saved reliably.
- Limbus groups different spellings of **Ancient Beastcoin** under one name. Dynamis recognizes **Byne Bills** without counting other items with “bill” in the name as currency.

### v1.1.8 (Español)

- Los nombres de los objetos aparecen ahora en verde claro en el **Combat Log** al prepararlos o usarlos. Puedes cambiar o desactivar el color en **Colors → Item names**.
- El **Combat Log** muestra ahora **prepares** cuando un jugador empieza a usar un objeto. Mejorada la identificación de mascotas y corregidos casos en los que podía ocultarse el mensaje de combate de otro objetivo.
- Mejorado el rendimiento en combates con mucha actividad, durante las runs de Limbus y al consultar sesiones guardadas o cambiar el tamaño de la ventana y sus columnas.
- Treasure guarda ahora las actualizaciones de sesión que llegan muy seguidas, incluso cuando caen varios objetos en poco tiempo.
- Limbus agrupa las variantes del nombre de **Ancient Beastcoin** en una sola entrada. Dynamis reconoce los **Byne Bills** sin contar como moneda otros objetos que tengan «bill» en el nombre.

### v1.1.7 (English)

- Avatars now show the correct move when readying **Shining Ruby**, **Spring Water**, **Aerial Armor** and **Earthen Ward**.
- Wyvern breaths are now shown correctly when readied, including pets belonging to other players. For example, **Healing Breath** no longer appears as **Flame Breath**.
- Learning alerts now use a generic **Learned:** message, and the notification setting no longer refers specifically to Blue Magic.
- Dynamis currency now follows the game's order: **Tukuku, Ordelle, Byne**, including the currency summary, manual currency and split tables.

### v1.1.7 (Español)

- Los avatares muestran ahora el movimiento correcto al preparar **Shining Ruby**, **Spring Water**, **Aerial Armor** y **Earthen Ward**.
- Los breaths del wyvern se muestran ahora correctamente al prepararlos, también en las mascotas de otros jugadores. Por ejemplo, **Healing Breath** ya no aparece como **Flame Breath**.
- Los avisos de aprendizaje utilizan ahora el mensaje genérico **Learned:**, y la opción de notificaciones ya no hace referencia específica a Blue Magic.
- Las monedas de Dynamis siguen ahora el orden del juego: **Tukuku, Ordelle, Byne**, también en el resumen, la moneda manual y las tablas de reparto.

### v1.1.6 (English)

- **Weapon Bash** and **Shield Bash** are now displayed correctly instead of appearing as weapon skills.
- **Scavenge** now shows the total number of items found and uses the correct singular or plural item name.
- Improved the display of **Whispering Wind**, **Dream Shroud**, **Ecliptic Growl**, **Collaborator** and Limbus Armoury Crate recovery effects.

### v1.1.6 (Español)

- **Weapon Bash** y **Shield Bash** se muestran ahora correctamente en lugar de aparecer como weapon skills.
- **Scavenge** muestra ahora la cantidad total de objetos encontrados y utiliza correctamente el nombre singular o plural.
- Mejorada la visualización de **Whispering Wind**, **Dream Shroud**, **Ecliptic Growl**, **Collaborator** y los efectos de recuperación de los Armoury Crates de Limbus.

### v1.1.5 (English)

- Added optional text decoration for actors, actions, targets, gained effects and lost effects, with independent styles and delimiter colors.
- **Jump**, **High Jump** and **Super Jump** are now displayed correctly.
- **Holy Circle** and **Arcane Circle** are now displayed correctly for every affected party member.
- Status effects now clearly distinguish natural expiration (**wears off**) from active removal (**removed**).
- Improved support for uncommon combat results, including Wild Card, Goblin Dice, monster Provoke, Mug failures, status effects caused by spikes, guarded critical hits and several job abilities.
- Fixed an issue that prevented Cosmo-Cleanse and the Red, Black and White Cards from displaying their correct status in Limbus.
- Fixed Ancient Beastcoins being counted as equipment instead of Limbus currency.

### v1.1.5 (Español)

- Añadida decoración de texto opcional para actores, acciones, objetivos, efectos ganados y efectos perdidos, con estilos y colores de delimitador independientes.
- **Jump**, **High Jump** y **Super Jump** se muestran ahora correctamente.
- **Holy Circle** y **Arcane Circle** se muestran ahora correctamente para todos los miembros afectados.
- Los efectos de estado distinguen ahora claramente entre una expiración natural (**wears off**) y una eliminación activa (**removed**).
- Mejorado el soporte para resultados de combate poco comunes, incluidos Wild Card, Goblin Dice, Provoke de monstruos, fallos de Mug, estados causados por spikes, críticos bloqueados con Guard y varias job abilities.
- Corregido un error que impedía mostrar correctamente el estado de Cosmo-Cleanse y las Cards roja, negra y blanca en Limbus.
- Corregido un error que contabilizaba las Ancient Beastcoins como equipo en lugar de moneda de Limbus.

### v1.1.4 (English)

- Added the optional **Combat Log**, disabled by default and controlled with a single on/off switch. Turning it off immediately restores the original game combat chat.
- Added a clear visual configurator with presets and a live preview.
  - Every Combat Log option now has a hover explanation, including presets, filters, grouping, latency, details, colors and reset.
  - Filters can be adjusted separately for **You**, **Party**, **Alliance**, **Other players** and **Enemies**.
  - Each group has independent options for misses, defenses, damage dealt, damage received, actions, HP gained and status effects.
- Added a compact gear button beside Dynamis, Limbus and Weekly. It opens a shared Settings view with General, Dynamis, Limbus, Weekly and Combat Log sections without making the compact window taller.
- Reduced combat-chat clutter by combining repeated hits, multi-hit attacks and matching multi-target results into easier-to-read lines and totals.
- Preserved the game's floating combat text while replacing only the original combat lines shown in chat.
- Reduced the default grouping delay from 250 ms to 100 ms and made queued combat bursts process faster, while keeping the delay adjustable from the interface.
- Improved Combat Log performance and smoothness, reducing the work Treasure does each frame.
- Combat lines now identify players and enemies more reliably, and Central Apollyon Gunpod HP updates faster.
- Repeated identical actions are no longer mistaken for duplicates and dropped, and unsupported messages always keep the original game text.
- Added fully configurable combat colors:
  - Party positions **P1–P6** keep fixed colors for easier recognition.
  - Damage and HP loss use red, healing uses green, actions use bright yellow and critical hits use orange by default.
  - Every color category can be changed or disabled independently.
- Pets now inherit their owner's group, filters and party-position color, including pets belonging to Party and Alliance members.
- Magic Burst hits are now shown correctly in the Combat Log, even when several targets are hit at the same time.
- Added a **Blue Magic learn alert**: when you learn a new Blue Magic spell, Treasure announces the spell in chat and plays a sound.
  - New **Notifications** section in Settings with an on/off switch, an **Alert volume** slider (0–100%) and a **Test sound** button.
  - At 0% volume the chat message still appears but no sound is played.
- Weekly now includes a character selector beside the window title, without using extra vertical space.
  - It shows the logged-in character by default and can display another saved character's Eco-War, Highwind and quest progress.
  - Other characters are strictly read-only: recent triggers and manual controls remain attached to the logged-in character, and every reload returns the selector to Current.
- Combat Log processing and configuration remain entirely local; Treasure does not send combat messages or settings to the server.
- Dynamis Personal Steal and Limbus Pod Ejection tracking now use the original internal combat event in Full mode, so replacing the visible chat cannot interrupt their counters.
- Fixed the red ImGui error that appeared when opening Dynamis Management outside an active event.

### v1.1.4 (Español)

- Añadido el **Combat Log** opcional, desactivado por defecto y controlado mediante un único interruptor. Al desactivarlo se recupera inmediatamente el chat de combate original del juego.
- Añadido un configurador visual claro con presets y vista previa en directo.
  - Cada opción del Combat Log incluye ahora una explicación al pasar el ratón, incluidos presets, filtros, agrupación, latencia, detalles, colores y reset.
  - Los filtros pueden ajustarse por separado para **Tú**, **Party**, **Alianza**, **Otros jugadores** y **Enemigos**.
  - Cada grupo dispone de opciones independientes para fallos, defensas, daño causado, daño recibido, acciones, HP ganado y efectos de estado.
- Añadido un botón compacto con forma de rueda junto a Dynamis, Limbus y Weekly. Abre una vista común de Settings con secciones General, Dynamis, Limbus, Weekly y Combat Log sin aumentar la altura de la ventana compacta.
- Reducido el ruido del chat de combate agrupando golpes repetidos, ataques multigolpe y resultados iguales sobre varios objetivos en líneas y totales más fáciles de leer.
- Conservado el texto flotante de combate del juego, reemplazando únicamente las líneas originales mostradas en el chat.
- Reducido el retraso de agrupación predeterminado de 250 ms a 100 ms y acelerado el procesamiento de ráfagas de mensajes, manteniendo el tiempo ajustable desde la interfaz.
- Mejorado el rendimiento y la fluidez del Combat Log, reduciendo el trabajo que hace Treasure en cada frame.
- Las líneas de combate identifican ahora a jugadores y enemigos de forma más fiable, y la vida del Gunpod en Central Apollyon se actualiza más rápido.
- Las acciones idénticas repetidas ya no se confunden con duplicados ni se descartan, y los mensajes no soportados conservan siempre el texto original del juego.
- Añadidos colores de combate completamente configurables:
  - Las posiciones **P1–P6** mantienen colores fijos para reconocer rápidamente a cada miembro.
  - Por defecto, el daño y la pérdida de HP aparecen en rojo, la curación en verde, las acciones en amarillo intenso y los golpes críticos en naranja.
  - Cada categoría de color puede cambiarse o desactivarse de forma independiente.
- Los pets heredan ahora el grupo, los filtros y el color de posición de su dueño, incluidos los pets de miembros de Party y Alianza.
- Los golpes con Magic Burst se muestran ahora correctamente en el Combat Log, incluso cuando se golpea a varios objetivos a la vez.
- Añadida una **alerta de Blue Magic aprendida**: cuando aprendes un nuevo hechizo de Blue Magic, Treasure lo anuncia en el chat y reproduce un sonido.
  - Nueva sección **Notifications** en Settings con un interruptor de activación, un deslizador de **Alert volume** (0–100%) y un botón **Test sound**.
  - Con el volumen a 0% el mensaje del chat sigue apareciendo pero no se reproduce sonido.
- Weekly incluye ahora un selector de personaje junto al título de la ventana, sin ocupar espacio vertical adicional.
  - Muestra por defecto el personaje conectado y permite consultar el progreso de Eco-War, Highwind y misiones de otros personajes guardados.
  - Los demás personajes son estrictamente de solo lectura: los avisos recientes y controles manuales permanecen asociados al personaje conectado, y cada reload devuelve el selector a Current.
- El Combat Log y su configuración funcionan completamente en local; Treasure no envía mensajes de combate ni ajustes al servidor.
- Personal Steal de Dynamis y Pod Ejection de Limbus usan ahora el evento de combate interno original en modo Full, evitando que el reemplazo del chat visible interrumpa sus contadores.
- Corregido el error rojo de ImGui que aparecía al abrir Management de Dynamis fuera de un evento activo.

### v1.1.3 (English)

- Added compatibility with Ashita 4.3 and its ImGui 1.92 `BeginChild` signature while preserving the existing child-window layout and behavior.
- Reinforced Dynamis time detection and synchronization.
- Fixed an Eco-War regression that prevented valid NPC dialogue from reaching its tracker while keeping player-authored imitations rejected.

### v1.1.3 (Español)

- Añadida compatibilidad con Ashita 4.3 y la firma `BeginChild` de ImGui 1.92, conservando el diseño y comportamiento existente de las ventanas.
- Reforzada la detección y sincronización del tiempo de Dynamis.
- Corregida una regresión de Eco-War que impedía procesar diálogos válidos de NPC, manteniendo el rechazo de imitaciones escritas por jugadores.

### v1.1.2 (English)

- Hardened all event and weekly trackers against player-authored chat:
  - Dynamis and Limbus loot, lost-item, timer, route and gate signals now ignore say, shout, party, linkshell, emote and other player channels.
  - Eco-Warrior and Quests now accept only trusted game text.
  - Weekly dialogue buffers expire after four seconds and never combine different chat modes.
- Centralized chat normalization:
  - Timestamps, channel tags, control bytes and two-byte `0x1E`, `0x1F` and `0x7F` color sequences are stripped consistently.
  - Treasure Pool expiration-cache entries are removed when their items leave the pool.
- Reinforced **Highwind** detection:
  - Official combat-mode `defeats the Highwind` and `The Highwind falls to the ground` messages confirm the kill immediately.
  - Say and emote imitations are rejected.
  - The exact **3000 EXP + 3000 gil** pair remains an Airship-zone fallback when the server defeat line is missing.
- Added resilient persistence:
  - Sessions, character settings and weekly states are written atomically.
  - The previous valid file is retained as `.bak` and loaded automatically if the primary file is damaged.
  - Active state is force-saved when Treasure is unloaded or reloaded.
  - Active runs started before midnight can be recovered for up to 12 hours.
- Improved historical-session handling:
  - `/tr c`, `/tr cur`, `/tr currency` and `/tr who` report the selected saved session when no event is active.
  - Historical edits preserve the original filename and character owner.
  - Invalid historical filenames are rejected.
- Improved currency reporting:
  - Limbus reports now support **Ancient Beastcoin** totals and per-player results.
  - A new report replaces unsent lines from the previous report.
  - The party-chat queue is bounded to prevent stale output from accumulating indefinitely.
- Added pure Lua regression coverage for chat classification, atomic persistence, Highwind detection and session parsing.

### v1.1.2 (Español)

- Protegidos todos los eventos y trackers semanales frente a texto escrito por jugadores:
  - Las señales de loot, objetos perdidos, timer, rutas y gates de Dynamis y Limbus ignoran ahora say, shout, party, linkshell, emote y otros canales de jugador.
  - Eco-Warrior y Quests solo aceptan texto fiable generado por el juego.
  - Los buffers de diálogo semanal caducan tras cuatro segundos y nunca mezclan modos de chat distintos.
- Centralizada la normalización del chat:
  - Timestamps, etiquetas de canal, bytes de control y secuencias de color de dos bytes `0x1E`, `0x1F` y `0x7F` se eliminan de forma consistente.
  - Las entradas de expiración abandonadas se eliminan del caché del Treasure Pool.
- Reforzada la detección de **Highwind**:
  - Los mensajes oficiales de combate `defeats the Highwind` y `The Highwind falls to the ground` confirman la muerte inmediatamente.
  - Se rechazan imitaciones mediante say o emote.
  - La pareja exacta **3000 EXP + 3000 gil** se mantiene como respaldo en zonas Airship cuando falta el mensaje de derrota.
- Añadida persistencia resistente:
  - Las sesiones, ajustes de personaje y estados semanales se escriben de forma atómica.
  - El archivo válido anterior se conserva como `.bak` y se recupera automáticamente si el principal está dañado.
  - El estado activo se fuerza a guardar al descargar o recargar Treasure.
  - Las runs activas iniciadas antes de medianoche pueden recuperarse durante un máximo de 12 horas.
- Mejorada la gestión de sesiones históricas:
  - `/tr c`, `/tr cur`, `/tr currency` y `/tr who` reportan la sesión guardada seleccionada cuando no hay un evento activo.
  - Las ediciones históricas conservan el nombre de archivo y personaje propietario originales.
  - Se rechazan nombres de archivo históricos inválidos.
- Mejorados los reportes de moneda:
  - Los reportes de Limbus admiten totales y resultados por jugador de **Ancient Beastcoin**.
  - Un reporte nuevo reemplaza las líneas no enviadas del reporte anterior.
  - La cola de party tiene un límite para impedir la acumulación indefinida de mensajes antiguos.
- Añadidas regresiones Lua puras para clasificación de chat, persistencia atómica, detección de Highwind y parsing de sesiones.

### v1.1.1 (English)

- Refined **Eco-Warrior** status display after weekly reset and during active quests:
  - Completed cycles now reopen as **OPEN** after reset instead of staying visually marked as cycle done.
  - Once a nation is active, the other two show **LOCKED** instead of looking selectable.
  - **OPEN** now uses the available-state color consistently.
- Fixed the weekly **Quests** reset wiping in-progress quests: accepted, key-item-held and inventory-blocked quests now carry over the reset, which only lifts the turn-in lock on completed ones.
- Fixed **Secrets of Ovens Lost** (and any reward-on-handin quest) getting stuck on **Inventory full**: a quest flagged inventory-blocked now still completes when the held reward is granted after freeing a slot, even if the NPC doesn't repeat its hand-in dialogue.

### v1.1.1 (Español)

- Afinado el estado visual de **Eco-Warrior** tras el reset semanal y durante quests activas:
  - Los ciclos completados vuelven a mostrarse como **OPEN** tras el reset en vez de quedarse marcados visualmente como ciclo hecho.
  - Cuando una nación está activa, las otras dos muestran **LOCKED** en vez de parecer seleccionables.
  - **OPEN** usa ahora el color de disponible de forma consistente.
- Corregido el reset semanal de **Quests** que borraba el progreso: las quests aceptadas, con key item o bloqueadas por inventario ahora se conservan tras el reset, que solo libera el candado de entrega de las completadas.
- Corregido **Secrets of Ovens Lost** (y cualquier quest de recompensa al entregar) que se quedaba atascada en **Inventory full**: una quest marcada como bloqueada por inventario ahora se completa cuando se entrega la recompensa retenida tras liberar un hueco, aunque el NPC no repita su diálogo de entrega.

---

### v1.1.0 (English)

- Updated the **Quests** tracker so **Spice Gals**, **Uninvited Guests** and **Secrets of Ovens Lost** use their real start, key item, hand-in and reward signals:
  - **Uninvited Guests** is tracked as an access-permit quest: **Monarch Linn Patrol Permit** marks the Monarch Linn objective as ready, and completion is confirmed from Justinius' reward dialogue.
  - **Secrets of Ovens Lost** and **Spice Gals** are tracked as collect-and-deliver key item quests, using **Tavnazian cookbook** and **Rivernewort** respectively.
  - Shared rewards like **Page from Miratete's Memoirs** remain tied to the correct pending hand-in, avoiding false positives between quests.
- Added a **Next** column to the Quests table so each quest shows the correct current objective instead of sharing a generic key-item state.
- Added **Monarch Linn ENM** tracking:
  - Detects **Monarch Beard** from `Obtained key item: Monarch beard`.
  - Starts a real **5 Earth day** cooldown from the moment the key item is obtained.
  - Preserves the cooldown across weekly resets because ENM access is based on the key item timer, not the weekly quest reset.
  - Shows **Has KI**, **Has KI +1**, or the remaining cooldown depending on whether Monarch Beard is still held and whether the timer has expired.
- Refined the Quests UI with dynamic destination zones, compact `?` tooltips for next steps, and a clearer `done | active` summary.

### v1.1.0 (Español)

- Ajustado el tracker de **Quests** para que **Spice Gals**, **Uninvited Guests** y **Secrets of Ovens Lost** usen sus señales reales de inicio, key item, entrega y recompensa:
  - **Uninvited Guests** se trackea como quest de permiso/acceso: **Monarch Linn Patrol Permit** marca listo el objetivo de Monarch Linn, y la completación se confirma por el diálogo de recompensa de Justinius.
  - **Secrets of Ovens Lost** y **Spice Gals** se trackean como quests de obtener y entregar key item, usando **Tavnazian cookbook** y **Rivernewort** respectivamente.
  - Las recompensas compartidas como **Page from Miratete's Memoirs** siguen asociadas al hand-in pendiente correcto, evitando falsos positivos entre quests.
- Añadida columna **Next** a la tabla de Quests para mostrar el objetivo actual correcto de cada quest en vez de compartir un estado genérico de key item.
- Añadido tracking de **Monarch Linn ENM**:
  - Detecta **Monarch Beard** con `Obtained key item: Monarch beard`.
  - Inicia un cooldown real de **5 Earth days** desde el momento en que se obtiene el key item.
  - Mantiene el cooldown aunque haya reset semanal, porque el acceso al ENM depende del timer del key item y no del reset semanal de quests.
  - Muestra **Has KI**, **Has KI +1** o el cooldown restante según si Monarch Beard sigue en posesión del jugador y si el timer ya terminó.
- Afinada la UI de Quests con zonas de destino dinámicas, tooltips compactos con `?` para los siguientes pasos y resumen separado `done | active`.

---

### v1.0.9 (English)

- Added a new **Weekly** section to track weekly/twice-weekly content alongside Dynamis and Limbus.
- Added a third **Weekly** chip in compact mode next to **Dynamis** and **Limbus**.
- Added **Eco-Warrior** tracker:
  - Auto-detects accepted/active/completed quests for **San d'Oria / Windurst / Bastok** from in-game dialogue.
  - Detects phases automatically (accepted, field NPC started, NM ready, key item obtained, reward ready, completed, blocked).
  - Detects Eeko-Weeko cycle sync messages to keep the weekly cycle in line with the server state.
  - Weekly reset is computed on **Sunday 00:00 JST**; cycle progress is preserved across weekly resets.
  - Dynamic **Go to** column in the status table: shows the city NPC until the quest is accepted, the field NPC while the run is in progress, and the city NPC again once the reward is ready.
  - **Next** instruction shown prominently in color above the table, with explicit next-step text for every phase (e.g. *Accept ointment/level sync, then kill the NM*, *Kill the NM and touch ???*).
  - Trigger log messages include `Next: ...` so the recent triggers panel doubles as a step-by-step guide.
- Added **Highwind** weekly NM tracker:
  - Detects kills via the in-game defeat message combined with the local player's own XP gain within 5 seconds (double check, so spectating the kill from outside does not count).
  - Shows a live **alive / dead** icon next to the status panel.
  - Per-character weekly state with reset at **Sunday 00:00 JST**.
- Added a dedicated **Options** tab inside Weekly with all manual overrides (mark/undo, reset week/cycle/all, clear trigger log).
- Added new commands:
  - `/tr ew [show|set|done|undo|phase|reset week|reset cycle|reset all]` for Eco-Warrior.
  - `/tr hw [show|mark|undo|reset week|reset all]` for Highwind.
- Added a parallel **weekly router** and per-character storage under `weekly\ecowar.lua` and `weekly\highwind.lua`.
- Added a new **Quests** weekly tracker with auto-detection for **Spice Gals**, **Uninvited Guests** and **Secrets of Ovens Lost**:
  - Per-character state machine: *available → started → has key item → reward blocked (inventory full) → completed this week*.
  - Random-reward quests (Uninvited Guests) are confirmed by the NPC reward dialogue itself, not by a fixed obtained item.
  - Shared rewards like **Page from Miratete's Memoirs** are routed to the correct quest via a pending hand-in window, avoiding cross-quest false positives.
  - `Achievement Unlocked` is only used as a secondary trigger, never as the primary confirmation.
  - Weekly reset aligned with the rest of the Weekly trackers (**Sunday 00:00 JST**).
  - New **Quests** tab in full mode plus a `N/3 done` line in compact mode, with manual mark/undo/reset controls in the Options tab.
  - Per-character storage at `weekly\quests.lua`; the in-file catalog is open so adding new quests/missions/ENM requires no UI or router changes.
- Fixed **Eco-Warrior** reward detection: the tracker no longer marks a nation as completed when the NPC offers the reward but the player has full inventory or already owns the item. Completion now requires the real **Page from the Dragon Chronicles** + **Tale of the Wandering Heroes** drops to land.
- Fixed an ImGui tab-state issue where opening Limbus from compact and going back could leave the live treasure pool blank.

### v1.0.9 (Español)

- Añadida una nueva sección **Weekly** para llevar contenido semanal/dos veces por semana junto a Dynamis y Limbus.
- Añadido un tercer chip **Weekly** en modo compacto, junto a **Dynamis** y **Limbus**.
- Añadido tracker de **Eco-Warrior**:
  - Detecta automáticamente quest aceptada/activa/completada para **San d'Oria / Windurst / Bastok** a partir de los diálogos del juego.
  - Detecta fases automáticamente (aceptada, NPC de campo iniciado, NM listo, key item obtenido, recompensa lista, completada, bloqueada).
  - Detecta mensajes de Eeko-Weeko para sincronizar el ciclo semanal con el estado del servidor.
  - El reset semanal se calcula con **Domingo 00:00 JST**; el progreso del ciclo se mantiene entre resets.
  - Columna dinámica **Go to** en la tabla de estado: muestra el NPC de ciudad hasta aceptar la quest, el NPC de campo durante la run y vuelve al NPC de ciudad cuando la recompensa está lista.
  - Instrucción **Next** mostrada en color encima de la tabla, con el siguiente paso explícito por fase (p. ej. *Accept ointment/level sync, then kill the NM*, *Kill the NM and touch ???*).
  - Los mensajes del log de triggers incluyen `Next: ...` para que el panel de eventos recientes sirva también como guía paso a paso.
- Añadido tracker semanal de NM **Highwind**:
  - Detecta los kills combinando el mensaje de derrota del juego con la propia ganancia de XP del jugador local en menos de 5 segundos (doble check, para que verlo morir sin participar no cuente).
  - Muestra un icono **vivo / muerto** en vivo al lado del panel de estado.
  - Estado semanal por personaje con reset en **Domingo 00:00 JST**.
- Añadida una pestaña **Options** dentro de Weekly con todos los manual overrides (mark/undo, reset week/cycle/all, limpiar log de triggers).
- Añadidos nuevos comandos:
  - `/tr ew [show|set|done|undo|phase|reset week|reset cycle|reset all]` para Eco-Warrior.
  - `/tr hw [show|mark|undo|reset week|reset all]` para Highwind.
- Añadido un **weekly router** paralelo y almacenamiento por personaje en `weekly\ecowar.lua` y `weekly\highwind.lua`.
- Añadido un nuevo tracker semanal de **Quests** con detección automática para **Spice Gals**, **Uninvited Guests** y **Secrets of Ovens Lost**:
  - Máquina de estados por personaje: *available → started → has key item → reward blocked (inventario lleno) → completed this week*.
  - Las quests con recompensa aleatoria (Uninvited Guests) se confirman por el propio diálogo de entrega del NPC, no por un drop fijo.
  - Las recompensas compartidas como **Page from Miratete's Memoirs** se asignan a la quest correcta mediante una ventana de hand-in pendiente, evitando falsos positivos entre quests.
  - `Achievement Unlocked` solo se usa como trigger secundario, nunca como confirmación principal.
  - Reset semanal alineado con el resto de Weekly trackers (**Domingo 00:00 JST**).
  - Nueva pestaña **Quests** en modo full y resumen `N/3 done` en modo compacto, con controles manuales de mark/undo/reset en la pestaña Options.
  - Almacenamiento por personaje en `weekly\quests.lua`; el catálogo del propio archivo es abierto, por lo que añadir nuevas quests/misiones/ENM no requiere cambios en UI ni router.
- Corregida la detección de cierre de **Eco-Warrior**: ya no se marca una nación como completada cuando el NPC ofrece la recompensa pero el inventario está lleno o ya posees el ítem. La completación ahora exige que lleguen de verdad los drops **Page from the Dragon Chronicles** + **Tale of the Wandering Heroes**.
- Corregido un problema de estado de pestañas ImGui por el que entrar a Limbus desde compacto y volver podía dejar el pool en vivo en blanco.

---
### v1.0.8 (English)

- Fixed Limbus route detection so **NW / NE / SW / SE** are matched reliably from entry lines.
- Temenos route detection remains separated as **West / East / North** plus **Central 1-4**.
- Fixed route carry-over issues where the previous path could leak into a new run header/floor cap.
- Updated Limbus run lifecycle: after the run starts, it stays active until you leave **Apollyon/Temenos**.
- Limbus no longer auto-closes just because timer reached 0 while you are still inside Limbus.
- Improved Limbus reconnect behavior so a run can resume cleanly after a disconnect while still in-zone.
- Updated session naming:
  - **Dynamis** now saves without **Run 1** (one run per day/zone policy).
  - **Limbus** keeps **Run N** and includes route tags like **Apollyon-SW** / **Temenos-Central2**.
- Fixed live treasure-pool filtering outside events: opening Limbus view no longer hides normal pool items when returning.

### v1.0.8 (Español)

- Corregida la detección de rutas en Limbus para **NW / NE / SW / SE** al entrar.
- En Temenos la deteccion se mantiene separada como **West / East / North** y **Central 1-4**.
- Corregido el arrastre de ruta anterior que podía mostrar cabecera o tope de pisos equivocados.
- Ajustado el ciclo de run en Limbus: una vez empieza, se mantiene activo hasta salir de **Apollyon/Temenos**.
- Limbus ya no se cierra automáticamente solo porque el tiempo llegue a 0 si sigues dentro de la zona.
- Mejorada la reanudación tras desconexión en Limbus mientras sigas dentro del evento.
- Actualizado el nombre de sesiones:
  - **Dynamis** ahora guarda sin **Run 1** (política de una run por día/zona).
  - **Limbus** mantiene **Run N** y añade etiqueta de ruta como **Apollyon-SW** / **Temenos-Central2**.
- Corregido el filtro del pool vivo fuera de evento: entrar en la vista de Limbus ya no oculta ítems normales al volver.

### v1.0.7 (English)

- Added a new event: **Limbus**.
- Added a dedicated event router so Dynamis and Limbus keep separate runtime and UI logic.
- Added full **Limbus** support with its own session flow and zone detection (ID and zone-name fallback).
- Added Limbus timer parsing for start, extension, time-left sync, and end-of-run message handling.
- Added Limbus full tabs: **Coins**, **Items**, **Players**, **Key Items**, **Treasure**, **Management**, and **Settings**.
- Added **Key Items** status view in Limbus (Cosmo-Cleanse, Red Card, Black Card, White Card).
- Added Limbus **Management** split for coins with include/delivered tracking.
- Limbus split participants are now locked from the run start snapshot, so late joins do not count by default.
- Improved Limbus end behavior: run can stay active after timer end while pool items remain; it closes once pool is done or on zone out.
- Improved reconnect handling so active sessions are saved before character state reset and can resume cleanly.
- Updated compact header flow: **Dynamis** and **Limbus** buttons open full mode for that event, and **Back** always returns to compact mode.
- Improved compact header compatibility across different clients.
- Added a new **All** tab in Limbus to show merged totals (coins + items) and lost values in one table.
- Limbus run files are now created only when the run actually starts (run-start message), not when entering Apollyon/Temenos lobby.
- Added automatic **Run N** session naming for same-day repeats (Run 1, Run 2, ...), and event-filtered History lists.
- Added floor-transition tracking with packet confirmation, plus gate/vortex ready state updates tied to transitions.
- Added **Gate/Vortex** open detection for messages like **"The gate opens..."** and **"A vortex materializes..."**.
- Added default **Limbus chip colors** aligned with each chip type, used consistently in compact and full views.
- Added a Limbus **Gate/Vortex state icon** (open/closed) in the top status area.
- Refined compact Limbus status to focus on time, floor, and gate/vortex state while the run is active.
- Updated the interface style with rounded event buttons, improved compact header behavior, and refreshed event tabs for Limbus/Dynamis.
- Added separate selected-border settings for **Dynamis** and **Limbus** buttons.
- Event Buttons reset now affects only the current event settings.
- Fixed session-history scrolling so the list no longer jumps back to the top while browsing.
- Fixed full-view mouse-wheel scrolling so content keeps scrolling smoothly with a fixed **Back / X** header.
- Added Apollyon route profiles (**West / East / South West / South East / Central**) with floor caps per route and final objective tracking.
- Added Central Apollyon **Gunpod** tracking with live spawn count and active add HP status.
- Gunpod spawn detection now uses boss message parsing (**Pod Ejection**) plus entity fallback, with anti-duplicate protection.
- Gunpod cap is now dynamic, so if an extra add appears the tracker expands automatically (for example **6/6**).
- Added Gunpod HP percent display and configurable HP bar colors in Limbus settings.
- Improved compact auto-resize when the active Limbus header appears/disappears, keeping all content visible.
- Added boss-drop tooltips in Limbus live pool for Omega/Ultima items, showing the exact Homam/Nashira piece.
- Added icon support inside Limbus tooltips (job icons for AF items and gear icons for Omega/Ultima drops).
- Reorganized the icon library into a cleaner, scalable structure (`chips` and `elementals`) while preserving backward compatibility.
- Improved event separation: each event tab now shows only its own drops across Treasure, All, Coins, Items, Players, Lost, and Management.
- When opening the opposite event while inside another zone, the selected tab stays clean (no mixed drops).
- Back behavior improved: returning from full to compact now follows the active zone event again.
- Added new Global auto-hide settings so users can choose when Treasure hides:
  - Hide when game UI is hidden.
  - Hide on selected game menu groups (with per-group checkboxes).
- Refined currency classification so **Ancient Beastcoin** stays in Limbus currency, while **Gold Beastcoin** is treated as a regular item in Dynamis.
- Improved opposite-event behavior: while inside Dynamis/Limbus, your own event keeps showing the real live pool, and the opposite event stays clean.
- Reinforced event color isolation so each event always uses its own configured loot colors.
- Tightened Limbus coin detection to only Ancient Beastcoin variants (**Ancient / Anc. / Anct.**).

### v1.0.7 (Español)

- Añadido un nuevo evento: **Limbus**.
- Añadido un router de eventos para separar por completo la lógica y UI de Dynamis y Limbus.
- Añadido soporte completo para **Limbus** con flujo de sesión propio y detección de zona por ID y por nombre.
- Añadido parser de tiempo de Limbus para inicio, extensiones, sincronización por minutos restantes y fin real de run.
- Añadidas pestañas completas en Limbus: **Coins**, **Items**, **Players**, **Key Items**, **Treasure**, **Management** y **Settings**.
- Añadida vista de **Key Items** en Limbus (Cosmo-Cleanse, Red Card, Black Card y White Card).
- Añadida pestaña **Management** de Limbus para el split de coins con control de include/entregado.
- Los participantes del split de Limbus ahora se bloquean al inicio de run, para que las entradas tardías no cuenten por defecto.
- Mejorado el cierre de Limbus: tras terminar el tiempo, la sesión sigue viva mientras quede pool; se cierra al vaciar pool o salir de zona.
- Mejorado el manejo de reconexión guardando la sesión activa antes de resetear estado del personaje.
- Ajustado el flujo de cabecera en compacto: botones **Dynamis** y **Limbus** abren su menú en full, y **Back** siempre vuelve a compacto.
- Mejorada la compatibilidad de la cabecera compacta en distintos clientes.
- Añadida una nueva pestaña **All** en Limbus para ver en una sola tabla los totales combinados (coins + items) y perdidos.
- Los archivos de run de Limbus ahora se crean solo cuando la run empieza de verdad (mensaje de inicio), no al entrar al lobby de Apollyon/Temenos.
- Añadido nombrado automático de sesiones con **Run N** para repeticiones el mismo día (Run 1, Run 2, ...), y filtrado por evento en el historial.
- Añadido seguimiento de cambio de piso con confirmación por paquetes, junto al estado de gate/vortex ligado a esas transiciones.
- Añadida detección de apertura de **Gate/Vortex** para mensajes como **"The gate opens..."** y **"A vortex materializes..."**.
- Añadidos **colores por defecto de chips en Limbus** según su tipo, aplicados en modo compacto y full.
- Añadido un **icono de estado Gate/Vortex** (abierto/cerrado) en la zona de estado superior de Limbus.
- Ajustado el estado compacto de Limbus para centrarse en tiempo, piso y estado de gate/vortex mientras la run está activa.
- Actualizado el estilo de interfaz con botones de evento más redondeados, mejor cabecera en compacto y pestañas renovadas para Limbus/Dynamis.
- Añadidos ajustes separados de borde seleccionado para los botones de **Dynamis** y **Limbus**.
- El reset de Event Buttons ahora solo afecta a los ajustes del evento activo.
- Corregido el scroll del historial para que no vuelva arriba mientras recorres la lista.
- Corregido el scroll con rueda en vista full para que el contenido baje fluido y la cabecera **Back / X** quede fija.
- Añadidos perfiles de ruta de Apollyon (**West / East / South West / South East / Central**) con tope de pisos por ruta y objetivo final.
- Añadido seguimiento de **Gunpod** en Central Apollyon con contador de apariciones en vivo y estado de vida del add activo.
- La detección de aparición de Gunpod ahora usa mensaje del boss (**Pod Ejection**) más fallback por entidad, con protección anti-duplicado.
- El límite de Gunpod ahora es dinámico: si aparece un add extra, el contador se amplía automáticamente (por ejemplo **6/6**).
- Añadido porcentaje de vida en Gunpod y ajuste de colores de su barra en Settings de Limbus.
- Mejorado el autoajuste en compacto cuando aparece/desaparece la cabecera activa de Limbus para que no se corte el contenido.
- Añadidos tooltips de boss en el pool vivo de Limbus para drops de Omega/Ultima, mostrando la pieza exacta de Homam/Nashira.
- Añadido soporte de iconos dentro de los tooltips de Limbus (icono de job para AF e icono de equipo para drops de Omega/Ultima).
- Reestructurada la libreria de iconos con una estructura mas limpia y escalable (`chips` y `elementals`), manteniendo compatibilidad con versiones anteriores.
- Mejorada la separación por evento: cada pestaña ahora muestra solo drops de su propio evento en Treasure, All, Coins, Items, Players, Lost y Management.
- Al abrir el evento contrario dentro de otra zona, la vista se mantiene limpia y sin mezclar drops.
- Mejorado el comportamiento de Back: al volver de full a compacto, se recupera de nuevo el evento activo de la zona.
- Añadidas nuevas opciones globales de auto-ocultación para que el usuario decida cuándo esconder Treasure:
  - Ocultar cuando la UI del juego esta oculta.
  - Ocultar en grupos de menus seleccionados (con check por grupo).
- Ajustada la clasificacion de moneda para que **Ancient Beastcoin** siga como currency de Limbus y **Gold Beastcoin** se trate como item normal en Dynamis.
- Mejorado el comportamiento con evento opuesto: estando dentro de Dynamis/Limbus, tu propio evento sigue mostrando el pool real en vivo y el evento contrario queda limpio.
- Reforzada la separación de colores por evento para que cada uno use siempre sus ajustes propios.
- Ajustada la detección de moneda en Limbus para contar solo variantes de Ancient Beastcoin (**Ancient / Anc. / Anct.**).

---
### v1.0.6 (English)

- Fixed compact/full resizing so the window no longer grows for no reason when the pool is empty.
- Window size and column widths now stay exactly as the user left them.
- Improved per-character settings loading to keep layouts stable between characters.
- Added a **Personal Steal (THF)** block in the **Currency** tab, showing only your own steals.
- Personal Steal now shows attempts, success, failed, and success rate.
- Stolen currency now tracks single currency only (**Tukuku / Ordelle / Byne**).
- Improved live pool ordering to avoid items swapping positions while the timer updates.

- Fixed an issue where a false **"continues..."** message could appear when leaving Dynamis.
- Improved timer stability for the treasure-pool countdown, party report queue, and periodic updates.
- Improved saving behavior to reduce unnecessary disk writes while keeping critical saves on zone-out and timeout.
- Improved History list responsiveness by reducing repeated folder scans.
- Restored `/tr` fallback behavior so unknown subcommands toggle the UI.

### v1.0.6 (Español)

- Corregido el redimensionado entre modo compacto/completo para que la ventana no crezca sin motivo cuando el pool está vacío.
- El tamaño de ventana y los anchos de columna ahora se guardan exactamente como los deja el usuario.
- Mejorada la carga de ajustes por personaje para mantener el layout estable entre chars.
- Añadido el bloque **Personal Steal (THF)** en la pestaña **Currency**, mostrando solo los steals del jugador.
- Personal Steal muestra intentos, aciertos, fallos y porcentaje de éxito.
- La moneda robada solo cuenta moneda simple (**Tukuku / Ordelle / Byne**).
- Mejorado el orden del pool en vivo para evitar que los ítems cambien de posición mientras actualiza el tiempo.

- Corregido un problema por el que podia aparecer un mensaje falso de **"continues..."** al salir de Dynamis.
- Mejorada la estabilidad de los temporizadores del treasure-pool, la cola de reportes de party y las actualizaciones periodicas.
- Mejorado el sistema de guardado para reducir escrituras innecesarias a disco, manteniendo guardados criticos al salir de zona y en timeout.
- Mejorada la fluidez del historial evitando escaneos repetidos de la carpeta de sesiones.
- Restaurado el fallback de `/tr` para que los subcomandos desconocidos vuelvan a alternar la UI.

---

### v1.0.5 (English)

- Fixed an issue where the **Glass price** button could be hidden when the scrollbar appeared.
- Fixed an issue where lost items were assigned to a ghost user (**"To"**), incorrectly counting as an extra player.
- Fixed the **"All"** tab label duplication when an item was lost.
- Added an option to manually assign **extra currencies**, to compensate losses caused by re-entry or disconnects.
- Updated default event durations to match Dynamis formats:
  - **3h** (Cities)
  - **4h** (North)
  - **2h** (Dreams)
- Added an **event countdown timer** to show the remaining time.

### v1.0.5 (Español)

- Corregido un problema por el que el botón del **precio del Glass** podía quedar oculto al aparecer la barra de desplazamiento.
- Corregido un error por el que, al perderse un ítem, se asignaba a un usuario fantasma (**"To"**), contándose además como un jugador adicional.
- Corregida la duplicación del nombre de la pestaña **"All"** cuando se perdía un ítem.
- Añadida una opción para asignar **moneda extra** manualmente, para compensar pérdidas por reentrada o desconexión.
- Ajustadas las duraciones por defecto según Dynamis:
  - **3h** (Cities)
  - **4h** (North)
  - **2h** (Dreams)
- Añadida una **cuenta atrás** del evento para mostrar el tiempo restante.

---

### v1.0.4 (English)

- Introduced a **new time-based split system** for Dynamis currency distribution.
- Added **Start / End time controls** for the event, with automatic duration calculation.
- Split duration is now calculated in **minutes** and used as the base for all distributions.
- Added a configurable **Glass price field** (default: 1,000,000) that affects all split calculations.
- Each player can now have a **custom participation time**, allowing partial attendance.
- Currency and glass cost are **distributed proportionally to time played**.
- Added per-player management flags:
  - **Participated** (exclude helpers or late joins).
  - **Glass paid**.
  - **Currency delivered**.
- Added performance improvements:
  - Reduced redundant UI recalculations in compact mode.
  - Avoided unnecessary renders / table headers when a player has no relevant data.
  - Smoothed window resizing to prevent micro-jitter.
- Added advanced **currency reporting system** via `/tr` commands:
  - `/tr c`, `/tr cur`, `/tr currency` → report **total currency** to party chat.
  - `/tr who` → report **currency obtained per player**.
- Currency values are **automatically normalized**, converting all 100-value items into base units.
- Party chat output is **rate-limited and queued** to prevent failed messages or spam.
- Party chat reports now use **in-game icon tokens and visual separators** instead of plain text.
- Improved chat formatting for totals and per-player reports.
- Fixed UI behavior so **compact and full modes** maintain independent layouts.
- The names of **all Dynamis Dreamlands zones** are now displayed correctly.
- Improved participant detection to ensure **only players actually involved in the Dynamis run** are tracked for event management and splits.
- Historical session files are now shown **sorted by date**, newest first.
- **Backwards compatible** with session files created before this update.

---

### v1.0.4 (Español)

- Introducido un **nuevo sistema de reparto (split) basado en tiempo** para la moneda de Dynamis.
- Añadidos controles de **hora de inicio y fin** del evento, con cálculo automático de duración.
- La duración del evento se calcula en **minutos** y se usa como base para todos los repartos.
- Añadido un campo configurable de **precio del Glass** (por defecto: 1.000.000).
- Cada jugador puede tener ahora un **tiempo de participación personalizado**, permitiendo asistencias parciales.
- La moneda y el coste del glass se **reparten de forma proporcional al tiempo jugado**.
- Añadidas opciones de gestión por jugador:
  - **Participó** (para excluir helpers o gente que no cuenta).
  - **Glass pagado**.
  - **Moneda entregada**.
- Mejoras de rendimiento:
  - Menos recalculados redundantes del UI en modo compacto.
  - Se evitan renders/cabeceras/tablas innecesarias cuando un jugador no tiene datos relevantes.
  - Ajuste de altura más suave para evitar micro-“temblores” al redimensionar.
- Añadido un **sistema avanzado de reporte de moneda** mediante comandos `/tr`:
  - `/tr c`, `/tr cur`, `/tr currency` → muestra el **total de moneda** en party.
  - `/tr who` → muestra la **moneda obtenida por cada jugador**.
- Las monedas de valor 100 se **normalizan automáticamente** a su moneda base.
- El envío de mensajes al chat de party está **limitado y encolado** para evitar errores o spam.
- Los mensajes de moneda usan ahora **iconos y separadores gráficos del propio juego**.
- Formato del chat mejorado para totales y reportes por jugador.
- Corregido el comportamiento del UI para que los modos **compacto y completo** mantengan layouts independientes.
- El nombre de **todas las Dynamis Dreamlands** ahora se muestra correctamente.
- Detección de participantes reforzada para asegurar que **solo los jugadores realmente implicados en la run** se gestionan para el evento y el split.
- Los archivos históricos ahora se muestran **ordenados por fecha**, del más reciente al más antiguo.
- **Compatible con archivos de sesión anteriores** a esta actualización.


### v1.0.3 (English)

- Items in the treasure‑pool table are now sorted by **time left** (earliest → latest).  
  If two items have the same remaining time, they are ordered by slot number.  
- **Members are no longer added to the event when viewing past runs outside Dynamis.**

### v1.0.3 (Español)

- Los objetos de la tabla del treasure‑pool ahora se ordenan por **tiempo restante** (del que antes expira al que más dura).  
  Si dos ítems tienen el mismo tiempo, se ordenan por número de slot.  
- **Ya no se añaden miembros al evento al revisar runs pasadas fuera de Dynamis.**

### v1.0.2 (English)

- Fix: The addon now properly hides when any in‑game menu is opened (inventory, map, full‑log, etc.).

### v1.0.2 (Español)

- Corrección: El addon vuelve a ocultarse correctamente al abrir cualquier menú del juego (inventario, mapa, full‑log, etc.).

### v1.0.1 (English)

- Fixed a bug that prevented per‑character profiles from saving/loading correctly.  
- Default compact‑mode position adjusted to fit 1920 × 1080 screens.  
- Added early character‑change detection to reload the correct settings without relogging.

### v1.0.1 (Español)

- Corregido un bug que impedía guardar/cargar los perfiles por personaje.  
- Posición por defecto del modo compacto ajustada para resoluciones 1920 × 1080.  
- Se añadió detección temprana de cambio de personaje para recargar la configuración sin reloguear.

### v1.0.0 (English)

- Real‑time tracking of every drop in the Dynamis Treasure Pool.  
- Persistent sessions per zone/day: leave Dynamis, come back later, and your history is seamlessly restored.  
- Two UI modes (full and compact) rendered with ImGui.  
- Management tab to mark **glass paid**, **currency delivered**, and **member participation**.  
- Automatic party and alliance detection; names offered in drop‑down lists.  
- Slash command `/tr` to toggle the interface.  
- Customisable themes, colours, and column widths that persist between sessions.  
- Correct log messages when restoring or starting runs.  
- Safe cleanup on zone change, timeouts, and Ashita shutdown.

### v1.0.0 (Español)

- Registro en tiempo real de cada objeto que cae en el Treasure Pool de Dynamis.  
- Sesiones persistentes por zona y día: puedes salir, volver más tarde y seguir donde lo dejaste.  
- Dos modos de interfaz (completo y compacto) mediante ImGui.  
- Pestaña **Management** para marcar *glass paid*, *currency delivered* y la participación de cada jugador.  
- Detección automática de party y alianza; los nombres aparecen en listas desplegables.  
- Comando `/tr` para alternar la interfaz.  
- Temas, colores y anchos de columna personalizables que se guardan entre sesiones.  
- Mensajes de log correctos al restaurar o iniciar run.  
- Limpieza segura al cambiar de zona, superar timeouts o cerrar Ashita.

---

### Description (English)

**Treasure** is a lightweight Ashita addon for Final Fantasy XI that turns Dynamis loot tracking into a one‑window task.

During a run the addon:

- Monitors treasure‑pool packets and chat lines in real time.  
- Shows a sortable table with **Item**, **Winner**, **Lot**, and **Time Left**.  

The **Management** tab lets the run leader quickly record:

- Which players paid their glass fee.  
- Who has already received currency.  
- How long each member stayed in the run.

Everything is stored in a single session file per zone and date, ready for review in the built‑in history viewer.

---

#### Installation

1. **Copy the folder**

   Place the `Treasure` directory inside your Ashita `addons` folder, for example:


2. **Load the addon**

- **Automatic**  
  Add the line below to `scripts\default.txt` so Treasure loads on every launch:

  ```
  /addon load treasure
  ```

- **Manual**  
  Or type the same command in the Ashita chat box once you are in‑game:

  ```
  /addon load treasure
  ```
### Descripción (Español)

**Treasure** es un addon ligero para Ashita que simplifica la gestión del loot en Dynamis a una sola ventana.

Durante la run, el addon:

- Escucha en tiempo real los paquetes del Treasure‑Pool y las líneas del chat.  
- Muestra una tabla ordenable con **Objeto**, **Ganador**, **Lot** y **Tiempo restante**.  

La pestaña **Management** permite al líder de la run apuntar rápidamente:

- Qué jugadores pagaron su *glass*.  
- Quién recibió moneda.  
- Cuánto tiempo permaneció cada miembro en la run.

Todo se almacena en un único archivo de sesión por zona y fecha, listo para revisarse desde el visor de historial integrado.

---

#### Instalación

1. **Copia la carpeta**

   Coloca el directorio `Treasure` dentro de tu carpeta `addons` de Ashita, por ejemplo:


2. **Carga el addon**

- **Automático**  
  Añade la siguiente línea a `scripts\default.txt` para que Treasure se cargue cada vez que arranques el juego:

  ```
  /addon load treasure
  ```

- **Manual**  
  También puedes escribir el mismo comando en el chat de Ashita cuando estés dentro del juego:

  ```
  /addon load treasure
  ```
<table>
  <tr>
    <td><img src="https://github.com/user-attachments/assets/66bbff76-e547-4087-9adb-5eb6decc296c"  width="320" alt="Treasure compact"/></td>
    <td><img src="https://github.com/user-attachments/assets/24d38183-3daa-452f-8161-91b7b9fb1176"  width="320" alt="Treasure full 1"/></td>
    <td><img src="https://github.com/user-attachments/assets/00c1ca7a-7ce9-4b7c-b170-299f50c1941b"  width="320" alt="Treasure full 2"/></td>
  </tr>
  <tr>
    <td><img src="https://github.com/user-attachments/assets/1e2077d3-7c33-4504-b39d-2df503fd45e9"  width="320" alt="Management tab"/></td>
    <td><img src="https://github.com/user-attachments/assets/27d2c94f-a166-49d6-bcb2-2dbaa4f0efe0" width="320" alt="Treasure example"/></td>
</td>
    <td><img src="https://github.com/user-attachments/assets/0d0781e6-dc2a-45ca-9680-a28bf3f9c143"  width="320" alt="History viewer"/></td>
  </tr>
  <tr>
    <td><img src="https://github.com/user-attachments/assets/d10998b6-964d-4bf7-9afa-ce5f4b2448e8"  width="320" alt="Session banner"/></td>
    <td><img src="https://github.com/user-attachments/assets/4466ad0a-3dcd-48d1-873c-8197da9352b2"  width="320" alt="Glass paid check"/></td>
    <td><img src="https://github.com/user-attachments/assets/b815ae27-6f85-4026-a0b8-29a9f7b06ae8"  width="320" alt="Currency delivered check"/></td>
  </tr>
</table>
