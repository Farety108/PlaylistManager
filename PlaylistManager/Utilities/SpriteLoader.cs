using System.IO;
using UnityEngine;

namespace PlaylistManager.Utilities
{
    internal static class SpriteLoader
    {
        public static Sprite FromResource(string path)
        {
            using var stream = typeof(SpriteLoader).Assembly.GetManifestResourceStream(path);
            if (stream == null)
                return null;

            using var reader = new BinaryReader(stream);
            return FromBytes(reader.ReadBytes(checked((int)stream.Length)));
        }

        public static Sprite FromBytes(byte[] data)
        {
            var texture = new Texture2D(2, 2);
            if (ImageConversion.LoadImage(texture, data))
                return BeatSaberMarkupLanguage.Utilities.LoadSpriteFromTexture(texture);

            Object.Destroy(texture);
            return null;
        }
    }
}
