
# AWS Distributed Systems — Load Balancing & Failover

## Project Overview

This project demonstrates a highly available distributed web infrastructure using Amazon Web Services (AWS). Two independent EC2 instances run Apache web servers behind an Application Load Balancer (ALB).

The system distributes incoming HTTP requests between healthy servers and automatically redirects traffic to the remaining healthy server when one instance becomes unavailable.

## Live Demo

http://distributed-systems-alb-1436737791.us-east-2.elb.amazonaws.com

## Technologies Used

- Amazon EC2
- Application Load Balancer (ALB)
- Elastic Load Balancing Target Groups
- Amazon VPC
- AWS Security Groups
- Amazon Linux 2023
- Apache HTTP Server
- Bash Scripting

## System Architecture

```mermaid
flowchart TD
    A[Internet Users] --> B[Application Load Balancer]
    B --> C[Target Group]
    C --> D[Server 1 - us-east-2b]
    C --> E[Server 2 - us-east-2a]
```

## Infrastructure Configuration

| Component | Configuration |
|---|---|
| AWS Region | us-east-2 - Ohio |
| EC2 Instances | 2 |
| Instance Type | t3.micro |
| Operating System | Amazon Linux 2023 |
| Web Server | Apache |
| Load Balancer | Application Load Balancer |
| Scheme | Internet-facing |
| Listener | HTTP:80 |
| Target Type | Instance |
| Health Check Path | /health.html |
| Availability Zones | us-east-2a and us-east-2b |

## Setup Instructions

### 1. Launch EC2 Instances

- Launch two t3.micro EC2 instances.
- Select Amazon Linux 2023.
- Place the instances in separate Availability Zones within the same VPC.
- Name the instances Server-1 and Server-2.
- Use the corresponding installation scripts as EC2 user data.

### 2. Configure Web Servers

Install Apache on both instances and configure distinct HTML responses.

- Server 1 displays "Server 1".
- Server 2 displays "Server 2".
- Both servers provide a /health.html endpoint.

### 3. Create a Target Group

- Target type: Instance
- Protocol: HTTP
- Port: 80
- Health check path: /health.html
- Register both EC2 instances.

### 4. Create an Application Load Balancer

- Select an internet-facing Application Load Balancer.
- Enable both Availability Zones.
- Configure an HTTP listener on port 80.
- Forward incoming requests to the target group.
- Disable target group stickiness.

### 5. Configure Security Groups

Load Balancer Security Group:
- Allow inbound HTTP traffic on port 80 from the internet.

EC2 Security Group:
- Allow inbound HTTP traffic on port 80 only from the load balancer security group.
- Restrict SSH access to the administrator's IP address.

## Testing and Validation

### Load Balancing Test

Both EC2 instances were running and healthy. Repeated requests to the ALB DNS address returned responses from both servers.

### Failover Test

1. Temporarily stopped Server 1.
2. Allowed the load balancer to recognize the unavailable instance.
3. Repeated requests to the same ALB DNS address.
4. Confirmed that Server 2 continued serving requests.

### Recovery Test

1. Restarted Server 1.
2. Waited for the instance to become available.
3. Confirmed that both servers resumed serving requests.

## Test Results

| Test | Result |
|---|---|
| Server 1 availability | Passed |
| Server 2 availability | Passed |
| Load balancer connectivity | Passed |
| Traffic distribution | Passed |
| Restricted HTTP access configuration | Passed |
| Single-instance failover | Passed |
| Instance recovery | Passed |

## Key Concepts Demonstrated

- Distributed systems
- Load balancing
- Fault tolerance
- High availability
- Health monitoring
- Network security
- Infrastructure redundancy
- Failure recovery

## Limitations

This project uses HTTP rather than HTTPS and does not implement automatic instance replacement or database replication. Temporary request failures may occur during failure detection.

The live demo is available while the AWS infrastructure remains running.

## Author

Paulos Manaye Gebeyehu
Berea College
