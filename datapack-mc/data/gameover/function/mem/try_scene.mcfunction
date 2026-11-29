# Macro: $(dim) $(x) $(y) $(z) $(xi) $(yi) $(zi). Monta la escena solo si el chunk ya está cargado.
$execute in $(dim) if loaded $(xi) $(yi) $(zi) positioned $(x) $(y) $(z) run function gameover:mem/scene with storage gameover:tmp mc.cur
