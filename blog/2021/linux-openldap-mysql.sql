-- Linux: OpenLDAP + MySQL
-- Publicado en El Blog de Negu (2021-02-01): https://www.maquinasvirtuales.eu/linux-openldap-mysql/
-- Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

apt-get install phpmyadmin
-- Si nos da el error "mysqli_real_connect(): (HY000/1698): Access denied for user 'root'@'localhost'" debemos crear un superusuario nuevo para no usar root --
mysql -u root -p
SELECT user,plugin,host FROM mysql.user WHERE user = 'root';
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY 'enter_password_here'; -- Esto soluciona el error de login desde la web
FLUSH PRIVILEGES;
Exit
