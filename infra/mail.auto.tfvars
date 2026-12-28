# Business email (Zoho Mail) DNS values. These are public once in DNS, so they
# are kept in the repository rather than in terraform.tfvars. They match the
# records Zoho asked for (as set up at Hostinger on 2026-12-28).
#
# The account is in Zoho's India data centre (zoho.in).

zoho_verification = "zoho-verification=zb50571823.zmverify.zoho.in"
zoho_spf_include  = "zohomail.in"
zoho_mx           = ["mx.zoho.in", "mx2.zoho.in", "mx3.zoho.in"]

zoho_dkim_selector = "zmail"
zoho_dkim_value    = "v=DKIM1; k=rsa; p=MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQCE0L1ucghgetzBp7ALaqbskfUZTHFLiy5UND01zPX2HKJug47y59bGmWvIR3mGWNXvST+3EKtSDt5AkBMGTpWuhebAMI0zmYhtF0G6Zop9ylTXAZM+4Kz5oJugApU+LRSoHtdbEC4xfgez0pZUCyilgsoIH9hku7ahQGmedbWYxQIDAQAB"
