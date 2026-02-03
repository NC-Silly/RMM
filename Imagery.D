import base64
import json
from pathlib import Path
from PIL import Image
from io import BytesIO

class ImageCodec:
    """Handle image encoding and decoding operations."""
    
    @staticmethod
    def encode_image(image_path: str) -> str:
        """Encode image file to base64 string."""
        with open(image_path, 'rb') as img_file:
            return base64.b64encode(img_file.read()).decode('utf-8')
    
    @staticmethod
    def decode_image(encoded_str: str, output_path: str) -> None:
        """Decode base64 string and save as image file."""
        image_data = base64.b64decode(encoded_str)
        with open(output_path, 'wb') as img_file:
            img_file.write(image_data)
    
    @staticmethod
    def save_encoded(image_path: str, json_output: str) -> None:
        """Save encoded image to JSON file."""
        encoded = ImageCodec.encode_image(image_path)
        data = {'encoded_image': encoded}
        with open(json_output, 'w') as f:
            json.dump(data, f)
    
    @staticmethod
    def load_and_decode(json_input: str, image_output: str) -> None:
        """Load encoded image from JSON and decode."""
        with open(json_input, 'r') as f:
            data = json.load(f)
        ImageCodec.decode_image(data['encoded_image'], image_output)

# Usage example
if __name__ == "__main__":
    codec = ImageCodec()
    codec.save_encoded('input_image.png', 'encoded.json')
    codec.load_and_decode('encoded.json', 'output_image.png')