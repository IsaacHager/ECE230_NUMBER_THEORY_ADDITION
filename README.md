# Lab 11 - Counters and Dividers

In this lab, we learned how to make clock dividers from two types of counters.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

We explored ways to divide a clock signal. The first way was a modulo divider. This used full adders to count in binary on each clock signal and would flop the critical bit only once the running sum was equal to half of the desired clock period. The other divider was a ripple counter. This one uses chained D-flipflops to divide the signal by 2 every time. Each successive flip flop only trigers when the previous one has ticked twice.

## Lab Questions

### 1 - Why does the Modulo Counter actually divide clocks by 2 * Count?
  The clock is measured with a full cycle, which is high to low, back to high. The Modulo Counter flips once every count cycle, so it must go through two clock cycles for a full clock cycle.

### 2 - Why does the ring counter's output go to all 1s on the first clock cycle?
  At the first clock pulse, the first T-flipflop switches to 1, which activates the clock pulse for the second T-flipflop, switching it to 1, and so on. This means that the ripple counter actually counts down from its max value and resets back to max. 

### 3 - What width of ring counter would you use to get to an output of ~1KHz?
  The ring counter dividese the frequency by two at every stage, so it would need log2(value) stages. The Basys3 clock runs at 100 MHz, so it would need to divide by 100,000. log2(100,000) is roughly 27, so ~27 stages would be needed.
