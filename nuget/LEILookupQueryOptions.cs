using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.LEILookup
{
    /// <summary>
    /// Query options for the LEI Lookup API
    /// </summary>
    public class LEILookupQueryOptions
    {
        /// <summary>
        /// The 20-character Legal Entity Identifier. Spaces and dashes are ignored; letters may be lower case.
        /// </summary>
        [JsonProperty("lei")]
        public string Lei { get; set; }
    }
}
