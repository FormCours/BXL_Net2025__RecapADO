using Rappel_ADO.App.Models;
using System.Data;
using System.Data.Common;

namespace Rappel_ADO.App.Repositories
{
    public class SolarSystemRepository
    {
        protected DbConnection _dbConnection;

        public SolarSystemRepository(DbConnection dbConnection)
        {
            _dbConnection = dbConnection;
        }


        public int GetCount()
        {
            using DbCommand cmd = _dbConnection.CreateCommand();

            cmd.CommandText = "SELECT COUNT(*) FROM [solar_system];";
            cmd.CommandType = CommandType.Text;

            return (int)cmd.ExecuteScalar()!;
        }

        //public IEnumerable<SolarSystem> GetAll()
        //{
        //    using DbCommand cmd = _dbConnection.CreateCommand();
        //
        //    cmd.CommandText = "SELECT [id], [name] FROM [solar_system]";
        //    cmd.CommandType = CommandType.Text;
        //
        //    using DbDataReader reader = cmd.ExecuteReader();
        //
        //    List<SolarSystem> result = [];
        //
        //    while (reader.Read())
        //    {
        //        int id = (int)reader["id"];
        //        string name = (string)reader["name"];
        //
        //        result.Add(new SolarSystem(id, name));
        //    }
        //
        //    return result;
        //}

        public IEnumerable<SolarSystem> GetAll()
        {
            using DbCommand cmd = _dbConnection.CreateCommand();

            cmd.CommandText = "SELECT [id], [name] FROM [solar_system]";
            cmd.CommandType = CommandType.Text;

            using DbDataReader reader = cmd.ExecuteReader();

            while (reader.Read())
            {
                // Récuperation des données de la ligne du resultat SQL
                //int id = reader.GetInt32(reader.GetOrdinal("Id"));
                int id = (int)reader["id"];
                string name = (string)reader["name"];

                // Renvoi chaque éléments, un par un dans "objet parcourable"
                yield return new SolarSystem(id, name);
            }
        }

        public SolarSystem Insert(SolarSystem solarSystem)
        {
            using DbCommand cmd = _dbConnection.CreateCommand();

            cmd.CommandText = "INSERT INTO [solar_system] ([name])" +
                              " OUTPUT [id], [name]" +
                              " VALUES (@NameParam);";
            cmd.CommandType = CommandType.Text;

            DbParameter dbParamName = cmd.CreateParameter();
            dbParamName.ParameterName = "NameParam";
            dbParamName.Value = solarSystem.Name;

            cmd.Parameters.Add(dbParamName);

            using DbDataReader reader = cmd.ExecuteReader();

            if(reader.Read())
            {
                return new SolarSystem(
                    (int)reader["id"],
                    (string)reader["name"]
                );
            }

            throw new Exception("Error on solar system inserted");
        }
    }
}
