using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.SRVRecordParser
{
    /// <summary>
    /// Query options for the SRV Record Parser API
    /// </summary>
    public class SRVRecordParserQueryOptions
    {
        /// <summary>
        /// The SRV record string to parse. A full record set, one record per line, is accepted; the top-level fields describe the first record and records/priority_groups cover all of them
        /// </summary>
        [JsonProperty("record")]
        public string Record { get; set; }
    }
}
