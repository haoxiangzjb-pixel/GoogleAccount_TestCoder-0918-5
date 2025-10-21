using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet(Name = "GetRandomData")]
        public IEnumerable<string> Get()
        {
            return Summaries;
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id < 0 || id >= Summaries.Length)
            {
                return NotFound();
            }

            return Ok(Summaries[id]);
        }

        [HttpPost]
        public IActionResult Post([FromBody] string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }

            // In a real application, you would add the value to a database or collection
            _logger.LogInformation($"Received POST request with value: {value}");
            
            return CreatedAtAction(nameof(GetById), new { id = Summaries.Length }, value);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            if (id < 0 || id >= Summaries.Length)
            {
                return NotFound();
            }

            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }

            // In a real application, you would update the record in a database
            _logger.LogInformation($"Received PUT request for ID {id} with value: {value}");
            
            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id < 0 || id >= Summaries.Length)
            {
                return NotFound();
            }

            // In a real application, you would delete the record from a database
            _logger.LogInformation($"Received DELETE request for ID {id}");
            
            return NoContent();
        }
    }
}