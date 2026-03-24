import UIKit

class PetDetailsViewController: UIViewController {
    
    var petId: String?
    
    weak var delegate: PetDetailsViewControllerDelegate?
    
    private lazy var deletePetButton: UIButton = {
        let view = UIButton(frame: .zero)
        view.setTitle("Excluir Pet", for: .normal)
        view.backgroundColor = .red
        view.tintColor = .white
        view.layer.cornerRadius = 15
        view.translatesAutoresizingMaskIntoConstraints = false
        view.addTarget(self, action: #selector(deletePetTapped), for: .touchUpInside)
        return view
    }()
    
    private lazy var detailsPetTitle: UILabel = {
        let view = UILabel(frame: .zero)
        view.text = "Conheça o Pet"
        view.textColor = UIColor(named: "LabelColor")
        view.textAlignment = .center
        view.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var petImage: UIImageView = {
        let view = UIImageView(frame: .zero)
        view.image = UIImage(named: "profileImage")
        view.layer.cornerRadius = 15
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    lazy var petName: UILabel = {
        let view = UILabel(frame: .zero)
        view.text = "Júnior Alfredo Gomes"
        view.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        view.numberOfLines = 0
        view.lineBreakMode = .byWordWrapping
        view.textAlignment = .center
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var anyPetInformarions: UILabel = {
        let view = UILabel(frame: .zero)
        view.text = "Algumas Informações do Pet:"
        view.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        view.numberOfLines = 0
        view.lineBreakMode = .byWordWrapping
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    lazy var petInformation: UILabel = {
        let view = UILabel(frame: .zero)
        view.text = "Pet Description."
        view.font = UIFont.systemFont(ofSize: 17, weight: .regular)
        view.numberOfLines = 0
        view.lineBreakMode = .byWordWrapping
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var favoritePet: UIButton = {
        let view = UIButton(frame: .zero)
        view.setImage(UIImage(named: "heart"), for: .normal)
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    private lazy var goToChat: UIButton = {
        let view = UIButton(frame: .zero)
        view.setTitle("Converse com o dono", for: .normal)
        view.backgroundColor = .orange
        view.tintColor = .white
        view.layer.cornerRadius = 15
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        viewConfiguration()
        constraintsConfiguration()
    }
    
    func viewConfiguration() {
        view.backgroundColor = UIColor(named: "ScreenBackgroundColor")
        view.addSubview(detailsPetTitle)
        view.addSubview(petImage)
        view.addSubview(petName)
        view.addSubview(anyPetInformarions)
        view.addSubview(petInformation)
        view.addSubview(favoritePet)
        view.addSubview(goToChat)
        view.addSubview(deletePetButton)
    }
    
    func constraintsConfiguration() {
        NSLayoutConstraint.activate([
            detailsPetTitle.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            detailsPetTitle.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            detailsPetTitle.topAnchor.constraint(equalTo: view.topAnchor, constant: 20),
            
            petImage.topAnchor.constraint(equalTo: detailsPetTitle.bottomAnchor, constant: 25),
            petImage.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 50),
            petImage.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -50),
            petImage.heightAnchor.constraint(equalToConstant: 260),
            
            petName.topAnchor.constraint(equalTo: petImage.bottomAnchor, constant: 17),
            petName.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            petName.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            
            anyPetInformarions.topAnchor.constraint(equalTo: petName.bottomAnchor, constant: 17),
            anyPetInformarions.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 50),
            anyPetInformarions.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            petInformation.topAnchor.constraint(equalTo: anyPetInformarions.bottomAnchor, constant: 15),
            petInformation.leadingAnchor.constraint(equalTo: anyPetInformarions.leadingAnchor),
            petInformation.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            
            goToChat.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50),
            goToChat.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            goToChat.heightAnchor.constraint(equalToConstant: 45),
            goToChat.widthAnchor.constraint(equalToConstant: 220),
            
            deletePetButton.bottomAnchor.constraint(equalTo: goToChat.topAnchor, constant: -15),
            deletePetButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 30),
            deletePetButton.heightAnchor.constraint(equalToConstant: 45),
            deletePetButton.widthAnchor.constraint(equalToConstant: 220),
            
            favoritePet.centerYAnchor.constraint(equalTo: goToChat.centerYAnchor),
            favoritePet.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -30),
            
        ])
    }
    
    func configureItems(petName: String, petInformation: String, petId: String) {
        self.petName.text = petName
        self.petInformation.text = petInformation
        self.petId = petId
    }
    
    @objc func deletePetTapped() {
        let alert = UIAlertController(
            title: "Excluir Pet",
            message: "Tem certeza de que deseja excluir este pet?",
            preferredStyle: .alert
        )
        
        let cancelAction = UIAlertAction(title: "Cancelar", style: .cancel, handler: nil)
        let deleteAction = UIAlertAction(title: "Excluir", style: .destructive) { [weak self] _ in
            self?.deletePet()
        }
        
        alert.addAction(cancelAction)
        alert.addAction(deleteAction)
        
        present(alert, animated: true, completion: nil)
    }
    
    private func deletePet() {
        guard let petId = petId else {
            print("ID do pet não encontrado")
            return
        }
        
        performPetDeletion(petId: petId) { [weak self] success in
            if success {
                self?.delegate?.petWasDeleted(petId: petId)
                
                DispatchQueue.main.async {
                    self?.dismiss(animated: true)
                }
            } else {
                let errorAlert = UIAlertController(
                    title: "Erro",
                    message: "Não foi possível excluir o pet. Tente novamente.",
                    preferredStyle: .alert
                )
                errorAlert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
                self?.present(errorAlert, animated: true, completion: nil)
            }
        }
    }
    
    private func performPetDeletion(petId: String, completion: @escaping (Bool) -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            completion(true)
        }
    }
}

protocol PetDetailsViewControllerDelegate: AnyObject {
    func petWasDeleted(petId: String)
}
