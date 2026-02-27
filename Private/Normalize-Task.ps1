function Normalize-Task {
    param (
        [Parameter(Mandatory=$true, ValueFromPipeline=$true)]
        $InputObject
    )

    process {
        [PSCustomObject]@{
            Id               = [int]$InputObject.Id
            Title            = [string]$InputObject.Title
            Topic            = [string]$InputObject.Topic
            Difficulty       = [int]$InputObject.Difficulty
            Task             = [string]$InputObject.Task
            Hint             = [string]$InputObject.Hint
            OutputExample    = [string]$InputObject.OutputExample
            EstimatedTimeMin = [int]$InputObject.EstimatedTimeMin
            Author           = [string]$InputObject.Author
        }
    }
}