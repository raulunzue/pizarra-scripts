-- Instalación de VMware vSphere 5.1 por componentes: parte IV (Preparar bbdd para vCenter)
-- Publicado en El Blog de Negu (2012-11-10): https://www.maquinasvirtuales.eu/instalacion-de-vmware-vsphere-5-1-por-componentes-parte-iv-preparar-bbdd-para-vcenter/
-- Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

USE [master] 
GO 

CREATE DATABASE [<strong>VCENTER02</strong>] ON PRIMARY 
(NAME = N'<strong>VCENTER02</strong>', FILENAME = N'<strong>C:\SQL\VCENTER02.mdf</strong>' , SIZE = 2000KB , FILEGROWTH = 10% ) 
LOG ON 
(NAME = N'<strong>VCENTE</strong>
