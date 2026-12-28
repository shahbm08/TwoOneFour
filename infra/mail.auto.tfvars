# Business email (Zoho Mail) DNS values. These are public once in DNS, so they
# are kept in the repository rather than in terraform.tfvars. They match the
# records Zoho asked for (as set up at Hostinger on 2026-12-28).
#
# The account is in Zoho's India data centre (zoho.in).

zoho_verification = "zoho-verification=zb50571823.zmverify.zoho.in"
zoho_spf_include  = "zohomail.in"
zoho_mx           = ["mx.zoho.in", "mx2.zoho.in", "mx3.zoho.in"]

zoho_dkim_selector = "zmail"
# Still to fill in, copied from a live DNS lookup of zmail._domainkey.twoonefour.com.au:
# zoho_dkim_value = "v=DKIM1; k=rsa; p=..."
