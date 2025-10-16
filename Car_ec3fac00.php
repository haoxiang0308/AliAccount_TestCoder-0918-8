<?php

class Car {
    private $isRunning = false;
    private $brand;
    private $model;
    
    public function __construct($brand = 'Unknown', $model = 'Unknown') {
        $this->brand = $brand;
        $this->model = $model;
    }
    
    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "The {$this->brand} {$this->model} car is now running.\n";
            return true;
        } else {
            echo "The car is already running.\n";
            return false;
        }
    }
    
    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "The {$this->brand} {$this->model} car has stopped.\n";
            return true;
        } else {
            echo "The car is already stopped.\n";
            return false;
        }
    }
    
    public function isRunning() {
        return $this->isRunning;
    }
}

// Example usage:
// $myCar = new Car('Toyota', 'Camry');
// $myCar->start();