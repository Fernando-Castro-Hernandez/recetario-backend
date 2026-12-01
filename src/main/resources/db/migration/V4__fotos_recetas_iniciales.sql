-- V4: foto de cada receta inicial.
-- Las imágenes viven en el bucket público "recetas" de Supabase Storage,
-- nombradas con el id de la receta (1.jpg ... 13.jpg). Aquí solo se guarda su URL pública.
-- Solo toca las 13 recetas iniciales y solo si todavía no tienen foto.

UPDATE recetas
SET imagen_url = 'https://mgneboefhuttrbeysdun.supabase.co/storage/v1/object/public/recetas/'
                 || id_receta || '.jpg'
WHERE id_receta BETWEEN 1 AND 13
  AND imagen_url IS NULL;
