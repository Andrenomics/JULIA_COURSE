#Tipos concretos vs tipos abstractos
abstract type Pointy{T} end
struct Point{T}<:Pointy{T}
    x::T
    y::T
end
function point(x::T, y::T) where T
    Point{T}(x, y)
end
# Versión 1: recibe dos valores sueltos
function point(x::T, y::T) where T
    Point{T}(x, y)
end

# Versión 2 (nuevo método): recibe un objeto Point completo
function point(p::Point)
    println("Coordenada X: ", p.x, ", Coordenada Y: ", p.y)
end

# Ahora sí funciona llamar funcion(objeto):
point(point1) # Ejecuta la Versión 2 porque le pasaste un Point

point1 = Point(1, 2)
point2 = Point(1.0, 2.0)
point3 = Point("hola", "mundo") 
point(point1.x, point1.y)

