
import mysql.connector
from mysql.connector import Error


def create_connection():
    try:
        connection = mysql.connector.connect(
            host="localhost",
            user="root",
            password="YOUR_MYSQL_PASSWORD",
            database="LittleLemonDB"
        )

        if connection.is_connected():
            print("Database connected successfully!")

        return connection

    except Error as error:
        print("Database connection failed:", error)
        return None


def get_max_quantity():
    connection = create_connection()

    if connection:
        cursor = connection.cursor()
        cursor.callproc("GetMaxQuantity")

        for result in cursor.stored_results():
            print("Maximum quantity:", result.fetchall())

        cursor.close()
        connection.close()


def add_booking(customer_id, booking_date, booking_slot,
                table_number, guests):

    connection = create_connection()

    if connection:
        cursor = connection.cursor()

        cursor.callproc(
            "ManageBooking",
            [booking_date, booking_slot, table_number,
             customer_id, guests]
        )

        for result in cursor.stored_results():
            print(result.fetchall())

        connection.commit()
        cursor.close()
        connection.close()


if __name__ == "__main__":
    get_max_quantity()
