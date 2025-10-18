const { expect } = require('chai');
const { add, multiply, isEven } = require('./math_operations');

// Mocha test suite for math operations
describe('Math Operations', function() {
    describe('add()', function() {
        it('should add two positive numbers correctly', function() {
            const result = add(2, 3);
            expect(result).to.equal(5);
        });

        it('should add negative numbers correctly', function() {
            const result = add(-2, -3);
            expect(result).to.equal(-5);
        });

        it('should add positive and negative numbers correctly', function() {
            const result = add(5, -3);
            expect(result).to.equal(2);
        });

        it('should handle zero correctly', function() {
            const result = add(0, 0);
            expect(result).to.equal(0);
        });
    });

    describe('multiply()', function() {
        it('should multiply two positive numbers correctly', function() {
            const result = multiply(3, 4);
            expect(result).to.equal(12);
        });

        it('should multiply negative numbers correctly', function() {
            const result = multiply(-3, 4);
            expect(result).to.equal(-12);
        });

        it('should multiply by zero correctly', function() {
            const result = multiply(5, 0);
            expect(result).to.equal(0);
        });
    });

    describe('isEven()', function() {
        it('should return true for even numbers', function() {
            expect(isEven(4)).to.be.true;
            expect(isEven(0)).to.be.true;
            expect(isEven(-2)).to.be.true;
        });

        it('should return false for odd numbers', function() {
            expect(isEven(3)).to.be.false;
            expect(isEven(-1)).to.be.false;
            expect(isEven(7)).to.be.false;
        });
    });
});