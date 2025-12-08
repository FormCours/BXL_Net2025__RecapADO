using Microsoft.Data.SqlClient;
using Rappel_ADO.App.Models;
using Rappel_ADO.App.Repositories;
using System.Data.Common;

Console.WriteLine("Rappel ADO - PlaneteDB");
Console.WriteLine("**********************");


const string CONNECTION_STRING = "Data Source=ICT-204-00;Initial Catalog=astro_db;Integrated Security=True;Trust Server Certificate=True";


using (DbConnection astroConnection = new SqlConnection(CONNECTION_STRING))
{
    astroConnection.Open();

    SolarSystemRepository solarSystemRepository = new SolarSystemRepository(astroConnection);
    StarRepository starRepository = new StarRepository(astroConnection);

    // Méthode du repo "Scalar"
    int nbSolarSystem = solarSystemRepository.GetCount();
    int nbStar = starRepository.GetCount();

    Console.WriteLine($"Solar System : {nbSolarSystem} / Star : {nbStar}");
    Console.WriteLine();

    // Méthode du repo "IEnumerable"
    Console.WriteLine("Liste des systemes solaires : ");
    IEnumerable<SolarSystem> solarSystemList = solarSystemRepository.GetAll();
    foreach (SolarSystem solar in solarSystemList)
    {
        Console.WriteLine($" - {solar.Name}");
    }
    Console.WriteLine();


    Console.WriteLine("Liste des étoiles : ");
    IEnumerable<Star> starList = starRepository.GetAll();
    foreach (Star star in starList)
    {
        Console.WriteLine($" - {star.Name} {(star.IsDead ? "Mouru" : "")}");
    }
    Console.WriteLine();


    Console.WriteLine("Système solaire et ses planètes + étoiles");
    SolarSystem? ss = solarSystemRepository.GetById(2);
    if (ss is not null)
    {
        Console.WriteLine($"Trouvé -> {ss.Name} <-");

        Console.WriteLine("Planetes : ");
        ss.Planets.ForEach((planet) =>
        {
            Console.WriteLine($" - {planet.Name}");
        });

        Console.WriteLine("Étoile : ");
        ss.Stars.ForEach((star) => Console.WriteLine($" - {star.Name}"));
    }
    else
    {
        Console.WriteLine("Non trouvé !");
    }



}