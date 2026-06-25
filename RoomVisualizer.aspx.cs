using System;
using System.IO;
using System.Net;
using System.Text;
using System.Web.UI;

public partial class RoomVisualizer : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Handle AJAX POST from JavaScript
        if (Request.HttpMethod == "POST" &&
            Request.ContentType.Contains("application/json"))
        {
            Response.ContentType = "application/json";
            Response.AddHeader("Access-Control-Allow-Origin", "*");

            try
            {
                string body;
                using (var reader = new StreamReader(Request.InputStream))
                    body = reader.ReadToEnd();

                string roomBase64 = ExtractJson(body, "roomImage");
                string maskBase64 = ExtractJson(body, "maskImage");
                string tileBase64 = ExtractJson(body, "tileImage");

                string prompt =
                    "photorealistic floor with beautiful ceramic tiles, " +
                    "seamless tile pattern, professional interior design, " +
                    "high quality realistic tiles, architectural visualization";

                string negativePrompt =
                    "blurry, low quality, distorted, unrealistic, deformed";

                string hfToken = "YOUR_HUGGING_FACE_API_KEY";
                string apiUrl = "https://router.huggingface.co/hf-inference/models/diffusers/stable-diffusion-xl-1.0-inpainting-0.1";

                ServicePointManager.SecurityProtocol = SecurityProtocolType.Tls12;

                string boundary = "----FormBoundary" + DateTime.Now.Ticks.ToString("x");

                var req = (HttpWebRequest)WebRequest.Create(apiUrl);
                req.Method = "POST";
                req.Timeout = 180000;
                req.UserAgent = "Mozilla/5.0";
                req.Accept = "image/*";
                req.Headers.Add("Authorization", "Bearer " + hfToken);
                req.ContentType = "multipart/form-data; boundary=" + boundary;

                var ms = new MemoryStream();
                var sw = new StreamWriter(ms, new UTF8Encoding(false));

                sw.Write("--" + boundary + "\r\n");
                sw.Write("Content-Disposition: form-data; name=\"prompt\"\r\n\r\n");
                sw.Write(prompt + "\r\n");

                sw.Write("--" + boundary + "\r\n");
                sw.Write("Content-Disposition: form-data; name=\"negative_prompt\"\r\n\r\n");
                sw.Write(negativePrompt + "\r\n");

                sw.Write("--" + boundary + "\r\n");
                sw.Write("Content-Disposition: form-data; name=\"strength\"\r\n\r\n");
                sw.Write("0.85\r\n");

                sw.Write("--" + boundary + "\r\n");
                sw.Write("Content-Disposition: form-data; name=\"guidance_scale\"\r\n\r\n");
                sw.Write("7.5\r\n");

                sw.Flush();

                byte[] roomBytes = Convert.FromBase64String(roomBase64);
                sw.Write("--" + boundary + "\r\n");
                sw.Write("Content-Disposition: form-data; name=\"image\"; filename=\"room.png\"\r\n");
                sw.Write("Content-Type: image/png\r\n\r\n");
                sw.Flush();
                ms.Write(roomBytes, 0, roomBytes.Length);
                sw.Write("\r\n");

                byte[] maskBytes = Convert.FromBase64String(maskBase64);
                sw.Write("--" + boundary + "\r\n");
                sw.Write("Content-Disposition: form-data; name=\"mask_image\"; filename=\"mask.png\"\r\n");
                sw.Write("Content-Type: image/png\r\n\r\n");
                sw.Flush();
                ms.Write(maskBytes, 0, maskBytes.Length);
                sw.Write("\r\n");

                sw.Write("--" + boundary + "--\r\n");
                sw.Flush();

                byte[] formData = ms.ToArray();
                req.ContentLength = formData.Length;

                using (var stream = req.GetRequestStream())
                    stream.Write(formData, 0, formData.Length);

                byte[] imgBytes;
                using (var res = (HttpWebResponse)req.GetResponse())
                using (var rms = new MemoryStream())
                {
                    res.GetResponseStream().CopyTo(rms);
                    imgBytes = rms.ToArray();
                }

                if (imgBytes == null || imgBytes.Length < 1000)
                {
                    Response.Write("{\"error\":\"No image returned. Please try again.\"}");
                    Response.End();
                    return;
                }

                string imageBase64 = Convert.ToBase64String(imgBytes);

                string filename = "room_" + DateTime.Now.Ticks + ".png";
                string folderPath = Server.MapPath("~/generated/");
                if (!Directory.Exists(folderPath))
                    Directory.CreateDirectory(folderPath);
                File.WriteAllBytes(folderPath + filename, imgBytes);

                Response.Write(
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
                Response.Write("{\"error\":\"" + SafeJson(err) + "\"}");
            }
            catch (Exception ex)
            {
                Response.Write("{\"error\":\"" + SafeJson(ex.Message) + "\"}");
            }

            Response.End();
            return;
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
}