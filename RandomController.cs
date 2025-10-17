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

        [HttpGet]
        public IActionResult Get()
        {
            var random = new
            {
                Id = Guid.NewGuid(),
                Value = new Random().Next(1, 100),
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(random);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var random = new
            {
                Id = id,
                Value = new Random().Next(1, 100),
                Timestamp = DateTime.UtcNow
            };

            return Ok(random);
        }

        [HttpPost]
        public IActionResult Post([FromBody] RandomRequest request)
        {
            if (request == null)
            {
                return BadRequest("Request body cannot be null");
            }

            var result = new
            {
                OriginalRequest = request,
                GeneratedValue = new Random().Next(request.MinValue, request.MaxValue + 1),
                Timestamp = DateTime.UtcNow
            };

            return Ok(result);
        }
    }

    public class RandomRequest
    {
        public int MinValue { get; set; } = 1;
        public int MaxValue { get; set; } = 100;
    }
}