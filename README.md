# Design-1x16-demux-using-1x4-demux-using-Verilog-
🔹 Overview

A Demultiplexer (DEMUX) is a digital circuit that takes a single input and routes it to one of many outputs based on selection lines.
A 1x16 DEMUX has 1 input, 16 outputs, and 4 selection lines.

Instead of building it directly, it can be constructed using 1x4 DEMUX modules, which demonstrates hierarchical and modular design in digital logic.

🔹 Concept

A 1x4 DEMUX routes an input to one of 4 outputs using 2 select lines.

To design a 1x16 DEMUX, multiple 1x4 DEMUXes can be combined:

The first stage uses a 1x4 DEMUX to split the input into 4 lines, controlled by the upper 2 selection bits.

Each of these 4 outputs is then connected to a second stage of 1x4 DEMUXes, controlled by the lower 2 selection bits.

This cascaded structure produces 16 unique outputs.

🔹 Features

Implements a 1x16 DEMUX using smaller 1x4 DEMUXes.

Demonstrates hierarchical circuit design.

Parameterized and reusable in digital design projects.

🔹 Applications

Memory addressing and decoding

Data distribution in digital systems

Communication systems for signal routing

Control signal generation in processors

🔹 How It Works

The first DEMUX selects one of 4 groups based on the most significant 2 selection lines.

Each group is fed into another 1x4 DEMUX.

The least significant 2 selection lines determine which output within the group is activated.

This results in 1 input being routed to one of 16 outputs.
