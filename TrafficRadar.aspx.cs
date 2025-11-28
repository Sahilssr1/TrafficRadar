using System;
using System.Net.Http;
using System.Threading.Tasks;
using System.Web.UI;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;

namespace TrafficRadar.TrafficRadar
{
    public partial class TrafficRadar : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                RegisterAsyncTask(new PageAsyncTask(ProcessDomainRequestAsync));
            }
        }

        private async Task ProcessDomainRequestAsync()
        {
            string domain = txtDomain.Value.Trim();
            if (!string.IsNullOrEmpty(domain))
            {
                lblVisits.Text = "⏳ Fetching data...";
                var result = await GetTrafficDataAsync(domain);
                lblVisits.Text = result;
            }
            else
            {
                lblVisits.Text = "⚠️ Please enter a valid domain.";
            }
        }

        private async Task<string> GetTrafficDataAsync(string domain)
        {
            try
            {
                using (var client = new HttpClient())
                {
                    var request = new HttpRequestMessage
                    {
                        Method = HttpMethod.Get,
                        RequestUri = new Uri($"https://similarweb-traffic.p.rapidapi.com/traffic?domain={domain}"),
                        Headers =
                {
                    { "x-rapidapi-key", "b2c5910127msh771d203bd45af9bp14f7f6jsn7b77ac6277ee" },
                    { "x-rapidapi-host", "similarweb-traffic.p.rapidapi.com" },
                },
                    };

                    using (var response = await client.SendAsync(request))
                    {
                        response.EnsureSuccessStatusCode();
                        var body = await response.Content.ReadAsStringAsync();
                        dynamic json = JsonConvert.DeserializeObject(body);

                        var engagements = json.Engagments;  // FIXED property name

                        string resultHtml = $"⚠️ Engagement data not available for <strong>{domain}</strong>.";

                        if (engagements != null)
                        {
                            string visits = engagements.Visits != null
                                ? (long.TryParse((string)engagements.Visits, out var v) ? v.ToString("N0") : "N/A")
                                : "N/A";

                            decimal bounceRateValue = decimal.TryParse((string)engagements.BounceRate, out var br) ? br : 0;
                            string bounceRate = $"{(bounceRateValue * 100):F2}%";

                            decimal pagesPerVisitValue = decimal.TryParse((string)engagements.PagePerVisit, out var ppv) ? ppv : 0;
                            string pagesPerVisit = $"{pagesPerVisitValue:F2}";

                            resultHtml = $@"
                        🌍 Domain: <strong>{domain}</strong><br/>
                        📊 Visits: <strong>{visits}</strong><br/>
                        🔄 Bounce Rate: <strong>{bounceRate}</strong><br/>
                        📄 Pages per Visit: <strong>{pagesPerVisit}</strong>";
                        }

                        return resultHtml;
                    }
                }
            }
            catch (Exception ex)
            {
                if (ex is HttpRequestException)
                {
                    return $"⚠️ Could not fetch data for <strong>{domain}</strong>. The domain may be invalid or have no traffic data available.";
                }
                return $"⚠️ Error: {ex.Message}";
            }
        }

    }
}
