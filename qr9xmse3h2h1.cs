using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class Qr9xmse3h2h1Controller : ControllerBase
    {
        private readonly ILogger<Qr9xmse3h2h1Controller> _logger;

        public Qr9xmse3h2h1Controller(ILogger<Qr9xmse3h2h1Controller> logger)
        {
            _logger = logger;
        }

        // GET: api/qr9xmse3h2h1
        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new
            {
                Id = Guid.NewGuid(),
                Value = new Random().Next(1, 100),
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(randomValue);
        }

        // GET: api/qr9xmse3h2h1/{id}
        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }
            
            var randomValue = new
            {
                Id = id,
                Value = new Random().Next(1, 100),
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(randomValue);
        }

        // POST: api/qr9xmse3h2h1
        [HttpPost]
        public IActionResult Post([FromBody] RandomRequest request)
        {
            if (request == null)
            {
                return BadRequest("Request body cannot be null");
            }

            var response = new
            {
                Id = Guid.NewGuid(),
                MinValue = request.MinValue,
                MaxValue = request.MaxValue,
                GeneratedValue = new Random().Next(request.MinValue, request.MaxValue + 1),
                Timestamp = DateTime.UtcNow
            };

            return Ok(response);
        }

        // PUT: api/qr9xmse3h2h1/{id}
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomRequest request)
        {
            if (request == null)
            {
                return BadRequest("Request body cannot be null");
            }

            var response = new
            {
                Id = id,
                MinValue = request.MinValue,
                MaxValue = request.MaxValue,
                GeneratedValue = new Random().Next(request.MinValue, request.MaxValue + 1),
                Timestamp = DateTime.UtcNow
            };

            return Ok(response);
        }

        // DELETE: api/qr9xmse3h2h1/{id}
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            return Ok(new { Message = $"Random item with ID {id} was deleted", Timestamp = DateTime.UtcNow });
        }
    }

    public class RandomRequest
    {
        public int MinValue { get; set; } = 1;
        public int MaxValue { get; set; } = 100;
    }
}