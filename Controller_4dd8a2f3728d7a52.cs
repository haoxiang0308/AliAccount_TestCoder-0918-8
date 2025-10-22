using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class Controller_4dd8a2f3728d7a52 : ControllerBase
    {
        private readonly ILogger<Controller_4dd8a2f3728d7a52> _logger;

        public Controller_4dd8a2f3728d7a52(ILogger<Controller_4dd8a2f3728d7a52> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = $"Random Item {new Random().Next(1000, 9999)}",
                Timestamp = DateTime.UtcNow 
            };
            
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }
            
            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}", 
                Value = new Random().NextDouble() 
            };
            
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            _logger.LogInformation("POST request received with data: {@Data}", data);
            
            // Simulate processing
            var result = new { 
                Success = true, 
                ProcessedAt = DateTime.UtcNow,
                OriginalData = data 
            };
            
            return Ok(result);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }
            
            _logger.LogInformation("PUT request received for ID {Id} with data: {@Data}", id, data);
            
            var result = new { 
                Id = id, 
                Updated = true, 
                ModifiedAt = DateTime.UtcNow,
                NewData = data
            };
            
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }
            
            _logger.LogInformation("DELETE request received for ID {Id}", id);
            
            var result = new { 
                Id = id, 
                Deleted = true, 
                DeletedAt = DateTime.UtcNow 
            };
            
            return Ok(result);
        }
    }
}