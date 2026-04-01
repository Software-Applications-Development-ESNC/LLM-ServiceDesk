using System;
using System.Collections.Generic;

namespace ServiceDeskBackend.Models;

public partial class ServiceRequest
{
    public int ServiceRequestId { get; set; }

    public int ComputerId { get; set; }

    public DateTime RequestDate { get; set; }

    public string IssueTitle { get; set; } = null!;

    public string IssueDescription { get; set; } = null!;

    public string? Diagnosis { get; set; }

    public string? Resolution { get; set; }

    public string TechnicianName { get; set; } = null!;

    public string Status { get; set; } = null!;

    public virtual Computer Computer { get; set; } = null!;
}
