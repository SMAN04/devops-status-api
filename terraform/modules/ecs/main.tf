    resource "aws_ecs_cluster" "main" {
    name = "${var.project_name}-cluster"
    tags = {
        
     Name = "${var.project_name}-cluster"
 }
}

resource "aws_ecs_task_definition" "app" {
    family = var.project_name
    network_mode = "awsvpc"
    requires_compatibilities = ["FARGATE"]
    cpu = "256"
    memory = "512"
    execution_role_arn = var.execution_role_arn

    container_definitions = jsonencode([
        {
            name = var.project_name
            image = var.image_uri
            essential = true
            portMappings = [
                {
                    containerPort = 8080
                    hostPort = 8080
                    protocol = "tcp"
                    appProtocol = "http"
                  }
            ]
        }
    ])
}

    resource "aws_ecs_service" "app" {
    name = "${var.project_name}-service"
    cluster = aws_ecs_cluster.main.id
    task_definition = aws_ecs_task_definition.app.arn
    desired_count = 1
    launch_type = "FARGATE"
    network_configuration {
        subnets = var.subnet_ids
        security_groups = [var.ecs_security_group_id]
        assign_public_ip = false
    }

    load_balancer {
        target_group_arn = var.target_group_arn
        container_name = var.project_name
        container_port = 8080
    }
}