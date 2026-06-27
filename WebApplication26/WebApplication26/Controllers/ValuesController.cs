using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Metadata.Internal;
using System.Globalization;
using WebApplication26.Models;

namespace WebApplication26.Controllers
{
    [Route("api/[controller]")]
    [ApiController]
    public class ValuesController : ControllerBase
    {
        private readonly LawFirmManagementSystemContext _db;
        public ValuesController(LawFirmManagementSystemContext db)
        {
            _db = db;
        }

        [HttpPost ("Login User")]

        public async Task<ActionResult<User>> LoginUser(string email, string password)
        {
            var user = await _db.Users.FirstOrDefaultAsync(u => u.Email == email && u.PhoneNumber == password);
            if (user == null)
            {
                return NotFound("User not found");
            }
            return Ok(user);
        }
        /*====================================== users ========================================================*/
        [HttpGet ("Get Users")]
        public async Task<ActionResult<IEnumerable<User>>> GetUsers()
        {
            var users = await _db.Users.ToListAsync();
            return Ok(users);
        }

        [HttpPost ("Add User")]
        public async Task<ActionResult<User>> AddUser(string name , string natid , string number , string email , string address , string gender , DateOnly date)
        {
            var user = new User
            {
                FullName = name,
                NationalId = natid,
                PhoneNumber = number,
                Email = email,
                Address = address,
                Gender = gender,
                DateOfBirth = date
            };
            _db.Users.Add(user);
            await _db.SaveChangesAsync();
            return Ok(user);
        }

        [HttpPut("Update User")]
        public async Task<ActionResult<User>> UpdateUser(int id, string name, string natid, string number, string email, string address, string gender, DateOnly date)
        {
            var user = await _db.Users.FindAsync(id);
            if (user == null)
            {
                return NotFound();
            }

            user.FullName = name;
            user.NationalId = natid;
            user.PhoneNumber = number;
            user.Email = email;
            user.Address = address;
            user.Gender = gender;
            user.DateOfBirth = date;

            _db.Users.Update(user);
            await _db.SaveChangesAsync();

            return Ok(user);
        }

        [HttpDelete("Delete User")]
        public async Task<ActionResult> DeleteUser(int id)
        {
            var user = await _db.Users.FindAsync(id);
            if (user == null)
            {
                return NotFound();
            }

            _db.Users.Remove(user);
            await _db.SaveChangesAsync();

            return NoContent();
        }

        /*====================================== users ========================================================*/


        /*====================================== Case ========================================================*/


        [HttpGet("Get cases")]
        public async Task<ActionResult<IEnumerable<Case>>> GetCases()
        {
            var cases = await _db.Cases.ToListAsync();
            return Ok(cases);
        }


        [HttpPost("Add Case")]
        public async Task<ActionResult<Case>> AddCase(string casenum , string title , string type , string courtname , string opponentname , string description , String status , DateOnly fill , DateTime date , int userId) 
        {
            var user = await _db.Users.FindAsync(userId);

            if (user == null)
            {
                return NotFound("User not found");
            }
            var newCase = new Case
            {
                UserId = userId,
                CaseNumber = casenum,
                CaseTitle = title,
                CaseType = type,
                CourtName = courtname,
                OpponentName = opponentname,
                Description = description,
                CaseStatus = status,
                FilingDate = fill,
                CreatedAt = date
            };
            _db.Cases.Add(newCase);
            await _db.SaveChangesAsync();
            return Ok(newCase);
        }


        [HttpPut("Update Case")]
        public async Task<ActionResult<Case>> UpdateCase(int id, string casenum, string title, string type, string courtname, string opponentname, string description, string status, DateOnly fill, DateTime date, int userId)
        {
            var caseToUpdate = await _db.Cases.FindAsync(id);
            if (caseToUpdate == null)
            {
                return NotFound();
            }

            var user = await _db.Users.FindAsync(userId);
            if (user == null)
            {
                return NotFound("User not found");
            }

            caseToUpdate.CaseNumber = casenum;
            caseToUpdate.CaseTitle = title;
            caseToUpdate.CaseType = type;
            caseToUpdate.CourtName = courtname;
            caseToUpdate.OpponentName = opponentname;
            caseToUpdate.Description = description;
            caseToUpdate.CaseStatus = status;
            caseToUpdate.FilingDate = fill;
            caseToUpdate.CreatedAt = date;
            caseToUpdate.UserId = userId;

            _db.Cases.Update(caseToUpdate);
            await _db.SaveChangesAsync();

            return Ok(caseToUpdate);
        }

        [HttpDelete("Delete Case")]
        public async Task<ActionResult> DeleteCase(int id)
        {
            var caseToDelete = await _db.Cases.FindAsync(id);
            if (caseToDelete == null)
            {
                return NotFound();
            }

            _db.Cases.Remove(caseToDelete);
            await _db.SaveChangesAsync();

            return NoContent();
        }


        /*====================================== Case ========================================================*/







    }
}