//
//  ViewController.swift
//  weather_app
//
//  Created by Райымбек Есетов on 02.09.2025.
//
import UIKit

class ViewController: UIViewController {
    
    // создаём элементы
    private let cityLabel: UILabel = {
        let label = UILabel()
        label.text = "City"
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let temperatureLabel: UILabel = {
        let label = UILabel()
        label.text = "0°C"
        label.font = UIFont.systemFont(ofSize: 40, weight: .semibold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let descriptionLabel: UILabel = {
        let label = UILabel()
        label.text = "Description"
        label.font = UIFont.systemFont(ofSize: 20, weight: .regular)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        // добавляем на экран
        view.addSubview(cityLabel)
        view.addSubview(temperatureLabel)
        view.addSubview(descriptionLabel)
        
        setupConstraints()
        
        // тестируем API
        NetworkManager.shared.fetchWeather(for: "Almaty") { [weak self] weather in
            DispatchQueue.main.async {
                if let weather = weather {
                    self?.cityLabel.text = weather.city
                    self?.temperatureLabel.text = "\(weather.temperature)°C"
                    self?.descriptionLabel.text = weather.description
                } else {
                    self?.cityLabel.text = "Ошибка"
                }
            }
        }
    }
    
    private func setupConstraints() {
        NSLayoutConstraint.activate([
            cityLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cityLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50),
            
            temperatureLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            temperatureLabel.topAnchor.constraint(equalTo: cityLabel.bottomAnchor, constant: 20),
            
            descriptionLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            descriptionLabel.topAnchor.constraint(equalTo: temperatureLabel.bottomAnchor, constant: 20)
        ])
    }
}

