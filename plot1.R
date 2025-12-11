##Plot1: Global active Power
#Leer datos
data<-read.table("household_power_consumption.txt",header=TRUE,sep=";",na.strings="?")
#Calcular tamano del dataset
object.size(data)
print(object.size(data),units="Mb")
#Seleccionar del dataset solo las fechas 1 y 2/2007
data <- subset(data, Date == "1/2/2007" | Date == "2/2/2007")
#Convertir las variables Fecha y Hora a clases Fecha/Hora 
data$DateTime <- strptime(paste(data$Date, data$Time), format = "%d/%m/%Y %H:%M:%S")
# Crear el PNG
png("plot1.png", width = 480, height = 480)
# Construir el histograma
hist(data$Global_active_power, col = "red", main = "Global Active Power",
         xlab = "Global Active Power (kilowatts)", ylab = "Frequency")
# Cerrar el dispositivo PNG
dev.off()
