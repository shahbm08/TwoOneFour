# Business email (Zoho Mail) DNS values. These are public once in DNS, so they
# are kept in the repository rather than in terraform.tfvars. Copy each one
# exactly from Zoho's admin console (Domains > twoonefour.com.au).
#
# The account is in Zoho's India data centre (zoho.in).

zoho_verification = "zoho-verification=zb50571823.zmverify.zoho.in"
zoho_spf_include  = "zoho.in"

# Still to copy from Zoho once its setup screen shows them:
# zoho_mx            = ["mx.zoho.in", "mx2.zoho.in", "mx3.zoho.in"]
# zoho_dkim_selector = ""
# zoho_dkim_value    = ""
