using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;

namespace Workspace.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SlY2zmz0LtnyController : ControllerBase
    {
        private static readonly string[] SampleData = new[]
        {
            "Example 1", "Example 2", "Example 3", "Example 4", "Example 5"
        };

        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            return Ok(SampleData);
        }

        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            if (id < 0 || id >= SampleData.Length)
            {
                return NotFound();
            }
            
            return Ok(SampleData[id]);
        }

        [HttpPost]
        public ActionResult Post([FromBody] string value)
        {
            // In a real application, you would add the value to your data store
            return CreatedAtAction(nameof(Get), new { id = SampleData.Length }, value);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            if (id < 0 || id >= SampleData.Length)
            {
                return NotFound();
            }
            
            // In a real application, you would update the item in your data store
            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id < 0 || id >= SampleData.Length)
            {
                return NotFound();
            }
            
            // In a real application, you would remove the item from your data store
            return NoContent();
        }
    }
}