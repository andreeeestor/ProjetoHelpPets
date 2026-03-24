import UIKit
import FirebaseAuth
import FirebaseDatabase

extension ProfileViewController {
    
    func loadProfile() {
        let ref = Database.database().reference()
        ref.child("User").child(Auth.auth().currentUser!.uid).observeSingleEvent(of: .value, with: {snapshot in
            guard let value = snapshot.value as? [String:Any] else {
                return
            }
            
            let userObject: [String:Any] = value["Dados"] as! [String:Any]
            self.userName.text = userObject["Nome"] as? String ?? ""
            self.emailTextField.text = userObject["Email"] as? String ?? ""
        })
    }
    func alert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let action = UIAlertAction(title: "Ok", style: .default)
        alert.addAction(action)
        present(alert, animated: true)
    }

    @objc func deleteUserAccount() {
        let alert = UIAlertController(title: "Deletar", message: "Deseja deletar sua conta? Digite sua senha para confirmar.", preferredStyle: .alert)

        alert.addTextField { field in
            field.placeholder = "Digite sua senha"
            field.isSecureTextEntry = true
            field.returnKeyType = .continue
        }

        let confirmAction = UIAlertAction(title: "Ok", style: .destructive) { _ in
            guard let fieldPassword = alert.textFields?.first,
                  let userPassword = fieldPassword.text,
                  !userPassword.isEmpty else {
                self.alert(title: "Erro", message: "Por favor, insira sua senha.")
                return
            }

            guard let currentUser = Auth.auth().currentUser else {
                self.alert(title: "Erro", message: "Usuário não autenticado.")
                return
            }

            // Recupera o e-mail do usuário para reautenticação
            let email = currentUser.email

            // Reautentica o usuário
            let credential = EmailAuthProvider.credential(withEmail: email!, password: userPassword)
            currentUser.reauthenticate(with: credential) { _, error in
                if let error = error {
                    self.alert(title: "Erro", message: "Erro ao autenticar: \(error.localizedDescription)")
                    return
                }

                // Remove os dados do Firebase Database
                let ref = Database.database().reference()
                ref.child("User").child(currentUser.uid).removeValue { error, _ in
                    if let error = error {
                        self.alert(title: "Erro", message: "Erro ao remover dados: \(error.localizedDescription)")
                        return
                    }

                    // Exclui a conta do Firebase Authentication
                    currentUser.delete { error in
                        if let error = error {
                            self.alert(title: "Erro", message: "Erro ao deletar conta: \(error.localizedDescription)")
                        } else {
                            let alertConfirmation = UIAlertController(
                                title: "Conta Deletada",
                                message: "Sua conta foi deletada com sucesso. Você será redirecionado para a tela de registro.",
                                preferredStyle: .alert
                            )
                            let action = UIAlertAction(title: "Ok", style: .default) { _ in
                                self.goToRegister()
                            }
                            alertConfirmation.addAction(action)
                            self.present(alertConfirmation, animated: true)
                        }
                    }
                }
            }
        }

        let cancelAction = UIAlertAction(title: "Cancelar", style: .cancel)
        alert.addAction(confirmAction)
        alert.addAction(cancelAction)
        present(alert, animated: true)
    }

    @objc func goToRegister() {
        let vc = RegisterViewController()
        vc.modalPresentationStyle = .fullScreen
        self.present(vc, animated: true)
    }
}
