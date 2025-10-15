<?php

class Car {
    private $brand;
    private $model;
    private $isRunning;

    public function __construct($brand = 'Unknown', $model = 'Unknown') {
        $this->brand = $brand;
        $this->model = $model;
        $this->isRunning = false;
    }

    public function start() {
        if (!$this->isRunning) {
            $this->isRunning = true;
            echo "{$this->brand} {$this->model} has started.\n";
        } else {
            echo "{$this->brand} {$this->model} is already running.\n";
        }
    }

    public function stop() {
        if ($this->isRunning) {
            $this->isRunning = false;
            echo "{$this->brand} {$this->model} has stopped.\n";
        } else {
            echo "{$this->brand} {$this->model} is already stopped.\n";
        }
    }

    public function getStatus() {
        return $this->isRunning ? 'running' : 'stopped';
    }
}

?>