using System.Diagnostics;
using Microsoft.AspNetCore.Mvc;
using WebApp.Models;
using System.Net.Http;

namespace WebApp.Controllers;

public class HomeController : Controller
{
    private readonly IHttpClientFactory _httpClientFactory;

    // Konstruktor - wstrzykujemy fabrykę klientów HTTP
    public HomeController(IHttpClientFactory httpClientFactory)
    {
        _httpClientFactory = httpClientFactory;
    }

    public IActionResult Index() => View();

    [HttpPost]
    public async Task<IActionResult> OrderProduct(string productName)
    {
        var client = _httpClientFactory.CreateClient();

        // UWAGA: Upewnij się, że port 7071 to ten, na którym startuje Twoja Function App!
        var functionUrl = $"{Environment.GetEnvironmentVariable("FunctionApp_BaseUrl")}/api/OrderProcessor?name={productName}";
        try 
        {
            // Wysyłamy prośbę do funkcji
            var response = await client.PostAsync(functionUrl, null);
            var content = await response.Content.ReadAsStringAsync();
            
            ViewBag.Status = content;
        }
        catch (Exception ex)
        {
            ViewBag.Status = "Błąd: Nie udało się połączyć z Function App. Czy ją uruchomiłeś?";
        }

        return View("Index");
    }
}
