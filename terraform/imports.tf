# ============================================================================
# imports.tf — one-time adoption of the live us-east-2 resources into the
# shared S3 state. The original local state was never migrated off the
# machine that first applied this stack, so the state is rebuilt here from
# the live resources instead.
#
# DELETE THIS FILE after the first successful apply.
# ============================================================================

import {
  to = aws_s3_bucket.output
  id = "mco-ghcnd"
}

import {
  to = aws_s3_bucket_public_access_block.output
  id = "mco-ghcnd"
}

import {
  to = aws_s3_bucket_policy.public_read
  id = "mco-ghcnd"
}

import {
  to = aws_s3_bucket_cors_configuration.output
  id = "mco-ghcnd"
}

import {
  to = aws_ecr_repository.app
  id = "mco-ghcnd"
}

import {
  to = aws_ecr_lifecycle_policy.app
  id = "mco-ghcnd"
}

import {
  to = aws_ecs_cluster.main
  id = "mco-ghcnd"
}

import {
  to = aws_ecs_cluster_capacity_providers.main
  id = "mco-ghcnd"
}

import {
  to = aws_ecs_task_definition.pipeline
  id = "arn:aws:ecs:us-east-2:202533506375:task-definition/mco-ghcnd:2"
}

import {
  to = aws_scheduler_schedule.nightly
  id = "default/mco-ghcnd-nightly"
}

import {
  to = aws_cloudwatch_log_group.pipeline
  id = "/ecs/mco-ghcnd"
}

import {
  to = aws_iam_role.task_execution
  id = "mco-ghcnd-task-execution"
}

import {
  to = aws_iam_role_policy_attachment.task_execution
  id = "mco-ghcnd-task-execution/arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

import {
  to = aws_iam_role.task
  id = "mco-ghcnd-task"
}

import {
  to = aws_iam_role_policy.task_s3
  id = "mco-ghcnd-task:s3-access"
}

import {
  to = aws_iam_role.scheduler
  id = "mco-ghcnd-scheduler"
}

import {
  to = aws_iam_role_policy.scheduler
  id = "mco-ghcnd-scheduler:run-ecs-task"
}
