<%@ WebHandler Language="C#" Class="RoomVisualize" %>

using System;
using System.Web;
using System.IO;
using System.Text;
using System.Drawing;
using System.Drawing.Imaging;
using System.Web.Script.Serialization;

public class RoomVisualize : IHttpHandler
{
    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json";
        context.Response.TrySkipIisCustomErrors = true;
        context.Response.AddHeader("Access-Control-Allow-Origin", "*");
        context.Response.AddHeader("Access-Control-Allow-Methods", "POST, GET, OPTIONS");
        context.Response.AddHeader("Access-Control-Allow-Headers", "Content-Type");

        if (context.Request.HttpMethod == "OPTIONS")
        {
            context.Response.StatusCode = 200;
            context.Response.End();
            return;
        }

        try
        {
            string body;
            using (var reader = new StreamReader(context.Request.InputStream, Encoding.UTF8))
                body = reader.ReadToEnd();

            if (string.IsNullOrEmpty(body)) { WriteError(context, "Empty request body."); return; }

            string roomBase64 = null, maskBase64 = null, tileBase64 = null;
            var jss  = new JavaScriptSerializer { MaxJsonLength = int.MaxValue };
            var dict = jss.Deserialize<System.Collections.Generic.Dictionary<string, string>>(body);
            dict.TryGetValue("roomImage", out roomBase64);
            dict.TryGetValue("maskImage", out maskBase64);
            dict.TryGetValue("tileImage", out tileBase64);

            if (string.IsNullOrEmpty(roomBase64)) { WriteError(context, "No room image."); return; }
            if (string.IsNullOrEmpty(maskBase64)) { WriteError(context, "No mask image."); return; }
            if (string.IsNullOrEmpty(tileBase64)) { WriteError(context, "No tile image."); return; }

            Bitmap roomBmp = LoadBitmap(Convert.FromBase64String(roomBase64));
            Bitmap maskBmp = LoadBitmap(Convert.FromBase64String(maskBase64));
            Bitmap tileBmp = LoadBitmap(Convert.FromBase64String(tileBase64));

            int W = roomBmp.Width, H = roomBmp.Height;

            Bitmap maskResized = new Bitmap(maskBmp, W, H);
            Bitmap tileResized = new Bitmap(tileBmp, 128, 128);

            Bitmap tiledLayer = new Bitmap(W, H, PixelFormat.Format32bppArgb);
            using (Graphics tg = Graphics.FromImage(tiledLayer))
            {
                for (int tx = 0; tx < W; tx += tileResized.Width)
                    for (int ty = 0; ty < H; ty += tileResized.Height)
                        tg.DrawImage(tileResized, tx, ty, tileResized.Width, tileResized.Height);
            }

            Bitmap output = new Bitmap(W, H, PixelFormat.Format32bppArgb);
            using (Graphics g = Graphics.FromImage(output))
                g.DrawImage(roomBmp, 0, 0, W, H);

            for (int x = 0; x < W; x++)
            {
                for (int y = 0; y < H; y++)
                {
                    Color maskPx = maskResized.GetPixel(x, y);
                    float maskVal = (maskPx.R + maskPx.G + maskPx.B) / 3f / 255f;

                    if (maskVal > 0.3f)
                    {
                        Color tilePx = tiledLayer.GetPixel(x, y);
                        Color roomPx = output.GetPixel(x, y);
                        float alpha  = Math.Min(maskVal * 1.2f, 1.0f);

                        int r  = (int)(tilePx.R * alpha + roomPx.R * (1 - alpha));
                        int gr = (int)(tilePx.G * alpha + roomPx.G * (1 - alpha));
                        int b  = (int)(tilePx.B * alpha + roomPx.B * (1 - alpha));

                        output.SetPixel(x, y, Color.FromArgb(255,
                            Math.Min(255, r), Math.Min(255, gr), Math.Min(255, b)));
                    }
                }
            }

            string imageBase64;
            using (var ms = new MemoryStream())
            {
                output.Save(ms, ImageFormat.Png);
                imageBase64 = Convert.ToBase64String(ms.ToArray());
            }

            string filename   = "room_" + DateTime.Now.Ticks + ".png";
            string folderPath = context.Server.MapPath("~/generated/");
            if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);
            File.WriteAllBytes(Path.Combine(folderPath, filename),
                               Convert.FromBase64String(imageBase64));

            context.Response.Write(
                "{\"success\":true,\"imageBase64\":\"" + imageBase64 +
                "\",\"filename\":\"" + SafeJson(filename) + "\"}");
        }
        catch (Exception ex)
        {
            WriteError(context, ex.GetType().Name + ": " + ex.Message +
                (ex.InnerException != null ? " | " + ex.InnerException.Message : ""));
        }
    }

    private Bitmap LoadBitmap(byte[] bytes)
    {
        using (var ms = new MemoryStream(bytes))
            return new Bitmap(Image.FromStream(ms));
    }

    private void WriteError(HttpContext context, string message)
    {
        context.Response.Write("{\"error\":\"" + SafeJson(message) + "\"}");
    }

    private string SafeJson(string text)
    {
        if (text == null) return "";
        return text.Replace("\\","\\\\").Replace("\"","\\\"")
                   .Replace("\r","\\r").Replace("\n","\\n").Replace("\t","\\t");
    }

    public bool IsReusable { get { return false; } }
}