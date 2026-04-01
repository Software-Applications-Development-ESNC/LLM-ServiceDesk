namespace ServiceDeskBackend.DTO;

public class ComputerReportResponse
{
    public string SerialNumber { get; set; } = string.Empty;
    public string Brand { get; set; } = string.Empty;   
    public string Model { get; set; } = string.Empty;   
    public string CompanyName { get; set; } = string.Empty;
    public int TotalRequests { get; set; }
    public string Report { get; set; } = string.Empty;

}
