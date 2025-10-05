using System.Data;
using System.Reflection;
using MySql.Data.MySqlClient;


//User inputed connectionstring
//Console.WriteLine("Please insert your connectionstring");
//var connectionString = Console.ReadLine();

// Hardcoded connection string and SQL file path
string connectionString = "server=localhost;user id=admin;database=ikt105";

string sqlFilePath1 = "CreateTables.sql";
string sqlFilePath2 = "PopulateTables.sql";
string sqlFilePath3 = "MakeViews.sql";

// Read the SQL files
string sql1 = File.ReadAllText(sqlFilePath1);
string sql2 = File.ReadAllText(sqlFilePath2);
string sql3 = File.ReadAllText(sqlFilePath3);

MySqlConnection connection;
    

using (connection = new MySqlConnection(connectionString))


    try
    {
    // Open a connection to the MySQL database
    {
        connection.Open();
        if (connection.State == ConnectionState.Open)
        {
            Console.WriteLine("Connection to the database was successful.");
        }
        else
        {
            Console.WriteLine("Connection to the database failed.");
        }
    }
       // Create all the tables 
    using (MySqlCommand command = new(sql1, connection))
    {
        command.CommandType = CommandType.Text;
        command.ExecuteNonQuery();
    }
    Console.WriteLine("SQL script1 executed successfully.");
       
        //Insert into all the tables
    using (MySqlCommand command = new(sql2, connection))
    {
        command.CommandType = CommandType.Text;
        command.ExecuteNonQuery();
    }
    Console.WriteLine("SQL script2 executed successfully.");
        
         //Create views
    using (MySqlCommand command = new(sql3, connection))
    {
        command.CommandType = CommandType.Text;
        command.ExecuteNonQuery();
    }
    Console.WriteLine("SQL script3 executed successfully.");


    Console.WriteLine("Sucsesfully created the test DB with tables, data and views");
    Thread.Sleep(1000);
    Console.WriteLine("Please press enter to continue.");
    Console.ReadLine();

    Console.Clear();
    Console.WriteLine("Press enter to step into the next view.");

        // Dynamically get the letters for the views
        for (char viewLetter = 'A'; viewLetter <= 'T'; viewLetter++)
        {
            Console.ReadLine();
            Console.Clear();
            string viewName = $"view_{viewLetter}";

            Console.WriteLine($"Showing view {viewLetter}:");

            // Make the query and execute
            using MySqlCommand command = new($"SELECT * FROM {viewName}", connection);
            command.CommandType = CommandType.Text;
            using MySqlDataReader reader = command.ExecuteReader();
            Console.WriteLine($"Data from {viewName}:");

            // Check if there are rows returned by the query, IF they don't i should have made more hardcoded inserts and updates
            if (reader.HasRows)
            {
                // Output header with column names
                for (int i = 0; i < reader.FieldCount; i++)
                {
                    Console.Write($"{reader.GetName(i)} | ");
                }
                Console.WriteLine();

                // Output row data
                while (reader.Read())
                {
                    // Output values for each row
                    for (int i = 0; i < reader.FieldCount; i++)
                    {
                        Console.Write($"{reader.GetValue(i)} | ");
                    }
                    Console.WriteLine();
                }
            }
            else
            {
                Console.WriteLine("No rows found.");
            }
        }
        Console.ReadLine();




    }
    catch (Exception ex) // Please the don't
{
        // It did :c
    Console.WriteLine("An error occurred: " + ex.Message);
    connection.Close();
}
