<%@ WebHandler Language="C#" Class="GenerateImage" %>

using System;
using System.Web;
using System.IO;
using System.Net;
using System.Text;

public class GenerateImage : IHttpHandler
{
    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json";
        context.Response.AddHeader("Access-Control-Allow-Origin", "*");

        try
        {
            string body;
            using (var reader = new StreamReader(context.Request.InputStream))
                body = reader.ReadToEnd();

            string prompt   = ExtractJson(body, "prompt");
            string username = ExtractJson(body, "username");
            string email    = ExtractJson(body, "email");

            if (prompt.Length > 200) prompt = prompt.Substring(0, 200);

            string hfToken = "YOUR_HUGGING_FACE_API_KEY";
            string apiUrl = "https://router.huggingface.co/hf-inference/models/stabilityai/stable-diffusion-xl-base-1.0";

            string requestJson = "{\"inputs\":\"" + SafeJson(prompt) + "\"}";
            byte[] postData    = Encoding.UTF8.GetBytes(requestJson);

            ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;

            var req = (HttpWebRequest)WebRequest.Create(apiUrl);
            req.Method        = "POST";
            req.ContentType   = "application/json";
            req.Timeout       = 180000;
            req.ContentLength = postData.Length;
            req.UserAgent     = "Mozilla/5.0";
            req.Headers.Add("Authorization", "Bearer " + hfToken);

            using (var stream = req.GetRequestStream())
                stream.Write(postData, 0, postData.Length);

            byte[] imgBytes;
            using (var res = (HttpWebResponse)req.GetResponse())
            using (var ms  = new MemoryStream())
            {
                res.GetResponseStream().CopyTo(ms);
                imgBytes = ms.ToArray();
            }

            if (imgBytes == null || imgBytes.Length < 1000)
            {
                context.Response.Write("{\"error\":\"Model loading. Try again in 20 seconds.\"}");
                return;
            }

            string imageBase64 = Convert.ToBase64String(imgBytes);

            string filename   = "gen_" + DateTime.Now.Ticks + ".png";
            string folderPath = context.Server.MapPath("~/generated/");
            if (!Directory.Exists(folderPath))
                Directory.CreateDirectory(folderPath);
            File.WriteAllBytes(folderPath + filename, imgBytes);

            using (var conn = new System.Data.SqlClient.SqlConnection(
                "Data Source=VIGNESH\\SQLEXPRESS;Initial Catalog=vedha;Integrated Security=true;"))
            {
                conn.Open();
                using (var cmd = new System.Data.SqlClient.SqlCommand(
                    "INSERT INTO generateddesigns(username, useremail, generatedimage, generateddate, drawingprompt) " +
                    "VALUES(@u, @e, @img, @date, @prompt)", conn))
                {
                    cmd.Parameters.AddWithValue("@u",      username);
                    cmd.Parameters.AddWithValue("@e",      email);
                    cmd.Parameters.AddWithValue("@img",    filename);
                    cmd.Parameters.AddWithValue("@date",   DateTime.Now.ToString("yyyy-MM-dd"));
                    cmd.Parameters.AddWithValue("@prompt", prompt);
                    cmd.ExecuteNonQuery();
                }
            }

            context.Response.Write(
                "{\"success\":true," +
                "\"imageBase64\":\"" + imageBase64 + "\"," +
                "\"filename\":\"" + filename + "\"}");
        }
        catch (WebException ex)
        {
            string err = ex.Message;
            if (ex.Response != null)
                using (var r = new StreamReader(ex.Response.GetResponseStream()))
                    err = r.ReadToEnd();
            context.Response.Write("{\"error\":\"" + SafeJson(err) + "\"}");
        }
        catch (Exception ex)
        {
            context.Response.Write("{\"error\":\"" + SafeJson(ex.Message) + "\"}");
        }
    }

    private string ExtractJson(string body, string key)
    {
        string search = "\"" + key + "\":\"";
        int start = body.IndexOf(search);
        if (start < 0) return "";
        start += search.Length;
        int end = start;
        while (end < body.Length)
        {
            if (body[end] == '"' && body[end - 1] != '\\') break;
            end++;
        }
        return body.Substring(start, end - start)
                   .Replace("\\n", "\n").Replace("\\\"", "\"").Replace("\\/", "/");
    }

    private string SafeJson(string text)
    {
        return text.Replace("\\", "\\\\").Replace("\"", "\\\"")
                   .Replace("\r", "\\r").Replace("\n", "\\n").Replace("\t", "\\t");
    }

    public bool IsReusable { get { return false; } }
}