# TechSpace
PLATAFORMA PARA APOIO E DESENVOLVIMENTO EM ANÁLISE E DESENVOLVIMENTO DE SISTEMAS


Professores(as), ou demais usuários, esses são os arquivos e lugares que DEVE-SE TROCAR O IP:

C:\xampp\htdocs\techspace_api\certificados\gerar_pdf_certificado.php:

LINHA 104:  "http://192.168.15.14/techspace_api/certificados/verificar_certificado.php";

=======================================================================================

C:\xampp\htdocs\techspace_api\certificados\listar_certificados.php:

LINHA 22:  'http://192.168.15.14/techspace_api/certificados/gerar_pdf_certificado.php?id_certificado=',

=======================================================================================

C:\xampp\htdocs\techspace_api\autenticacao\enviar_email_reset.php:

LINHA: 42:  $link = "http://192.168.15.14/techspace_api/autenticacao/reset.php?token=" . urlencode($token);

=======================================================================================

No AndroidStudio:
C:\Users\nome_do_usuario\AndroidStudioProjects\TechSpace\app\src\main\java\com\techspace\api\ApiClient.java

LINHA 9:    public static final String BASE_URL = "http://192.168.15.14/techspace_api/";
 
