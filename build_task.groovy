// Groovy DSL definition for a build task
def buildTask = {
    println "Starting build process..."
    
    // Define task dependencies
    def compileTask = {
        println "Compiling source code..."
        // Simulate compilation
        sleep(1000)
        println "Compilation completed."
    }
    
    def testTask = {
        println "Running tests..."
        // Simulate running tests
        sleep(500)
        println "Tests completed."
    }
    
    def packageTask = {
        println "Packaging application..."
        // Simulate packaging
        sleep(800)
        println "Packaging completed."
    }
    
    // Execute tasks in order
    compileTask()
    testTask()
    packageTask()
    
    println "Build process finished successfully!"
}

// Execute the build task
buildTask()