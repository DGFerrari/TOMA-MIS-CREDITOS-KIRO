# Macro: $(mtitle) $(body) $(buttons)  (construidos en death/collect)
#  body    = cabeza + estadísticas + mosaico de iconos por apartado (Historia, Nether, End, Aventura, Agricultura)
#  buttons = filas por apartado: icono · logro · quién · cuándo (descripción al pasar el ratón)
# ESC o el botón de abajo = reaparecer.
$dialog show @a[tag=go.aud] {type:"minecraft:multi_action",title:$(mtitle),external_title:{text:"Resumen de la partida"},can_close_with_escape:true,pause:false,after_action:"none",columns:1,body:$(body),actions:$(buttons),exit_action:{label:{text:"⟳  REAPARECER",color:"green",bold:true},tooltip:{text:"Volver al overworld",color:"gray"},width:200,action:{type:"minecraft:run_command",command:"trigger go.respawn"}}}
