protocol PetProtocol {
    func salvar(pet: Pet)
    func obterTodos() -> [Pet]
}

struct Pet: Codable {
    var id: String
    var petName: String
    var petBreed: String
    var petAge: String
    var petPorte: String
}
