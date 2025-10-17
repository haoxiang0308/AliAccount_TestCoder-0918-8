using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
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
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Value = Guid.NewGuid().ToString(),
                Timestamp = DateTime.UtcNow 
            };
            
            return Ok(randomValue);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomValue = new { 
                Id = id, 
                Value = $"Random value for ID {id}",
                Timestamp = DateTime.UtcNow 
            };
            
            return Ok(randomValue);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            var result = new { 
                Success = true, 
                Received = data,
                ProcessedAt = DateTime.UtcNow,
                RandomId = new Random().Next(1, 1000)
            };
            
            return Ok(result);
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var result = new { 
                Success = true, 
                Id = id,
                UpdatedData = data,
                UpdatedAt = DateTime.UtcNow
            };
            
            return Ok(result);
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var result = new { 
                Success = true, 
                DeletedId = id,
                DeletedAt = DateTime.UtcNow
            };
            
            return Ok(result);
        }
    }
}