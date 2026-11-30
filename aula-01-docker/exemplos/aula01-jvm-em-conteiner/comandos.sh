# Aula 1 - A JVM dentro do contêiner (nenhum JDK instalado na máquina!)

# 1) Duas versões de Java lado a lado
docker run -it --rm eclipse-temurin:17-jdk jshell
docker run -it --rm eclipse-temurin:21-jdk jshell

# Dentro do jshell, teste nas duas versões:
#   System.getProperty("java.version")
#   Thread.ofVirtual().start(() -> System.out.println("Thread virtual!")).join()
#   -> funciona no 21; no 17 dá erro "cannot find symbol"
#   /exit

# 2) A JVM respeita os limites do contêiner (cgroups)
docker run -it --rm --cpus=1 -m 256m eclipse-temurin:21-jdk jshell
#   Runtime.getRuntime().availableProcessors()
#   Runtime.getRuntime().maxMemory() / 1024 / 1024
# Compare com o mesmo comando SEM --cpus e -m.
