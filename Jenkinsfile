cd ~/Documents/minimal
cat > Jenkinsfile <<'EOF'
pipeline {
  agent any

  environment {
    ANDROID_HOME = "${HOME}/Library/Android/sdk"
    PATH = "${HOME}/Library/Android/sdk/platform-tools:${HOME}/Library/Android/sdk/emulator:${PATH}"
    APPIUM_BIN = "/Users/11424892/.nvm/versions/node/v22.9.0/bin/appium"
    ROBOT_BIN  = "/opt/homebrew/bin/robot"
  }

  stages {
    stage('Checkout Code From Git') {
      steps {
        git branch: 'main',
          url: 'https://github.com/wareejatuphon/minimal-todo-automation.git'
      }
    }

    stage('Verify Tools') {
      steps {
        sh '''
          echo "PATH=$PATH"
          echo "adb=$(which adb || true)"
          echo "robot=$(which robot || true)"
          test -x "$ROBOT_BIN" || (echo "Robot not found at $ROBOT_BIN" && exit 1)
          test -x "$APPIUM_BIN" || (echo "Appium not found at $APPIUM_BIN" && exit 1)
          adb version
          $ROBOT_BIN --version
          $APPIUM_BIN -v
        '''
      }
    }

    stage('Start Emulator') {
      steps {
        sh '''
          echo "Devices:"
          adb devices
          adb devices | grep emulator || (echo "No emulator found. Start emulator before build." && exit 1)
        '''
      }
    }

    stage('Start Appium Server') {
      steps {
        sh '''
          echo "Starting Appium..."
          nohup "$APPIUM_BIN" -p 4723 --session-override > appium.log 2>&1 &
          sleep 5
        '''
      }
    }

    stage('Run Test Automate') {
      steps {
        sh '''
          $ROBOT_BIN minimal.robot
        '''
      }
    }
  }

  post {
    always {
      archiveArtifacts artifacts: '*.html,*.xml,appium.log', fingerprint: true
    }
  }
}
EOF
