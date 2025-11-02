const { expect } = require('chai');
const { addNumbers, multiplyNumbers } = require('./mathUtils');

describe('Math Utility Functions', function() {
    describe('addNumbers', function() {
        it('should add two positive numbers correctly', function() {
            const result = addNumbers(2, 3);
            expect(result).to.equal(5);
        });

        it('should add two negative numbers correctly', function() {
            const result = addNumbers(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should add a positive and negative number correctly', function() {
            const result = addNumbers(5, -3);
            expect(result).to.equal(2);
        });

        it('should throw an error when first parameter is not a number', function() {
            expect(() => addNumbers('2', 3)).to.throw('Both parameters must be numbers');
        });

        it('should throw an error when second parameter is not a number', function() {
            expect(() => addNumbers(2, '3')).to.throw('Both parameters must be numbers');
        });
    });

    describe('multiplyNumbers', function() {
        it('should multiply two positive numbers correctly', function() {
            const result = multiplyNumbers(3, 4);
            expect(result).to.equal(12);
        });

        it('should multiply two negative numbers correctly', function() {
            const result = multiplyNumbers(-3, -4);
            expect(result).to.equal(12);
        });

        it('should multiply a positive and negative number correctly', function() {
            const result = multiplyNumbers(5, -3);
            expect(result).to.equal(-15);
        });

        it('should return 0 when multiplying by 0', function() {
            const result = multiplyNumbers(5, 0);
            expect(result).to.equal(0);
        });

        it('should throw an error when first parameter is not a number', function() {
            expect(() => multiplyNumbers('2', 3)).to.throw('Both parameters must be numbers');
        });

        it('should throw an error when second parameter is not a number', function() {
            expect(() => multiplyNumbers(2, '3')).to.throw('Both parameters must be numbers');
        });
    });
});