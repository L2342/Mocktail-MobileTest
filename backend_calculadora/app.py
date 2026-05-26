from flask import Flask, request, jsonify
from flask_cors import CORS

app = Flask(__name__)
CORS(app)

def _parse_operandos():
 data = request.get_json()

 if not data or 'num1' not in data or 'num2' not in data:
    return None, None, (jsonify({'error': 'Faltan parámetros requeridos (num1, num2)'}), 400)

 try:
    num1 = float(data['num1'])
    num2 = float(data['num2'])
 except (ValueError, TypeError):
    return None, None, (jsonify({'error': 'Tipos de datos inválidos num1 y num2 deben ser numéricos'}), 400)

 return num1, num2, None


@app.route('/calcular/suma', methods=['POST'])
def calcular_suma():
 num1, num2, error = _parse_operandos()
 if error:
    return error
 return jsonify({'resultado': num1 + num2}), 200


@app.route('/calcular/resta', methods=['POST'])
def calcular_resta():
 num1, num2, error = _parse_operandos()
 if error:
    return error
 return jsonify({'resultado': num1 - num2}), 200


@app.route('/calcular/multiplicacion', methods=['POST'])
def calcular_multiplicacion():
 num1, num2, error = _parse_operandos()
 if error:
    return error
 return jsonify({'resultado': num1 * num2}), 200


@app.route('/calcular/division', methods=['POST'])
def calcular_division():
 num1, num2, error = _parse_operandos()
 if error:
    return error

 if num2 == 0:
    return jsonify({'error': 'No es posible dividir por cero'}), 400

 return jsonify({'resultado': num1 / num2}), 200


if __name__ == '__main__':
 app.run(host='0.0.0.0', port=5000, debug=True)