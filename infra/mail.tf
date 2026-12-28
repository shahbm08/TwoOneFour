# Business email (Zoho Mail). Mail is hosted by Zoho; these records only tell
# the world where to deliver it and which servers may send as the domain.
#
# Zoho's values depend on the data centre the account was created in, and the
# verification code is unique to the account, so they are settings rather than
# being written here. Copy them from Zoho's admin console (Domains > the domain
# > Email configuration). Until zoho_mx is set, no mail records are created.
#
# These must be in Route 53 BEFORE GoDaddy is pointed at Route 53, or mail stops.
# Until then the DNS is hosted at Hostinger, where the same records must exist.

locals {
  mail_enabled = length(var.zoho_mx) > 0

  # Route 53 holds one TXT record set per name, so the domain's own TXT values
  # (Zoho's ownership code and the SPF policy) share it.
  #
  # SPF lists Zoho only. The website's form mail goes through Amazon SES, which
  # sends with its own amazonses.com return address; it passes DMARC through
  # its DKIM signature (forms.tf), so it needs no entry here.
  apex_txt = compact([
    var.zoho_verification,
    local.mail_enabled ? "v=spf1 include:${var.zoho_spf_include} ~all" : "",
  ])
}

resource "aws_route53_record" "mx" {
  count   = local.mail_enabled ? 1 : 0
  zone_id = aws_route53_zone.site.zone_id
  name    = local.domain
  type    = "MX"
  ttl     = 3600
  records = [for i, host in var.zoho_mx : "${[10, 20, 50][i]} ${host}"]
}

resource "aws_route53_record" "apex_txt" {
  count   = length(local.apex_txt) > 0 ? 1 : 0
  zone_id = aws_route53_zone.site.zone_id
  name    = local.domain
  type    = "TXT"
  ttl     = 3600
  records = local.apex_txt
}

# Zoho's DKIM key. Zoho shows it as a TXT record at <selector>._domainkey.
# A key longer than 255 characters is split into quoted pieces, as Route 53
# requires; resolvers join them back together.
resource "aws_route53_record" "zoho_dkim" {
  count   = var.zoho_dkim_selector != "" && var.zoho_dkim_value != "" ? 1 : 0
  zone_id = aws_route53_zone.site.zone_id
  name    = "${var.zoho_dkim_selector}._domainkey.${local.domain}"
  type    = "TXT"
  ttl     = 3600
  records = [join("\"\"", regexall(".{1,255}", var.zoho_dkim_value))]
}
