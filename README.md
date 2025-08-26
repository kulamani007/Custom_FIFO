# FIFO Buffer with Counter Integration

## 📌 Overview
This project demonstrates the design and implementation of a **FIFO (First-In First-Out) buffer** integrated with a **counter** in Verilog.  
The main objective was to explore how a counter can be used alongside FIFO operations (read/write) to track buffer status and generate control signals such as **full**, **empty**, and **almost full** flags.

---

## ⚡ Key Features
- **Synchronous FIFO design**: All operations are driven by the system clock.  
- **Counter-driven status flags**:
  - `full` → Raised when FIFO is completely filled.
  - `empty` → Raised when FIFO has no data.
  - `almost_full` (optional) → Raised when FIFO reaches threshold.  
- **Conditional checks** before every read/write operation using the counter.  
- Supports **parameterized depth and width** for easy scalability.  

---

## 🏗️ Implementation Details
1. **FIFO Memory Array**  
   - Implemented as a register array.  
   - Data written sequentially and read in order of arrival.  

2. **Counter Integration**  
   - A counter increments on every valid write.  
   - Decrements on every valid read.  
   - Provides the **current occupancy** of the FIFO.  

3. **Flag Generation**  
   - `empty` flag → Raised when counter = 0.  
   - `full` flag → Raised when counter = FIFO_DEPTH.  
   - Flags are updated **synchronously with the clock**.  

---

## 🔑 Core Logic (Conceptual)
```verilog
always @(posedge clk or posedge reset) begin
    if (reset) begin
        count <= 0;
        full  <= 0;
        empty <= 1;
    end else begin
        case ({write_en, read_en})
            2'b10: if (!full)  count <= count + 1; // Write
            2'b01: if (!empty) count <= count - 1; // Read
        endcase
        
        full  <= (count == DEPTH);
        empty <= (count == 0);
    end
end
