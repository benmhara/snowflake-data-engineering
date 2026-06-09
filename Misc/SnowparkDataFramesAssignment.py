# import what you need
import snowflake.snowpark as snowpark

# import col
#from snowflake.snowpark.functions import col

# make sure to define main when you’re working in a Python worksheet
def main(session: snowpark.Session): 

    # load your table as a dataframe
    df_table = session.table("TASTY_BYTES.RAW_POS.MENU")

    # execute the operations. (Remember, Snowpark DataFrames are evaluated lazily.)
    df_table.show()

    # return your table
    return df_table