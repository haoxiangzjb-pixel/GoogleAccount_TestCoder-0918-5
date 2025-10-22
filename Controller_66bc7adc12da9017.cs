using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class Controller_66bc7adc12da9017 : ControllerBase
    {
        private readonly Dictionary<int, SampleData> _dataStore = new Dictionary<int, SampleData>
        {
            { 1, new SampleData { Id = 1, Name = "Sample Item 1", Value = 100 } },
            { 2, new SampleData { Id = 2, Name = "Sample Item 2", Value = 200 } },
            { 3, new SampleData { Id = 3, Name = "Sample Item 3", Value = 300 } }
        };

        [HttpGet]
        public IEnumerable<SampleData> Get()
        {
            return _dataStore.Values;
        }

        [HttpGet("{id}")]
        public ActionResult<SampleData> Get(int id)
        {
            if (_dataStore.TryGetValue(id, out var item))
            {
                return item;
            }
            return NotFound();
        }

        [HttpPost]
        public ActionResult<SampleData> Post([FromBody] SampleData value)
        {
            if (value == null)
            {
                return BadRequest("Data is required");
            }

            var newId = _dataStore.Keys.Any() ? _dataStore.Keys.Max() + 1 : 1;
            value.Id = newId;
            _dataStore[newId] = value;
            
            return CreatedAtAction(nameof(Get), new { id = newId }, value);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] SampleData value)
        {
            if (value == null || id != value.Id)
            {
                return BadRequest("Invalid data");
            }

            if (!_dataStore.ContainsKey(id))
            {
                return NotFound();
            }

            _dataStore[id] = value;
            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (_dataStore.ContainsKey(id))
            {
                _dataStore.Remove(id);
                return NoContent();
            }
            return NotFound();
        }
    }

    public class SampleData
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public int Value { get; set; }
    }
}