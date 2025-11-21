# Number Theory: Addition

In this lab, you’ve learned about One Hot and Binary state machines and how to build them.

## Rubric

| Item | Description | Value |
| ---- | ----------- | ----- |
| Summary Answers | Your writings about what you learned in this lab. | 25% |
| Question 1 | Your answers to the question | 25% |
| Question 2 | Your answers to the question | 25% |
| Question 3 | Your answers to the question | 25% |

## Lab Questions

Summary: In this lab we learned two ways to code in state machines. The first method we did was the one-hot method, it used a D-flip for each state, and used the binary equations straight from the desgin to switch between the states. The second method was the binary state machine, which instead of a D-flip for each state, it has one for each selection bit instead, which reduced the amount of flip flops. However, the second method used more logic based off of the K-maps.

### Compare and contrast One Hot and Binary encodings

The One Hot encodings were very easy to implement because they were based off of the current state, which was very intuitive. The binary encodings, however, required a lot of logic to decide which state to enter based off of binary logic. 

### Which method did your team find easier, and why?

We found the one hot method to be easier, because the logic behind it was easier to visualize as it was more straight forward.

### In what conditions would you have to use one over the other? Think about resource utilization on the FPGA.

If you have a significant amount of states, it would be more optimal for hardware to use the binary method, as it would use less resources for the same function. The one-hot is more useful if there is less states, because its easier.

