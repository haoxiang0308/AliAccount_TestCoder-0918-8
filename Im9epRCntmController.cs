using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class Im9epRCntmController : ControllerBase
    {
        // Sample data for demonstration
        private static List<string> _items = new List<string> { "Item1", "Item2", "Item3" };

        // GET: api/Im9epRCntm
        [HttpGet]
        public ActionResult<IEnumerable<string>> GetItems()
        {
            return Ok(_items);
        }

        // GET: api/Im9epRCntm/5
        [HttpGet("{id}")]
        public ActionResult<string> GetItem(int id)
        {
            if (id < 0 || id >= _items.Count)
            {
                return NotFound();
            }

            return Ok(_items[id]);
        }

        // POST: api/Im9epRCntm
        [HttpPost]
        public ActionResult<string> CreateItem([FromBody] string item)
        {
            if (string.IsNullOrEmpty(item))
            {
                return BadRequest("Item cannot be null or empty");
            }

            _items.Add(item);
            return CreatedAtAction(nameof(GetItem), new { id = _items.Count - 1 }, item);
        }

        // PUT: api/Im9epRCntm/5
        [HttpPut("{id}")]
        public ActionResult UpdateItem(int id, [FromBody] string item)
        {
            if (id < 0 || id >= _items.Count)
            {
                return NotFound();
            }

            if (string.IsNullOrEmpty(item))
            {
                return BadRequest("Item cannot be null or empty");
            }

            _items[id] = item;
            return NoContent();
        }

        // DELETE: api/Im9epRCntm/5
        [HttpDelete("{id}")]
        public ActionResult DeleteItem(int id)
        {
            if (id < 0 || id >= _items.Count)
            {
                return NotFound();
            }

            _items.RemoveAt(id);
            return NoContent();
        }
    }
}