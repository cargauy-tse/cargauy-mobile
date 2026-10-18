/// Route paths used with go_router.
abstract final class Routes {
  static const login = '/login';
  static const guias = '/guias';
  static const ajustes = '/ajustes';

  static String detalleGuia(String id) => '$guias/$id';
}
