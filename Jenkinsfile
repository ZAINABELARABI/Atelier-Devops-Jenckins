pipeline {
    agent any

    environment {
        DOCKER_IMAGE = "zelarabi/tp-devops:latest"
    }

    stages {
        stage('Nettoyage') {
            steps {
                // Supprimer les anciens conteneurs pour libérer le port 213
                sh 'docker rm -f mon-app-container || true'
                sh 'docker rm -f arbiter || true'
            }
        }

        stage('Build Image') {
            steps {
                // Créer le fichier HTML dynamiquement
                sh "echo '<h1>Succes ! TP de Zainab sur le port 213</h1>' > index.html"
                // Construit l'image Docker localement
                sh "docker build -t ${DOCKER_IMAGE} ."
            }
        }

        stage('Deploy Local') {
            steps {
                // Lancer l'application sur le port 213
                sh "docker run -d --name mon-app-container -p 213:80 ${DOCKER_IMAGE}"
            }
        }
    }
}
