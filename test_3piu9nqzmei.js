const { expect } = require('chai');
const { add, subtract, multiply } = require('./mathFunctions');

describe('Math Functions', function() {
    describe('add function', function() {
        it('should add two positive numbers correctly', function() {
            const result = add(2, 3);
            expect(result).to.equal(5);
        });

        it('should add negative and positive numbers correctly', function() {
            const result = add(-2, 3);
            expect(result).to.equal(1);
        });

        it('should handle zero correctly', function() {
            const result = add(0, 5);
            expect(result).to.equal(5);
        });
    });

    describe('subtract function', function() {
        it('should subtract two numbers correctly', function() {
            const result = subtract(5, 3);
            expect(result).to.equal(2);
        });

        it('should handle negative results', function() {
            const result = subtract(3, 5);
            expect(result).to.equal(-2);
        });

        it('should handle zero correctly', function() {
            const result = subtract(5, 5);
            expect(result).to.equal(0);
        });
    });

    describe('multiply function', function() {
        it('should multiply two positive numbers correctly', function() {
            const result = multiply(3, 4);
            expect(result).to.equal(12);
        });

        it('should handle multiplication by zero', function() {
            const result = multiply(5, 0);
            expect(result).to.equal(0);
        });

        it('should handle negative multiplication', function() {
            const result = multiply(-3, 4);
            expect(result).to.equal(-12);
        });
    });
});