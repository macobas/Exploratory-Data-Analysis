##Plot4: 
#Leer datos
data<-read.table("household_power_consumption.txt",header=TRUE,sep=";",na.strings="?")
#Calcular tamano del dataset
object.size(data)
print(object.size(data),units="Mb")
#Seleccionar del dataset solo las fechas 1/2/2007 y 2/2007
data <- subset(data, Date == "1/2/2007" | Date == "2/2/2007")
#Convertir las variables Fecha y Hora a clases Fecha/Hora 
data$DateTime <- as.POSIXct(paste(data$Date, data$Time),format="%d/%m/%Y %H:%M:%S")

#Creo una funcion para modificar la etiqueta del eje x para que quede con dias
eje_dias <- function() {
        days <- seq(
                from = as.POSIXct("2007-02-01"),
                to   = as.POSIXct("2007-02-03"),
                by   = "day"
        )
        axis(1, at = days, labels = c("Thu","Fri","Sat"))
}
# Crear el PNG de ancho y altura de 480 de los 4 plots
png("plot4.png", width = 480, height = 480)

par(mfrow=c(2,2))

plot(data$DateTime,as.numeric(data$Global_active_power),type="l",xlab="",
     ylab="Global Active Power",xaxt="n")
eje_dias()

plot(data$DateTime,data$Voltage,type="l",xlab="datetime",ylab="Voltage",,xaxt="n")
eje_dias()

plot(data$DateTime, data$Sub_metering_1, type = "l", col = "black", xlab = "",
     ylab = "Energy sub metering",,xaxt="n")
lines(data$DateTime, data$Sub_metering_2, col = "red")
lines(data$DateTime, data$Sub_metering_3, col = "blue")
legend("topright", legend = c("Sub_metering_1", "Sub_metering_2", "Sub_metering_3"),
       col = c("black", "red", "blue"), lty = 1)
eje_dias()

plot(data$DateTime,as.numeric(data$Global_reactive_power),type="l",xlab="datetime",
     ylab="Global_rective_power",xaxt="n")
eje_dias()


#cerrar dispositivo
dev.off()

