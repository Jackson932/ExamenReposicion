using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;

namespace ExamenFinal.CapaLogica
{
    public class Auth_OP
    {
        private readonly string _cn =
            ConfigurationManager.ConnectionStrings["DefaultConnection"].ConnectionString;

        public bool TryValidateUser(string username, string password, out int userId, out string rol)
        {
            userId = 0;
            rol = null;

            using (var cn = new SqlConnection(_cn))
            using (var cmd = new SqlCommand(@"
                SELECT Id, Username, PasswordHash, PasswordSalt, ISNULL(Rol,'') AS Rol
                FROM Usuarios
                WHERE Username = @u", cn))
            {
                cmd.Parameters.Add("@u", SqlDbType.NVarChar, 50).Value = username;
                cn.Open();

                using (var rd = cmd.ExecuteReader(CommandBehavior.SingleRow))
                {
                    if (!rd.Read()) return false;

                    userId = rd.GetInt32(rd.GetOrdinal("Id"));
                    rol = rd.GetString(rd.GetOrdinal("Rol"));

                    var hash = (byte[])rd["PasswordHash"];
                    var salt = (byte[])rd["PasswordSalt"];

                    return PasswordHasher.Verify(password, salt, hash);
                }
            }
        }
    }

    internal static class PasswordHasher
    {
       
        private const int Iterations = 100_000;
        private const int SaltSize = 16;  // 128 bits
        private const int KeySize = 32;  // 256 bits

        public static void Create(string password, out byte[] salt, out byte[] hash)
        {
            salt = new byte[SaltSize];
            using (var rng = RandomNumberGenerator.Create())
                rng.GetBytes(salt);

            using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations, HashAlgorithmName.SHA256))
                hash = pbkdf2.GetBytes(KeySize);
        }

        public static bool Verify(string password, byte[] salt, byte[] expectedHash)
        {
            byte[] computed;
            using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations, HashAlgorithmName.SHA256))
                computed = pbkdf2.GetBytes(KeySize);

            return FixedTimeEquals(computed, expectedHash);
        }

        private static bool FixedTimeEquals(byte[] a, byte[] b)
        {
            if (a == null || b == null || a.Length != b.Length) return false;
            int diff = 0;
            for (int i = 0; i < a.Length; i++) diff |= a[i] ^ b[i];
            return diff == 0;
        }
    }
}
