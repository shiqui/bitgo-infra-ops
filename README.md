### Architecture
1. CloudFront intercepts traffic at the edge, provides the default SSL/TLS certificate for HTTPS, and forwards raw HTTP to the load balancer
2. Application Load Balancer spans two Availability Zones, routes traffic strictly to healthy containers
3. ECS Fargate runs the application containers across multi-AZ public subnets, with minimal IAM permission
4. Observability on CloudWatch

The ALB only accepts inbound traffic from CloudFront. The Fargate tasks only accept inbound traffic from the ALB.

### What scales and what triggers it?
The compute nodes horizontally scale the number of running Fargate tasks between a minimum of 2 and a maximum of 10. When the average CPU utilization across the service exceeds 60%, AWS triggers a scale-out alarm and injects new containers into the ALB Target Group. When the CPU drops, excess containers are removed.

### What I'd add next
Because the application natively exposes a /metrics endpoint in Prometheus format, I would deploy an AWS Distro for OpenTelemetry container alongside the main application. This would scrape custom application metrics and push them to CloudWatch. With those metrics ingested, I could change the Auto Scaling policy to scale based on latency.

### What was cut for time
Private subnets and NAT gateways. Best practice dictates that compute resources should live in private subnets. To save deployment time and cost of NAT gateways, I deployed the Fargate tasks into the public subnets, then whitelisted inbound traffic with security groups.
