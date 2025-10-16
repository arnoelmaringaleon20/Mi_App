// Modelo de datos simple para almacenar la informacion ingresada

class Usuario {
  final String id;          // id del documento (lo asigna firestore)
  final String usuario;     // nombre de usuario  
  final String password;    // contraseña

Usuario({required this.id, required this.usuario, required this.password});

// convierte un map (documento firestore) a un objeto Usuario
factory Usuario.fromMap(String id, Map<String, dynamic> data) {
  return Usuario(
    id: id,
    usuario: data['usuario'] as String? ?? '',
    password: data['password'] as String? ?? '',
  );
}

// convierte el usuario a un map para guardarlo en firestore
Map<String, dynamic> toMap() {
  return {
    'usuario': usuario,
    'password': password,
  };
}
}