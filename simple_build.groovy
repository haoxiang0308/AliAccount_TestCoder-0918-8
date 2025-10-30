// Simple Groovy DSL for build tasks using builder pattern
def build = { config ->
    println "Build configuration: ${config.name}"
    
    // Define default tasks
    def tasks = [
        clean: { println "Cleaning build directory..." },
        compile: { 
            println "Compiling source code..."
            sleep(300)
            println "Compilation done."
        },
        test: { 
            println "Running tests..."
            sleep(400)
            println "Tests passed."
        },
        package: { 
            println "Packaging application..."
            sleep(500)
            println "Packaging done."
        },
        deploy: { 
            println "Deploying application..."
            sleep(600)
            println "Deployment complete."
        }
    ]
    
    // Execute specified tasks
    config.tasks.each { taskName ->
        if (tasks[taskName]) {
            tasks[taskName]()
        } else {
            println "Unknown task: ${taskName}"
        }
    }
    
    println "Build completed!"
}

// Example usage of the build DSL
build(name: "MyApp Build", tasks: ["clean", "compile", "test", "package"])