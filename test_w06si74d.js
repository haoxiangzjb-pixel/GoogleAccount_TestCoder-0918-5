const { expect } = require('chai');
const { add, multiply } = require('./math_operations');

describe('Math Operations', function() {
  describe('add function', function() {
    it('should add two positive numbers correctly', function() {
      const result = add(2, 3);
      expect(result).to.equal(5);
    });

    it('should add two negative numbers correctly', function() {
      const result = add(-2, -3);
      expect(result).to.equal(-5);
    });

    it('should add a positive and negative number correctly', function() {
      const result = add(5, -3);
      expect(result).to.equal(2);
    });

    it('should throw an error when first argument is not a number', function() {
      expect(() => add('2', 3)).to.throw('Both arguments must be numbers');
    });

    it('should throw an error when second argument is not a number', function() {
      expect(() => add(2, '3')).to.throw('Both arguments must be numbers');
    });
  });

  describe('multiply function', function() {
    it('should multiply two positive numbers correctly', function() {
      const result = multiply(3, 4);
      expect(result).to.equal(12);
    });

    it('should multiply two negative numbers correctly', function() {
      const result = multiply(-3, -4);
      expect(result).to.equal(12);
    });

    it('should multiply a positive and negative number correctly', function() {
      const result = multiply(5, -3);
      expect(result).to.equal(-15);
    });

    it('should throw an error when first argument is not a number', function() {
      expect(() => multiply('2', 3)).to.throw('Both arguments must be numbers');
    });

    it('should throw an error when second argument is not a number', function() {
      expect(() => multiply(2, '3')).to.throw('Both arguments must be numbers');
    });
  });
});