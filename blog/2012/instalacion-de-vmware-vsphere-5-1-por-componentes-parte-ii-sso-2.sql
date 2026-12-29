-- Instalación de VMware vSphere 5.1 por componentes: parte II (SSO)
-- Publicado en El Blog de Negu (2012-11-06): https://www.maquinasvirtuales.eu/instalacion-de-vmware-vsphere-5-1-por-componentes-parte-ii-sso/
-- Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

USE MASTER
GO
CREATE LOGIN <strong>SSO02_DBA</strong> WITH PASSWORD = '<strong>Password</strong>', DEFAULT_DATABASE = <strong>SSO02</strong>
GO
CREATE LOGIN <strong>SSO02_USER</strong> WITH PASSWORD = '<strong>Password</strong>', DEFAULT_DATABASE = <strong>SSO02</strong>
GO
USE <strong>SSO02</strong>
GO
ALTER AUTHORIZATION ON DATABASE::<strong>SSO02</strong> TO [<strong>SSO02_DBA</strong>]
GO
CREATE USER <strong>SSO02_USER</strong> FOR LOGIN [<strong>SSO02_USER</strong>]
GO
CHECKPOINT
GO
