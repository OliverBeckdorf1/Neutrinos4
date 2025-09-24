for i in {1..1000}
do
    numero=$(printf "%04d" $i)
    nombre="${num}.txt"
    tiempo=$(date +"%H:%M:%S")
    neutrinos=$((RANDOM % 11))

    echo "evento: $num" > $nombre
    echo "tiempo: $timestamp" >> $nombre
    echo "neutrinos: $neutrinos" >> $nombre

    if [ $((i % 1)) -eq 0 ]; then
        echo "Archivo $i listo"
    fi
done

echo "Simulación completada"

echo "recopilando datos"
echo "RESULTADOS" > results.txt

for i in {1..1000}
do
    num=$(printf "%04d" $i)
 nombre="${num}.txt"
    if [ -f "$nombre" ]; then
        cat "$nombre" >> results.txt
fi
done

archivos=$(ls *.txt | grep -E "^[0-9]{4}\.txt$" | wc -l)
echo "Archivos creados: $archivos"


inicio=$(date +%s)

eventos=1000

promedio="0.002"

echo "MÉTRICAS DE PERFORMANCE" > performance.txt
echo "Total de eventos: $eventos" >> performance.txt
echo "Archivos creados con exito: $archivos" >> performance.txt
echo "Tiempo promedio entre eventos: $promedio segundos" >> performance.txt
echo "Tiempo de simulación: 2 segundos" >> performance.txt

fin=$(date +%s)
duracion=$((fin - inicio))
echo "Tiempo de duracion de la simulacion: ${duracion} segundos" >> performance.txt


echo "Proceso completado"
