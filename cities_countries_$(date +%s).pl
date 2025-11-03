% Hechos sobre ciudades y países

% Países
pais(espana).
pais(francia).
pais(italia).
pais(alemania).
pais(portugal).

% Ciudades
ciudad(madrid).
ciudad(barcelona).
ciudad(valencia).
ciudad(lisboa).
ciudad(porto).
ciudad(paris).
ciudad(marsella).
ciudad(roma).
ciudad(florencia).
ciudad(berlin).
ciudad(munich).

% Relación de pertenencia: ciudad(X, Y) significa que la ciudad X está en el país Y
ciudad_de(madrid, espana).
ciudad_de(barcelona, espana).
ciudad_de(valencia, espana).
ciudad_de(lisboa, portugal).
ciudad_de(porto, portugal).
ciudad_de(paris, francia).
ciudad_de(marsella, francia).
ciudad_de(roma, italia).
ciudad_de(florencia, italia).
ciudad_de(berlin, alemania).
ciudad_de(munich, alemania).

% Algunas características
capital(madrid, espana).
capital(paris, francia).
capital(roma, italia).
capital(berlin, alemania).
capital(lisboa, portugal).

% Población aproximada (en miles)
poblacion(madrid, 3200).
poblacion(barcelona, 1600).
poblacion(valencia, 800).
poblacion(lisboa, 500).
poblacion(porto, 240).
poblacion(paris, 2200).
poblacion(marsella, 870).
poblacion(roma, 2800).
poblacion(florencia, 380).
poblacion(berlin, 3700).
poblacion(munich, 1500).