pipeline {
    agent any

    environment {
        // Here we link to the secure credentials stored in Jenkins!
        DB_USER = credentials('qa-db-username')
        DB_PASS = credentials('qa-db-password')
    }

    stages {
        stage('Checkout Code') {
            steps {
                git branch: 'main', url: 'https://github.com/your-company/automation-framework.git'
            }
        }

        stage('Install Ruby Dependencies') {
            steps {
                sh 'bundle install'
            }
        }

        stage('Execute Selenium Test Suite') {
            steps {
                // Notice we run Headless and generate an HTML report!
                sh 'bundle exec rspec spec/ --format html --out reports/jenkins_report.html'
            }
        }
    }

    post {
        always {
            // Jenkins will archive the HTML report so management can download it!
            archiveArtifacts artifacts: 'reports/jenkins_report.html', allowEmptyArchive: true
        }
        success {
            echo "The UI Regression Suite Passed! The application is ready for deployment."
        }
        failure {
            echo "The UI Regression Suite Failed! Sending a Slack notification to the engineering team..."
        }
    }
}
