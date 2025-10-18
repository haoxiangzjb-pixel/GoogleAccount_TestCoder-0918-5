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

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            var randomData = new
            {
                Id = id,
                Name = $"Random Item {id}",
                Timestamp = DateTime.UtcNow
            };
            return Ok(randomData);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            // Process the data
            var result = new
            {
                Success = true,
                Message = "Data processed successfully",
                ReceivedAt = DateTime.UtcNow
            };
            return Ok(result);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            var result = new
            {
                Success = true,
                Message = $"Item {id} updated successfully",
                UpdatedAt = DateTime.UtcNow
            };
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            var result = new
            {
                Success = true,
                Message = $"Item {id} deleted successfully",
                DeletedAt = DateTime.UtcNow
            };
            return Ok(result);
        }
    }
}