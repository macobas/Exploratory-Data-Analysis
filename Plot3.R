##Plot3: Energy sub metering vs time
#Leer datos
data<-read.table("household_power_consumption.txt",header=TRUE,sep=";",na.strings="?")
#Calcular tamano del dataset
object.size(data)
print(object.size(data),units="Mb")
#Seleccionar del dataset solo las fechas 1/2/2007 y 2/2007
data <- subset(data, Date == "1/2/2007" | Date == "2/2/2007")
#Convertir las variables Fecha y Hora a clases Fecha/Hora 
data$DateTime <- as.POSIXct(paste(data$Date, data$Time),format="%d/%m/%Y %H:%M:%S")
# Crear el PNG de ancho y altura de 480
png("plot3.png", width = 480, height = 480)
#Crear plot Energy sub metering vs time.Modifico etiqueta de eje x para que quede con dias
plot(data$DateTime, data$Sub_metering_1, type = "l", col = "black", xlab = "",
        ylab = "Energy sub metering",,xaxt="n")
lines(data$DateTime, data$Sub_metering_2, col = "red")
lines(data$DateTime, data$Sub_metering_3, col = "blue")
legend("topright", legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
            col = c("black", "red", "blue"), lty = 1)
# eje x con etiqueta en días
days <- seq(
        from = as.POSIXct("2007-02-01"),
        to   = as.POSIXct("2007-02-03"),
        by   = "day")

axis(1, at = days, labels = c("Thu","Fri","Sat"))

#cerrar dispositivo
dev.off()

