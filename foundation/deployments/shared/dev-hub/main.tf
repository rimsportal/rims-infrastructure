# DEV now follows the public-endpoint architecture used by QA. This root module
# intentionally retains only its backend/provider configuration so applying it
# removes the former hub VNet and private DNS resources from Terraform state and
# prevents future runs from recreating them.
