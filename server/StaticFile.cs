using System.Collections.Specialized;
using Anna.Request;

namespace server
{
    class StaticFile : RequestHandler
    {
        private readonly string _contentType;
        private readonly string _cacheControl;
        private readonly byte[] _data;

        public StaticFile(byte[] data, string contentType, string cacheControl = null)
        {
            _contentType = contentType;
            _cacheControl = cacheControl;
            _data = data;
        }

        public override void HandleRequest(RequestContext context, NameValueCollection query)
        {
            var response = context.Response(_data);
            if (_cacheControl != null)
                response.Headers["Cache-Control"] = _cacheControl;
            Write(response, _contentType);
        }
    }
}
