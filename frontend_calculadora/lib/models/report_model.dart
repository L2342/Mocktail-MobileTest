class ReportModel {
  final String id;
  final String tipo;
  final String titulo;
  final String descripcion;
  final String ubicacion;
  final String fecha;
  final String categoria;
  final String imagenUrl;
  final String userId;
  final String userName;
  final String userPhone;

  ReportModel({
    required this.id,
    required this.tipo,
    required this.titulo,
    required this.descripcion,
    required this.ubicacion,
    required this.fecha,
    required this.categoria,
    required this.imagenUrl,
    required this.userId,
    required this.userName,
    required this.userPhone,
  });

  factory ReportModel.fromMap(String id, Map<String, dynamic> map) {
    return ReportModel(
      id: id,
      tipo: map['tipo'] ?? '',
      titulo: map['titulo'] ?? '',
      descripcion: map['descripcion'] ?? '',
      ubicacion: map['ubicacion'] ?? '',
      fecha: map['fecha'] ?? '',
      categoria: map['categoria'] ?? '',
      imagenUrl: map['imagenUrl'] ?? '',
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      userPhone: map['userPhone'] ?? '',
    );
  }
}
