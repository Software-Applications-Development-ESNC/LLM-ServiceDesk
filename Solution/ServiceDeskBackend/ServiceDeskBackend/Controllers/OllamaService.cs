using ServiceDeskBackend.DTO;

namespace ServiceDeskBackend.Controllers;

public class OllamaService
{
    private readonly HttpClient _httpClient;
    public OllamaService()
    {
        _httpClient = new HttpClient();
        _httpClient.BaseAddress = new Uri("http://localhost:11434");
    }

    public async Task<string> GenerateComputerReportAsync(string prompt)
    {
        var request = new OllamaGenerateRequest
        {
            Model = "llama3",
            Prompt = prompt,
            Stream = false
        };

        var response = await _httpClient.PostAsJsonAsync("/api/generate", request);

        if (!response.IsSuccessStatusCode)
        {
            var errorContent = await response.Content.ReadAsStringAsync();
            throw new Exception($"Error calling Ollama: {errorContent}");
        }

        var result = await response.Content.ReadFromJsonAsync<OllamaGenerateResponse>();

        return result?.Response ?? string.Empty;
    }
}