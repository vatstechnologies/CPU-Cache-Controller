# Direct Mapped Cache Controller in Verilog

Author: Anurag Vats  
Type: Independent CPU Microarchitecture Project

## Overview

This project implements a simplified direct-mapped L1 cache controller in Verilog. The goal is to demonstrate microarchitecture concepts used in modern processors.

## Features

- Direct-mapped cache
- Tag comparison logic
- Valid bits
- Cache hit / miss detection
- Cache refill from memory
- FSM based cache controller

## Microarchitecture Concepts

- Finite State Machine (FSM)
- Address decoding
- Cache memory arrays
- Tag memory
- Pipeline thinking
- CPU memory hierarchy

## Modules

cache_memory.v – data array  
tag_memory.v – tag array and valid bits  
cache_controller.v – FSM logic  
top_cache.v – system integration  

## Testbench

cache_tb.v simulates CPU memory requests and cache behavior.

## Simulation

Tested using Icarus Verilog on EDA Playground.

Waveform output generated via VCD file.
