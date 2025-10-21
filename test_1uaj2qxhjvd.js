const { expect } = require('chai');
const { add, subtract, multiply, divide } = require('./math_functions');

describe('Math Functions', () => {
    describe('add function', () => {
        it('should add two positive numbers correctly', () => {
            expect(add(2, 3)).to.equal(5);
        });

        it('should add negative numbers correctly', () => {
            expect(add(-2, -3)).to.equal(-5);
        });

        it('should add positive and negative numbers correctly', () => {
            expect(add(5, -3)).to.equal(2);
        });
    });

    describe('subtract function', () => {
        it('should subtract two positive numbers correctly', () => {
            expect(subtract(5, 3)).to.equal(2);
        });

        it('should subtract negative numbers correctly', () => {
            expect(subtract(-2, -3)).to.equal(1);
        });

        it('should subtract with mixed signs correctly', () => {
            expect(subtract(5, -3)).to.equal(8);
        });
    });

    describe('multiply function', () => {
        it('should multiply two positive numbers correctly', () => {
            expect(multiply(3, 4)).to.equal(12);
        });

        it('should multiply negative numbers correctly', () => {
            expect(multiply(-3, 4)).to.equal(-12);
        });

        it('should multiply with zero correctly', () => {
            expect(multiply(5, 0)).to.equal(0);
        });
    });

    describe('divide function', () => {
        it('should divide two positive numbers correctly', () => {
            expect(divide(12, 3)).to.equal(4);
        });

        it('should divide negative numbers correctly', () => {
            expect(divide(-12, 3)).to.equal(-4);
        });

        it('should throw an error when dividing by zero', () => {
            expect(() => divide(10, 0)).to.throw('Division by zero is not allowed');
        });
    });
});