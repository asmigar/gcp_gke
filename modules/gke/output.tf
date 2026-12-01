output "hello_world_service_url" {
  value = "http://${kubernetes_service_v1.hello_world.status.0.load_balancer.0.ingress.0.ip}"
}