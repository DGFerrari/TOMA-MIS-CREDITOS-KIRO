# Macro: $(dim) $(x) $(y) $(z) $(xi) $(yi) $(zi). Monta la escena cuando el chunk ya está cargado.
$execute in $(dim) if loaded $(xi) $(yi) $(zi) positioned $(x) $(y) $(z) run function gameover:roll/build_here
