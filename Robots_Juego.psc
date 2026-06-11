Algoritmo Robots_Juego
	
	Definir nombre1, nombre2, categoria1, categoria2 Como Cadena
	Definir energia1, energia2, fuerza1, fuerza2 Como Entero
	Definir velocidad1, velocidad2, iniciativa1, iniciativa2 Como Real
	Definir db1, db2, danoR1, danoR2 Como Real
	
	nombre1 <- "IronClad X"
	categoria1 <- "Pesado"
	energia1 <- 120
	fuerza1 <- 85
	velocidad1 <- 4.2
	
	nombre2 <- "SwiftBot Z"
	categoria2 <- "Ligero"
	energia2 <- 90
	fuerza2 <- 60
	velocidad2 <- 7.8
	
	Escribir "======================================"
	Escribir "        TORNEO DE ROBOTS"
	Escribir "======================================"
	
	Escribir ""
	Escribir "ROBOT 1: ", nombre1
	Escribir "Categoria: ", categoria1
	Escribir "Energia: ", energia1
	Escribir "Fuerza: ", fuerza1
	Escribir "Velocidad: ", velocidad1
	
	Escribir ""
	Escribir "ROBOT 2: ", nombre2
	Escribir "Categoria: ", categoria2
	Escribir "Energia: ", energia2
	Escribir "Fuerza: ", fuerza2
	Escribir "Velocidad: ", velocidad2
	
	iniciativa1 <- (fuerza1 * velocidad1) / 10
	iniciativa2 <- (fuerza2 * velocidad2) / 10
	
	Escribir ""
	Escribir "======================================"
	Escribir "        CALCULO DE INICIATIVA"
	Escribir "======================================"
	Escribir nombre1, ": ", iniciativa1
	Escribir nombre2, ": ", iniciativa2
	
	db1 <- fuerza1 * 0.75
	db2 <- fuerza2 * 0.75
	
	Escribir ""
	Escribir "======================================"
	Escribir "        CALCULO DE DAÑO BASE"
	Escribir "======================================"
	Escribir "Daño base de ", nombre1, ": ", db1
	Escribir "Daño base de ", nombre2, ": ", db2
	
	danoR1 <- db1
	danoR2 <- db2
	
	Si categoria2 = "Ligero" Entonces
		danoR1 <- danoR1 * 0.8
	FinSi
	
	Si categoria1 = "Ligero" Entonces
		danoR2 <- danoR2 * 0.8
	FinSi
	
	Escribir ""
	Escribir "======================================"
	Escribir "        COMBATE"
	Escribir "======================================"
	
	Si iniciativa1 > iniciativa2 Entonces
		
		Escribir nombre1, " ataca primero"
		
		energia2 <- energia2 - danoR1
		Escribir nombre2, " recibe ", danoR1, " de daño"
		Escribir "Energia actual de ", nombre2, ": ", energia2
		
		Escribir ""
		Escribir nombre2, " contraataca"
		
		energia1 <- energia1 - danoR2
		Escribir nombre1, " recibe ", danoR2, " de daño"
		Escribir "Energia actual de ", nombre1, ": ", energia1
		
	SiNo
		
		Si iniciativa2 > iniciativa1 Entonces
			
			Escribir nombre2, " ataca primero"
			
			energia1 <- energia1 - danoR2
			Escribir nombre1, " recibe ", danoR2, " de daño"
			Escribir "Energia actual de ", nombre1, ": ", energia1
			
			Escribir ""
			Escribir nombre1, " contraataca"
			
			energia2 <- energia2 - danoR1
			Escribir nombre2, " recibe ", danoR1, " de daño"
			Escribir "Energia actual de ", nombre2, ": ", energia2
			
		SiNo
			
			Escribir "Ambos robots tienen la misma iniciativa"
			Escribir "Los dos atacan al mismo tiempo"
			
			energia1 <- energia1 - danoR2
			energia2 <- energia2 - danoR1
			
			Escribir nombre1, " recibe ", danoR2, " de daño"
			Escribir nombre2, " recibe ", danoR1, " de daño"
			
		FinSi
		
	FinSi
	
	Escribir ""
	Escribir "======================================"
	Escribir "        RESULTADO FINAL"
	Escribir "======================================"
	
	Escribir "Energia final de ", nombre1, ": ", energia1
	Escribir "Energia final de ", nombre2, ": ", energia2
	
	Escribir ""
	
	Si energia1 > energia2 Entonces
		Escribir "Gana ", nombre1, " = Robot 1"
	SiNo
		Si energia2 > energia1 Entonces
			Escribir "Gana ", nombre2, " = Robot 2"
		SiNo
			Escribir "Combate sin ganador, hay empate"
		FinSi
	FinSi
	
FinAlgoritmo
