# Sequential Circuits: Latches

In this lab, you’ve learned about edge sensitive circuits and explored some of the power therein.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

In this lab, we learned how to make a D Flip Flop that reacts to clock edges rather than high signals. We then used this logic to make a JK Flip Flop, that either toggles, resets, or holds state based on input. We then used this logic to make a t flip flop that toggles on every clock edge.

### What is different between edge and level sensitive circuits?

Level sensitive circuits react to the actual value of a bit, whereas edge sensitive circuits react to a change in signal, or the rising edge of the signal.

### Why is it important to declare initial state?

We need to declare an initial state because the circuit relies on the value in its memory, and before any input it would need an initial state in its memory to begin.

### What do edge sensitive circuits let us build?

They let us build pretty much anything in computer science, or really anything sensitive to a clock. This means we can design synchronous circuits that use the clock, and don't create unneccesary delay.
