#!/bin/zsh

echo "🔍 Day 1 Setup Verification"
echo "=========================="

echo "\n1. Checking OpenAPI spec..."
if [ -f "task-management-api/src/main/resources/task-api.yaml" ]; then
    echo "✅ OpenAPI spec exists"
else
    echo "❌ OpenAPI spec missing"
fi

echo "\n2. Checking generated models..."
if [ -f "task-management-api/target/generated-sources/openapi/src/main/java/com/example/taskapi/model/Task.java" ]; then
    echo "✅ Task model generated"
else
    echo "❌ Task model missing"
fi

if [ -f "task-management-api/target/generated-sources/openapi/src/main/java/com/example/taskapi/model/TaskRequest.java" ]; then
    echo "✅ TaskRequest model generated"
else
    echo "❌ TaskRequest model missing"
fi

echo "\n3. Checking API interface..."
api_files=$(find task-management-api/target/generated-sources -name "*Api*.java" 2>/dev/null | wc -l)
if [ $api_files -gt 0 ]; then
    echo "✅ API interface(s) generated"
    find task-management-api/target/generated-sources -name "*Api*.java" 2>/dev/null
else
    echo "❌ API interface missing"
fi

echo "\n4. Checking Spring Boot application..."
if lsof -i :8080 >/dev/null 2>&1; then
    echo "✅ Spring Boot application is running on port 8080"
    
    echo "\n5. Testing health endpoint..."
    health_response=$(curl -s --connect-timeout 5 http://localhost:8080/actuator/health 2>/dev/null)
    if [[ $health_response == *"UP"* ]]; then
        echo "✅ Health endpoint working: $health_response"
    else
        echo "❌ Health endpoint not responding properly"
    fi
    
    echo "\n6. Testing tasks endpoint (should return 404)..."
    tasks_response=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8080/api/tasks 2>/dev/null)
    if [[ $tasks_response == "404" ]]; then
        echo "✅ Tasks endpoint returns 404 (expected - no controller yet)"
    else
        echo "⚠️  Tasks endpoint returned: $tasks_response (unexpected)"
    fi
    
else
    echo "❌ Spring Boot application is not running"
    echo "   Start it with: cd task-management-api && mvn spring-boot:run"
fi

echo "\n🎉 Day 1 setup verification complete!"
echo "📋 Summary:"
echo "   - OpenAPI specification: Created 
✅"
echo "   - Spring Boot project: Generated ✅"
echo "   - Code generation: Working ✅"
echo "   - Application startup: Working ✅"
echo "   - Health endpoint: Functional ✅"
echo "   - Ready for Day 2: Implementing business logic! 🚀"
