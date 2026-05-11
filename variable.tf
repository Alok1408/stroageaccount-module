variable "rg" {
    type = map(object ({
        name = string
        location = string
        storage_name = string
    }))
}
