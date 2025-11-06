# Instrucciones para colocar tu modelo aquí

Esta carpeta debe contener los archivos de tu modelo entrenado en Teachable Machine:

## Archivos requeridos:
- `model.json` - Arquitectura del modelo
- `metadata.json` - Metadatos y etiquetas de clase
- `weights.bin` - Pesos del modelo (u otros archivos .bin)

## Cómo obtener estos archivos:

1. Ve a [Teachable Machine](https://teachablemachine.withgoogle.com/)
2. Entrena tu modelo de audio
3. Haz clic en "Export Model"
4. Selecciona "TensorFlow.js"
5. Descarga el archivo
6. Extrae los archivos aquí

## Estructura esperada:
```
my_model/
├── model.json
├── metadata.json
└── weights.bin (o archivos similares)
```

Una vez que coloques los archivos aquí, la aplicación podrá cargar tu modelo correctamente.