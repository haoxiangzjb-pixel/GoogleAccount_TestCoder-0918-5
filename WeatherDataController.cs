using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class WeatherDataController : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        // GET: api/weatherdata
        [HttpGet]
        public IEnumerable<WeatherForecast> Get()
        {
            var rng = new Random();
            return Enumerable.Range(1, 5).Select(index => new WeatherForecast
            {
                Date = DateTime.Now.AddDays(index),
                TemperatureC = rng.Next(-20, 55),
                Summary = Summaries[rng.Next(Summaries.Length)]
            })
            .ToArray();
        }

        // GET: api/weatherdata/5
        [HttpGet("{id}")]
        public WeatherForecast Get(int id)
        {
            var rng = new Random();
            return new WeatherForecast
            {
                Date = DateTime.Now.AddDays(id),
                TemperatureC = rng.Next(-20, 55),
                Summary = Summaries[rng.Next(Summaries.Length)]
            };
        }

        // POST: api/weatherdata
        [HttpPost]
        public IActionResult Post([FromBody] WeatherForecast value)
        {
            if (value == null)
            {
                return BadRequest("Weather forecast data is required");
            }
            
            return Ok(new { message = "Weather forecast created successfully", data = value });
        }

        // PUT: api/weatherdata/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] WeatherForecast value)
        {
            if (value == null)
            {
                return BadRequest("Weather forecast data is required");
            }
            
            return Ok(new { message = $"Weather forecast {id} updated successfully", data = value });
        }

        // DELETE: api/weatherdata/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            return Ok(new { message = $"Weather forecast {id} deleted successfully" });
        }
    }

    public class WeatherForecast
    {
        public DateTime Date { get; set; }
        public int TemperatureC { get; set; }
        public int TemperatureF => 32 + (int)(TemperatureC / 0.5556);
        public string Summary { get; set; }
    }
}