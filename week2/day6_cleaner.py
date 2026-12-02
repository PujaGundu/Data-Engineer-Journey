from cleaner import PandasCleaner

cleaner = PandasCleaner("week2/messy_students.csv", "week2/module_cleaned_students.csv")
clean_df = cleaner.clean()
cleaner.save(clean_df)
print(clean_df)