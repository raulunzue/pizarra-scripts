-- Instalación de VMware vSphere 5.1 por componentes: parte II (SSO)
-- Publicado en El Blog de Negu (2012-11-06): https://www.maquinasvirtuales.eu/instalacion-de-vmware-vsphere-5-1-por-componentes-parte-ii-sso/
-- Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

USE MASTER
GO
CREATE DATABASE <strong>SSO02</strong> ON PRIMARY(
    NAME='RSA_DATA',
    FILENAME='<strong>C:SQLSSO02_DATA.mdf</strong>',
    SIZE=10MB,
    MAXSIZE=UNLIMITED,
    FILEGROWTH=10%),
FILEGROUP RSA_INDEX(
    NAME='RSA_INDEX',
    FILENAME='<strong>C:SQLSSO02_INDEX.ndf</strong>',
    SIZE=10MB,
    MAXSIZE=UNLIMITED,
    FILEGROWTH=10%)
LOG ON(
    NAME='SSO02_TRANSLOG',
    FILENAME='<strong>C:SQLSSO02_TRANSLOG.ldf</strong>',
    SIZE=10MB,
    MAXSIZE=UNLIMITED,
    FILEGROWTH=10% )
GO
-- Set recommended perform settings on the database
EXEC SP_DBOPTION '<strong>SSO02</strong>', 'autoshrink', true
GO
EXEC SP_DBOPTION '<strong>SSO02</strong>', 'trunc. log on chkpt.', true
GO
CHECKPOINT
GO
