param(
    [string]$Image = "ubuntu:22.04",
    [string]$ContainerName = "lorelei-try-patch"
)

docker run --rm -it `
    --name $ContainerName `
    -v "${PSScriptRoot}:/home/user/docker" `
    -w /home/user/docker `
    $Image bash
