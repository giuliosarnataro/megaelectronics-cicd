using Microsoft.Azure.Functions.Worker; // ZAMIAST WebJobs
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Extensions.Logging;
namespace MegaFunctions
{
public class OrderProcessor
    {
        private readonly ILogger<OrderProcessor> _logger;

        public OrderProcessor(ILogger<OrderProcessor> logger)
        {
            _logger = logger;
        }

        [Function("OrderProcessor")] // W nowym stylu jest [Function], a nie [FunctionName]
        public IActionResult Run(
            [HttpTrigger(AuthorizationLevel.Anonymous, "get", "post")] HttpRequest req)
        {
            string productName = req.Query["name"];
            _logger.LogInformation($"Odebrano zamówienie na: {productName}");

            return new OkObjectResult($"Sukces! Produkt {productName} przetworzony.");
        }
    }
}