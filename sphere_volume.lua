-- Función para calcular el volumen de una esfera
function sphere_volume(radius)
    if radius < 0 then
        error("El radio no puede ser negativo")
    end
    local pi = math.pi
    local volume = (4/3) * pi * (radius ^ 3)
    return volume
end

-- Ejemplo de uso
print("Volumen de esfera con radio 5: " .. sphere_volume(5))
print("Volumen de esfera con radio 3: " .. sphere_volume(3))
print("Volumen de esfera con radio 1: " .. sphere_volume(1))