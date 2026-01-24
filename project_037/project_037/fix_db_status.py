import mysql.connector
from utils import db_config

def fix_database():
    try:
        # Use the same config as the app
        # NOTE: If db_config is not available in utils, we might need to copy it from main or utils 
        # But allow me to check utils first or just use hardcoded if needed (based on previous files viewed)
        # Looking at utils.py from previous contexts, it imports mysql.connector but manages connection via db_cur context manager.
        # I'll use db_cur from utils if possible.
        
        from utils import db_cur
        
        print("Connecting to database...")
        with db_cur() as cursor:
            print("Updating 'cancelled_by_customer' to 'cancelled by customer'...")
            cursor.execute("""
                UPDATE reservations
                SET reservation_status = 'cancelled by customer'
                WHERE reservation_status = 'cancelled_by_customer'
            """)
            affected_rows = cursor.rowcount
            print(f"Updated {affected_rows} reservations.")
            
            # Also checking system cancellation just in case
            print("Updating 'system_cancellation' to 'system cancellation'...")
            cursor.execute("""
                UPDATE reservations
                SET reservation_status = 'system cancellation'
                WHERE reservation_status = 'system_cancellation'
            """)
            affected_rows_sys = cursor.rowcount
            print(f"Updated {affected_rows_sys} system cancellations.")
            
        print("Database update completed successfully!")
        
    except Exception as e:
        print(f"Error updating database: {e}")

if __name__ == "__main__":
    fix_database()
