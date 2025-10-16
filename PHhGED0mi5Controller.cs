using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class PHhGED0mi5Controller : ControllerBase
    {
        private readonly ILogger<PHhGED0mi5Controller> _logger;

        public PHhGED0mi5Controller(ILogger<PHhGED0mi5Controller> logger)
        {
            _logger = logger;
        }

        // GET: api/phhged0mi5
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

        // GET: api/phhged0mi5/5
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

        // POST: api/phhged0mi5
        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            var result = new { 
                Message = "Data received successfully",
                ReceivedAt = DateTime.UtcNow,
                Data = data
            };
            return Ok(result);
        }

        // PUT: api/phhged0mi5/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }
            
            var result = new { 
                Message = $"Data updated for ID {id}",
                UpdatedAt = DateTime.UtcNow,
                Id = id,
                Data = data
            };
            return Ok(result);
        }

        // DELETE: api/phhged0mi5/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }
            
            var result = new { 
                Message = $"Resource with ID {id} has been deleted",
                DeletedAt = DateTime.UtcNow,
                Id = id
            };
            return Ok(result);
        }
    }
}