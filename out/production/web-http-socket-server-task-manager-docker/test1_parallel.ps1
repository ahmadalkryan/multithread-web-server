# test_parallel.ps1
Write-Host "🚀 Starting 5 parallel tasks..." -ForegroundColor Green

@(
    "TaskFiboRecursive&35",
    "TaskBubbleSort&9,5,7,1,3",
    "TaskDataAnalysis&10,25,35,5,45",
    "TaskFiboRecursive&30",
    "TaskBubbleSort&100,50,25,75,10"
) | ForEach-Object {
    $currentTask = $_
    Start-Job -ScriptBlock {
        param($task)
        try {
            $result = Invoke-WebRequest -Uri "http://localhost:8000/" -Method POST -Body $task
            Write-Host "✅ Task completed: $($result.Content.Trim())" -ForegroundColor Green
        } catch {
            Write-Host "❌ Task failed: $($_.Exception.Message)" -ForegroundColor Red
        }
    } -ArgumentList $currentTask
}

Write-Host "⏳ Waiting for all parallel tasks to complete..." -ForegroundColor Yellow

# انتظر انتهاء جميع المهام
Get-Job | Wait-Job | Out-Null

Write-Host "🎉 All parallel tasks finished!" -ForegroundColor Cyan

# نظف الوظائف
Get-Job | Remove-Job