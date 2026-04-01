using System;
using System.Collections.Generic;

namespace ServiceDeskBackend.Models;

public partial class Customer
{
    public int CustomerId { get; set; }

    public string CompanyName { get; set; } = null!;

    public string ContactPerson { get; set; } = null!;

    public string ContactEmail { get; set; } = null!;

    public string? ContactPhone { get; set; }

    public virtual ICollection<Computer> Computers { get; set; } = new List<Computer>();
}
