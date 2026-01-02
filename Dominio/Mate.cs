using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Dominio
{
    public class Mate
    {
        public int Id { get; set; }
        public string Nombre { get; set; }       // Ej: "Imperial", "Camionero"
        public string Material { get; set; }     // Ej: "Calabaza", "Algarrobo"
        public string Proveedor { get; set; }
        public int Stock { get; set; }           // Cantidad disponible
        public decimal Precio { get; set; }      // Precio de venta
        
    }
}
