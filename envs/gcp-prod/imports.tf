# Adopt resources that were created by hand (gcloud) on 2026-12-06/12.
# Import is a no-op if the resource is already in state, so these blocks are
# safe to keep, but you can delete this file after the first successful apply.
import {
  to = module.gke.google_container_cluster.this
  id = "projects/${var.project_id}/locations/${var.region}/clusters/${var.cluster_name}"
}

import {
  to = module.pos_ip.google_compute_global_address.this
  id = "projects/${var.project_id}/global/addresses/${var.static_ip_name}"
}
