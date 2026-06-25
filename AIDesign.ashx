<%@ WebHandler Language="C#" Class="AIDesign" %>

using System;
using System.Web;
using System.IO;
using System.Net;
using System.Text;

public class AIDesign : IHttpHandler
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

            // ✅ Fixed image extraction
            string imageData = "";
            string imgKey = "\"imageData\":\"";
            int start = body.IndexOf(imgKey);
            if (start >= 0)
            {
                start += imgKey.Length;
                int end = start;
                while (end < body.Length)
                {
                    if (body[end] == '"' && body[end - 1] != '\\') break;
                    end++;
                }
                imageData = body.Substring(start, end - start);
            }

            if (string.IsNullOrEmpty(imageData))
            {
                context.Response.Write("{\"error\":\"No image data received\"}");
                return;
            }

            // 5 keys rotation = 100 requests/day
            string[] apiKeys = {
                "AIzaSyAcLj9CLc5V4CPT97VQBau9gJNBEylTIj0",
                "AIzaSyDl9c20VGwppoPZTuDs-8EgMwKuRxEwQBo",
                "AIzaSyDd8WBqtfPJZ3A_F8rwh7UuZN10MXOMXXw",
                "AIzaSyB5UF_fKHAAZXVqB1Kh9_aUjNFrY1oSm9w",
                "AIzaSyCYMVCPIfHDAsoVvBtyCH_qu2Oi-ShMeZI"
            };
            int keyIndex = new Random().Next(0, apiKeys.Length);
            string apiKey = apiKeys[keyIndex];

            // Build Gemini request
            string requestJson =
                "{\"contents\":[{\"parts\":[" +
                    "{\"inline_data\":{\"mime_type\":\"image/png\",\"data\":\"" + imageData + "\"}}," +
                    "{\"text\":\"You are a professional tile and interior design expert. Carefully look at this hand-drawn image and provide:\\n\\n" +
                    "1. **Drawing Recognition** - What object or pattern did the person draw? (e.g. house, peacock, flower, tree, geometric pattern etc.) Be specific.\\n\\n" +
                    "2. **Design Analysis** - Describe the drawing style and how it works as a tile design in 2-3 sentences.\\n\\n" +
                    "3. **AI Enhancement Suggestions** - Give 3 specific actionable suggestions to improve this tile design based on what was drawn.\\n\\n" +
                    "4. **Color Palette** - Suggest 5 hex color codes. Format exactly as: PALETTE: #hex1, #hex2, #hex3, #hex4, #hex5\\n\\n" +
                    "5. **Style Direction** - Suggest one professional tile style name.\"}" +
                "]}]}";

            string apiUrl = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=" + apiKey;

            var req = (HttpWebRequest)WebRequest.Create(apiUrl);
            req.Method      = "POST";
            req.ContentType = "application/json";
            req.Timeout     = 60000;

            byte[] bytes = Encoding.UTF8.GetBytes(requestJson);
            req.ContentLength = bytes.Length;
            using (var stream = req.GetRequestStream())
                stream.Write(bytes, 0, bytes.Length);

            string responseText;
            using (var res    = (HttpWebResponse)req.GetResponse())
            using (var reader = new StreamReader(res.GetResponseStream()))
                responseText = reader.ReadToEnd();

            // ✅ Fixed text extraction - find "text": " then read until closing quote
            string aiText = "";
            string textKey = "\"text\": \"";
            int textStart = responseText.IndexOf(textKey);
            if (textStart >= 0)
            {
                textStart += textKey.Length;
                int textEnd = textStart;
                while (textEnd < responseText.Length)
                {
                    if (responseText[textEnd] == '"' && responseText[textEnd - 1] != '\\') break;
                    textEnd++;
                }
                aiText = responseText.Substring(textStart, textEnd - textStart);
            }

            if (string.IsNullOrEmpty(aiText))
            {
                // Return raw response for debugging
                context.Response.Write("{\"error\":\"Empty AI response. Raw: " + SafeJson(responseText.Substring(0, Math.Min(300, responseText.Length))) + "\"}");
                return;
            }

            // Clean escaped characters
            aiText = aiText.Replace("\\n", "\n")
                           .Replace("\\\"", "\"")
                           .Replace("\\/", "/")
                           .Replace("\\\\", "\\");

            context.Response.Write("{\"result\":\"" + SafeJson(aiText) + "\"}");
        }
        catch (WebException ex)
        {
            string errorBody = "No details";
            if (ex.Response != null)
                using (var reader = new StreamReader(ex.Response.GetResponseStream()))
                    errorBody = reader.ReadToEnd();
            context.Response.Write("{\"error\":\"" + SafeJson(errorBody) + "\"}");
        }
        catch (Exception ex)
        {
            context.Response.Write("{\"error\":\"" + SafeJson(ex.Message) + "\"}");
        }
    }

    private string SafeJson(string text)
    {
        return text.Replace("\\", "\\\\")
                   .Replace("\"", "\\\"")
                   .Replace("\r", "\\r")
                   .Replace("\n", "\\n")
                   .Replace("\t", "\\t");
    }

    public bool IsReusable { get { return false; } }
}