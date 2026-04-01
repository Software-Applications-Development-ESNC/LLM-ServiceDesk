using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using ServiceDeskBackend.DTO;
using ServiceDeskBackend.Models;
using System.Text;

namespace ServiceDeskBackend.Controllers;

[Route("api/[controller]")]
[ApiController]
public class ComputersController : ControllerBase
{
    private readonly OllamaService _ollamaService = new OllamaService();
    private readonly SupportDeskDbContext _context = new();
    

    [HttpGet("{serialNumber}/report")]
    public async Task<IActionResult> GetComputerReport(string serialNumber)
    {
        var computer = await 
            _context.Computers.Include(req => req.ServiceRequests).Include(cus => cus.Customer).Where(c => c.SerialNumber == serialNumber).SingleAsync();

        var prompt = BuildPrompt(computer);

        
        var report = await _ollamaService.GenerateComputerReportAsync(prompt);
        var reportResponse = new ComputerReportResponse
        {
            SerialNumber = computer.SerialNumber,
            Brand = computer.Brand,
            Model = computer.Model,
            CompanyName = computer.Customer.CompanyName,
            TotalRequests = computer.ServiceRequests.Count,
            Report = report
        };

        return Ok(reportResponse);


    }
    private string BuildPrompt(Computer computer)
    {
        var sb = new StringBuilder();
        sb.AppendLine("You are an IT support analyst assistant.");
        sb.AppendLine("Prepare a concise maintenance report for the following computer based on its service history:");
        sb.AppendLine("The report must include:");
        sb.AppendLine("1. General identification of the computer");
        sb.AppendLine("2. Summary of previous incidents");
        sb.AppendLine("3. Recurrent problems if any");
        sb.AppendLine("4. Current mainenance recommendations");
        sb.AppendLine("5. Overall risk level Low, Medium, High");
        sb.AppendLine();
        sb.AppendLine("Computer Information:");
        sb.AppendLine($"Serial Number: {computer.SerialNumber}");
        sb.AppendLine($"Brand: {computer.Brand}");
        sb.AppendLine($"Model: {computer.Model}");
        sb.AppendLine();
        if (computer.ServiceRequests != null && computer.ServiceRequests.Any())
        {
            sb.AppendLine("Service History:");
            foreach (var request in computer.ServiceRequests)
            {
                sb.AppendLine($"- Date: {request.RequestDate.ToShortDateString()}, Issue: {request.IssueDescription}, Resolution: {request.Resolution}");
            }
        }
        else
        {
            sb.AppendLine("No service history available.");
        }

        return sb.ToString();

    }
}
