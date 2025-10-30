// Advanced Groovy DSL definition for a build task
class BuildTask {
    def name
    def actions = []
    
    BuildTask(String name) {
        this.name = name
    }
    
    def doFirst(Closure action) {
        actions.add(0, action)
    }
    
    def doLast(Closure action) {
        actions.add(action)
    }
    
    def execute() {
        println "Executing build task: ${name}"
        actions.each { action ->
            action()
        }
        println "Task ${name} completed!"
    }
}

// Create a build task using the DSL
def compile = new BuildTask("compile")
compile.doFirst {
    println "Preparing compilation environment..."
}
compile.doLast {
    println "Compiling Java source files..."
    // Simulate compilation work
    sleep(500)
    println "Compilation finished."
}

def test = new BuildTask("test")
test.doFirst {
    println "Setting up test environment..."
}
test.doLast {
    println "Running unit tests..."
    // Simulate test execution
    sleep(700)
    println "Tests completed."
}

def build = new BuildTask("build")
build.doFirst {
    println "Starting build pipeline..."
}
build.doLast {
    compile.execute()
    test.execute()
    println "Build pipeline finished!"
}

// Execute the main build task
build.execute()