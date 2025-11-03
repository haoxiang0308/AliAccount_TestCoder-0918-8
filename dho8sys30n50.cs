using System.IO;
using System.Threading.Tasks;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Azure.WebJobs;
using Microsoft.Azure.WebJobs.Extensions.Http;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Logging;
using Newtonsoft.Json;

namespace Company.Function
{
    public static class RandomHttpTriggerFunction
    {
        [FunctionName("RandomHttpTriggerFunction")]
        public static async Task<IActionResult> Run(
            [HttpTrigger(AuthorizationLevel.Function, "get", "post", "put", "delete", Route = null)] HttpRequest req,
            ILogger log)
        {
            log.LogInformation("Random C# HTTP trigger function processed a request.");

            string name = req.Query["name"];
            string action = req.Query["action"] ?? "default";

            string requestBody = await new StreamReader(req.Body).ReadToEndAsync();
            dynamic data = JsonConvert.DeserializeObject(requestBody);
            name = name ?? data?.name;

            string responseMessage = string.IsNullOrEmpty(name)
                ? $"This is a randomly named HTTP triggered function ({nameof(RandomHttpTriggerFunction)}). Action: {action}. Provide a name in query or body for personalized response."
                : $"Greetings, {name}! This randomly named function performed action: {action}";

            return new OkObjectResult(responseMessage);
        }
    }
}