using Dominio;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Negocio
{
    public class MateNegocio
    {
        public List<Mate> listar()
        {
            List<Mate> lista = new List<Mate>();
            AccesoDatos datos = new AccesoDatos();

            try
            {
                datos.setearConsulta("SELECT Id, Nombre, Material, Stock, Precio FROM Mates");
                datos.ejecutarLectura();

                while (datos.Lector.Read())
                {
                    Mate aux = new Mate();
                    aux.Id = (int)datos.Lector["Id"];
                    aux.Nombre = (string)datos.Lector["Nombre"];
                    // Validamos si es nulo porque en la BD permitimos nulos en Material
                    if (!(datos.Lector["Material"] is DBNull))
                        aux.Material = (string)datos.Lector["Material"];

                    aux.Stock = (int)datos.Lector["Stock"];
                    aux.Precio = (decimal)datos.Lector["Precio"];

                    lista.Add(aux);
                }

                return lista;
            }
            catch (System.Exception ex)
            {
                throw ex;
            }
            finally
            {
                datos.cerrarConexion();
            }
        }
    }
}
