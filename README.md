# TechSpace
PLATAFORMA PARA APOIO E DESENVOLVIMENTO EM ANÁLISE E DESENVOLVIMENTO DE SISTEMAS

## Configuração de IP para execução do TechSpace

Para executar o TechSpace em outro computador ou ambiente de rede, é necessário configurar o endereço IP do servidor onde o XAMPP está instalado.

O endereço utilizado originalmente no desenvolvimento foi `192.168.15.14`. Esse endereço é específico da rede local utilizada durante o desenvolvimento e deverá ser substituído pelo IP correspondente ao ambiente de execução.
API PHP — XAMPP:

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
 

### Observações importantes

- O computador e o dispositivo Android devem conseguir acessar o servidor pela rede.
- O XAMPP deve estar em execução e o Apache precisa estar ativo.
- Em outro ambiente, o IP deverá ser identificado e configurado novamente.
- Caso o sistema seja hospedado em um servidor externo, as URLs deverão ser ajustadas para o domínio correspondente.
