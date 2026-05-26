from flask import Flask, request, jsonify
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

@app.route('/calcular', methods=['POST'])
def calcular():
 data = request.get_json()
 
 # Validación rigurosa de presencia de parámetros
 if not data or 'num1' not in data or 'num2' not in data or 'operacion' not in data:
    return jsonify({'error': 'Faltan parámetros requeridos (num1, num2, operacion)'}), 400
 
 try:
    num1 = float(data['num1'])
    num2 = float(data['num2'])
    operacion = str(data['operacion']).lower()
 except (ValueError, TypeError):
    return jsonify({'error': 'Tipos de datos inválidos num1 y  num2 deben ser numéricos'}), 400
 # Lógica de procesamiento aritmético
 if operacion == 'suma':
    resultado = num1 + num2
 elif operacion == 'resta':
    resultado = num1 - num2
 elif operacion == 'multiplicacion':
    resultado = num1 * num2
 elif operacion == 'division':
    if num2 == 0:
        return jsonify({'error': 'No es posible dividir por cero'}), 400
    resultado = num1 / num2
 else:
    return jsonify({'error': f'Operación [{operacion}] no soportada'}), 400
 return jsonify({'resultado': resultado}), 200
if __name__ == '__main__':
 app.run(host='0.0.0.0', port=5000, debug=True)