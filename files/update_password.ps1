# Update the password for a user in a text file where the password is located 2 lines above the username.
$rutaArchivo = "C:\Users\alldi\Documents\Proyectos\PowerShell\files\user_pass.xml"
$usuarioBuscar = "`"Username`": `"CosmeFulanito`""
$nuevoPassword = "`t`"Password`": `"ContrasenaFalsa123`""
$maskedPassword = ""

# 1. Crear copia de seguridad automática
if (Test-Path -Path $rutaArchivo) {
    $fechaRuta = Get-Date -Format "yyyyMMdd_HHmmss"
    $archivoBackup = $rutaArchivo + "." + $fechaRuta + ".bak"
    Copy-Item -Path $rutaArchivo -Destination $archivoBackup -Force
    Write-Host "Copia de seguridad creada en: $archivoBackup" -ForegroundColor Cyan
} else {
    Write-Error "El archivo original no existe en la ruta especificada."
    exit
}

# Leer todo el contenido del archivo como un arreglo de líneas
$lineas = Get-Content -Path $rutaArchivo
$usuarioEncontrado = $false

# Recorrer el archivo línea por línea
for ($i = 0; $i -lt $lineas.Count; $i++) {
    # Validar si la línea actual coincide exactamente con el usuario
    if ($lineas[$i].Trim() -eq $usuarioBuscar) {
        # Calcular el índice de la línea que está 2 posiciones arriba
        $indicePassword = $i - 2
        #enmascarar el password
        $longitud = $nuevoPassword.Trim().Length
        
        # Extraer partes fijas
        $inicio = $nuevoPassword.Trim().Substring(1, 14)
        $fin = $nuevoPassword.Trim().Substring($longitud - 3, 3)
        
        # Calcular cuántos asteriscos van en el centro
        $asteriscos = "*" * ($longitud - $inicio.Length - $fin.Length -1)
        
        $maskedPassword = "`t`"Masked$inicio$asteriscos$fin"
        
        # Verificar que el índice sea válido (mayor o igual a cero)
        if ($indicePassword -ge 0) {
            $lineas[$indicePassword] = $nuevoPassword
            $lineas[$indicePassword-1] = $maskedPassword
            $usuarioEncontrado = $true
            Write-Host "Contraseña actualizada con éxito para el usuario '$usuarioBuscar'." -ForegroundColor Green
        } else {
            Write-Warning "Se encontró al usuario, pero no existen 2 líneas previas para modificar."
        }
        break # Detener la búsqueda tras encontrar al usuario
    }
}

# Guardar los cambios de vuelta en el archivo de texto
$lineas | Set-Content -Path $rutaArchivo

if ($usuarioEncontrado) {
    Write-Host "Actualización completada para el usuario '$usuarioBuscar'." -ForegroundColor Green
} else {
    Write-Warning "El usuario '$usuarioBuscar' no fue encontrado en el archivo."
}