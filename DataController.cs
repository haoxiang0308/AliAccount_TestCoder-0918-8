using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class DataController : ControllerBase
    {
        private readonly ILogger<DataController> _logger;

        public DataController(ILogger<DataController> logger)
        {
            _logger = logger;
        }

        // GET: api/data
        [HttpGet]
        public IActionResult Get()
        {
            var data = new { 
                Id = new Random().Next(1, 100), 
                Name = "Sample Data",
                Description = "This is a sample data object",
                Timestamp = DateTime.UtcNow 
            };
            
            return Ok(data);
        }

        // GET: api/data/5
        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var data = new { 
                Id = id, 
                Name = $"Data Item {id}",
                Description = $"Description for data item {id}",
                CreatedAt = DateTime.UtcNow 
            };
            
            return Ok(data);
        }

        // POST: api/data
        [HttpPost]
        public IActionResult Post([FromBody] dynamic data)
        {
            var response = new { 
                Message = "Data created successfully", 
                ReceivedAt = DateTime.UtcNow,
                Processed = true,
                NewId = new Random().Next(1, 1000)
            };
            
            return CreatedAtAction(nameof(GetById), new { id = new Random().Next(1, 100) }, response);
        }

        // PUT: api/data/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var response = new { 
                Message = $"Data with ID {id} updated successfully", 
                UpdatedAt = DateTime.UtcNow,
                Id = id
            };
            
            return Ok(response);
        }

        // DELETE: api/data/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var response = new { 
                Message = $"Data with ID {id} deleted successfully", 
                DeletedAt = DateTime.UtcNow,
                Id = id
            };
            
            return Ok(response);
        }
    }
}