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
            var randomData = new
            {
                Id = new Random().Next(1, 100),
                Name = "Random Item",
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(randomData);
        }

        // GET: api/random/5
        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            var randomData = new
            {
                Id = id,
                Name = $"Random Item {id}",
                Value = new Random().NextDouble()
            };

            return Ok(randomData);
        }

        // POST: api/random
        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            if (value == null)
            {
                return BadRequest("Value cannot be null");
            }

            return Ok(new { message = "Data received successfully", received = value });
        }

        // PUT: api/random/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            if (value == null)
            {
                return BadRequest("Value cannot be null");
            }

            return Ok(new { message = $"Item {id} updated successfully", received = value });
        }

        // DELETE: api/random/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("Invalid ID");
            }

            return Ok(new { message = $"Item {id} deleted successfully" });
        }
    }
}