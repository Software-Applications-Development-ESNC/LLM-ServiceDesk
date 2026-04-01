using System;
using System.Collections.Generic;

namespace ServiceDeskBackend.Models;

public partial class Computer
{
    public int ComputerId { get; set; }

    public string SerialNumber { get; set; } = null!;

    public string? AssetTag { get; set; }

    public string Brand { get; set; } = null!;

    public string Model { get; set; } = null!;

    public DateOnly? PurchaseDate { get; set; }

    public int CustomerId { get; set; }

    public virtual Customer Customer { get; set; } = null!;

    public virtual ICollection<ServiceRequest> ServiceRequests { get; set; } = new List<ServiceRequest>();
}
