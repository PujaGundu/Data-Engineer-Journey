import logging
import pandas as pd

logging.basicConfig(filename="week2/cleaner.log", level=logging.INFO, format="%(levelname)s: %(message)s")

class PandasCleaner:
    def __init__(self, input_path: str, output_path: str) -> None:
        self.input_path = input_path
        self.output_path = output_path

    def clean(self) -> pd.DataFrame:
        try:
            df = pd.read_csv(self.input_path)
        except FileNotFoundError:
            logging.error("Input file not found: %s", self.input_path)
            raise

        df["score"] = pd.to_numeric(df["score"], errors="coerce")
        clean_df = df[df["score"].between(0, 100)].copy()
        clean_df["passed"] = clean_df["score"] >= 60
        logging.info("Cleaned %s rows", len(clean_df))
        return clean_df

    def save(self, clean_df: pd.DataFrame) -> None:
        clean_df.to_csv(self.output_path, index=False)