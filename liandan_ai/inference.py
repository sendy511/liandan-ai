from transformers import AutoModelForCausalLM, AutoTokenizer
from peft import PeftModel
import torch

base_model_path = "/home/ubuntu/Llama-3.1-8B"
adapter_path = "/home/ubuntu/liandan-ai/lora-output/checkpoint-2000"

model = AutoModelForCausalLM.from_pretrained(
    base_model_path,
    load_in_4bit=True,          # or False if FP16
    device_map="auto"
)

tokenizer = AutoTokenizer.from_pretrained(base_model_path)

model = PeftModel.from_pretrained(model, adapter_path)
model.eval()

def generate_response(prompt):
    inputs = tokenizer(prompt, return_tensors="pt").to(model.device)
    outputs = model.generate(**inputs, max_new_tokens=100)
    return tokenizer.decode(outputs[0], skip_special_tokens=True)

if __name__ == "__main__":
    print("="*60)
    print("LoRA Model Inference - Interactive Testing")
    print("="*60)
    print("Type your prompt and press Enter to get a response.")
    print("Type 'quit', 'exit', or 'q' to stop.")
    print("="*60)
    print()
    
    while True:
        # Get user input
        prompt = input("\nPrompt: ").strip()
        
        # Check for exit command
        if prompt.lower() in ['quit', 'exit', 'q']:
            print("\nExiting inference mode. Goodbye!")
            break
        
        # Skip empty inputs
        if not prompt:
            print("Please enter a valid prompt.")
            continue
        
        # Generate and display response
        print("\nGenerating response...")
        response = generate_response(prompt)
        print(f"\nResponse:\n{response}")
        print("\n" + "-"*60)