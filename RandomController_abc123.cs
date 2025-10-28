using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        // GET: api/random
        [HttpGet]
        public IActionResult Get()
        {
            var data = new
            {
                Message = "Hello from the Random Controller!",
                Timestamp = DateTime.UtcNow,
                RandomValue = new Random().Next(1, 100)
            };
            return Ok(data);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var data = new
            {
                Id = id,
                Name = $"Item {id}",
                Description = $"This is a randomly generated item with ID {id}"
            };
            return Ok(data);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            _logger.LogInformation("POST request received with data: {@Data}", value);
            return Ok(new { Message = "Data received successfully", ReceivedAt = DateTime.UtcNow });
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            _logger.LogInformation("PUT request received for ID {Id} with data: {@Data}", id, value);
            return Ok(new { Message = $"Item {id} updated successfully", UpdatedAt = DateTime.UtcNow });
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation("DELETE request received for ID {Id}", id);
            return Ok(new { Message = $"Item {id} deleted successfully", DeletedAt = DateTime.UtcNow });
        }
    }
}