"""
Main module for liandan_ai package
"""
from transformers import AutoModelForCausalLM, AutoTokenizer
from peft import LoraConfig, get_peft_model
import torch
from datasets import load_dataset
from transformers import TrainingArguments, Trainer


def main():
    """Main function"""
    model_name = "/home/ubuntu/Llama-3.1-8B"  # example

    model = AutoModelForCausalLM.from_pretrained(
        model_name,
        load_in_4bit=True,
        device_map="auto"
    )

    dataset = load_dataset("json", data_files="train.jsonl")
    def tokenize(example):
        text = f"Instruction: {example['instruction']}\nAnswer: {example['output']}"
        return tokenizer(text, truncation=True, max_length=2048)

    tokenized = dataset.map(tokenize)


    tokenizer = AutoTokenizer.from_pretrained(model_name)

    lora_config = LoraConfig(
        r=16,
        lora_alpha=32,
        target_modules=["q_proj", "v_proj"],  # varies by model
        lora_dropout=0.1,
        task_type="CAUSAL_LM"
    )
    model = get_peft_model(model, lora_config)

    model.print_trainable_parameters()

    args = TrainingArguments(
        output_dir="./lora-output",
        per_device_train_batch_size=1,
        gradient_accumulation_steps=8,
        warmup_steps=50,
        max_steps=2000,
        learning_rate=2e-4,
        fp16=True,
        logging_steps=20,
        save_steps=200,
    )

    trainer = Trainer(
        model=model,
        args=args,
        train_dataset=tokenized["train"]
    )

    trainer.train()



if __name__ == "__main__":
    main()

