pipeline {
  agent any 
  parameters {
    choice(
        name: 'ENVIRONMENT',
        choices: ['dev', 'test','stage', 'prod'],
        description: "select environment"
    )
    choice(
        name: 'ACTION',
        choices: "init\nvalidate\nplan\napply\ndestroy",
        description: "choose terraform workflow"
    )
  }
  environment {
     TF_VAR_env = "${params.ENVIRONMENT}"
     TFVARS_FILE = "${params.ENVIRONMENT}.tfvars"
  }
  stages {
     stage ('init') {
        steps {
          script {
            def bucketMap = [
                 dev:   "uppala-tf-dev",
                 test:  "uppala-tf-test",
                 stage: "uppala-tf-stage",
                 prod:  "uppala-tf-prod"
                   ]

            def bucketName = bucketMap[params.ENVIRONMENT] 
            if (!bucketName) {
                 error "Invalid environment selected: ${params.ENVIRONMENT}"
            }
    
           withCredentials([file(credentialsId: 'gcp_key', variable: 'GOOGLE_CREDS')]) {
             sh """
               export GOOGLE_APPLICATION_CREDENTIALS=$GOOGLE_CREDS 
               terraform init -reconfigure \
                   -backend-config="bucket=${bucketName}" \
                   -backend-config="prefix=${params.ENVIRONMENT}"
              """
             }
           }
        }
     }

     stage ('validate') {
        when {
            expression {
                params.ACTION == "validate"
            }
        }
        steps {
            sh "terraform validate"
        }
     }

     stage ('plan') {
        when {
            expression {
                params.ACTION == "plan"
            }
        }
        steps {
            sh "terraform plan -var-file=${TFVARS_FILE}"
        }
     }

     stage ('apply') {
         when {
            expression {
                params.ACTION == "apply"
            }
        }
        steps {
             timeout (time: 300, unit: 'SECONDS') {
                 input message: 'Are you sure to apply chnages', ok: 'Yes, Deploy', submitter: 'sunisriuppala'
               }
            sh "terraform apply --auto-approve -var-file=${TFVARS_FILE}"
        }
     }

     stage ('destroy') {
        when {
            expression {
                params.ACTION == "destroy"
            }
        }
        steps {
            timeout (time: 300, unit: 'SECONDS') {
                 input message: 'Are you sure to destroy infra', ok: 'Yes, Destroy', submitter: 'sunisriuppala'
               }
            sh "terraform destroy --auto-approve -var-file=${TFVARS_FILE}"
        }
       }
     }
   }

