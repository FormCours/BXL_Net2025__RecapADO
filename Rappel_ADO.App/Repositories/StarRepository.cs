using Dapper;
using Rappel_ADO.App.Models;
using System.Data.Common;

namespace Rappel_ADO.App.Repositories
{
    public class StarRepository
    {
        protected DbConnection _dbConnection;

        public StarRepository(DbConnection dbConnection)
        {
            _dbConnection = dbConnection;
        }

        public int GetCount()
        {
            return _dbConnection.ExecuteScalar<int>("SELECT COUNT(*) FROM [star];");
        }

        public IEnumerable<Star> GetAll()
        {
            return _dbConnection.Query<Star>("SELECT [id], [name], [is_dead] AS [isdead] FROM [star];");
        }

        public Star Insert(Star star)
        { 
            string query = "INSERT INTO [star] ([name], [is_dead])" +
                           " OUTPUT [inserted].[id], [inserted].[name], [inserted].[is_dead] AS [isdead]" +
                           " VALUES (@Name, @IsDead);";

            return _dbConnection.QuerySingle<Star>(query, star);
        }
    }
}
