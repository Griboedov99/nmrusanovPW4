//
//  WishEventCreationDelegate.swift
//  nmrusanovPW2
//
//  Created by Nick on 25.03.2026.
//


import UIKit

protocol WishEventCreationDelegate: AnyObject {
    func didCreateEvent(_ event: WishEventModel)
}

final class WishEventCreationViewController: UIViewController {
    
    private enum Constants {
        static let horizontalInset: CGFloat = 16
        static let topInset: CGFloat = 20
        static let spacing: CGFloat = 12
        static let buttonHeight: CGFloat = 50
        static let fieldHeight: CGFloat = 44
        static let cornerRadius: CGFloat = 16
    }
    
    weak var delegate: WishEventCreationDelegate?
    
    private let calendarManager: CalendarManaging = CalendarManager()
    
    private let scrollView = UIScrollView()
    private let contentView = UIView()
    
    private let titleLabel = UILabel()
    private let titleTextField = UITextField()
    private let descriptionLabel = UILabel()
    private let descriptionTextField = UITextField()
    private let startDateLabel = UILabel()
    private let startDateTextField = UITextField()
    private let endDateLabel = UILabel()
    private let endDateTextField = UITextField()
    
    private let createButton = UIButton(type: .system)
    private let cancelButton = UIButton(type: .system)
    
    private let startDatePicker = UIDatePicker()
    private let endDatePicker = UIDatePicker()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
        configurePickers()
        configureKeyboardToolbar()
        fillCurrentDates()
    }
    
    private func configureUI() {
        view.backgroundColor = .systemBackground
        title = "New Event"
        
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            title: "Close",
            style: .plain,
            target: self,
            action: #selector(closeTapped)
        )
        
        view.addSubview(scrollView)
        scrollView.pinTop(to: view.safeAreaLayoutGuide.topAnchor)
        scrollView.pinBottom(to: view.bottomAnchor)
        scrollView.pinHorizontal(to: view)
        
        scrollView.addSubview(contentView)
        contentView.pin(to: scrollView)
        contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor).isActive = true
        
        configureTitleSection()
        configureDescriptionSection()
        configureStartDateSection()
        configureEndDateSection()
        configureButtons()
    }
    
    private func configureTitleSection() {
        titleLabel.text = "Title"
        titleLabel.font = .boldSystemFont(ofSize: 16)
        
        titleTextField.placeholder = "Enter event title"
        titleTextField.borderStyle = .roundedRect
        
        contentView.addSubview(titleLabel)
        contentView.addSubview(titleTextField)
        
        titleLabel.pinTop(to: contentView, Constants.topInset)
        titleLabel.pinLeft(to: contentView, Constants.horizontalInset)
        titleLabel.pinRight(to: contentView, Constants.horizontalInset)
        
        titleTextField.pinTop(to: titleLabel.bottomAnchor, 8)
        titleTextField.pinLeft(to: contentView, Constants.horizontalInset)
        titleTextField.pinRight(to: contentView, Constants.horizontalInset)
        titleTextField.setHeight(Constants.fieldHeight)
    }
    
    private func configureDescriptionSection() {
        descriptionLabel.text = "Description"
        descriptionLabel.font = .boldSystemFont(ofSize: 16)
        
        descriptionTextField.placeholder = "Enter event description"
        descriptionTextField.borderStyle = .roundedRect
        
        contentView.addSubview(descriptionLabel)
        contentView.addSubview(descriptionTextField)
        
        descriptionLabel.pinTop(to: titleTextField.bottomAnchor, Constants.spacing)
        descriptionLabel.pinLeft(to: contentView, Constants.horizontalInset)
        descriptionLabel.pinRight(to: contentView, Constants.horizontalInset)
        
        descriptionTextField.pinTop(to: descriptionLabel.bottomAnchor, 8)
        descriptionTextField.pinLeft(to: contentView, Constants.horizontalInset)
        descriptionTextField.pinRight(to: contentView, Constants.horizontalInset)
        descriptionTextField.setHeight(Constants.fieldHeight)
    }
    
    private func configureStartDateSection() {
        startDateLabel.text = "Start Date"
        startDateLabel.font = .boldSystemFont(ofSize: 16)
        
        startDateTextField.borderStyle = .roundedRect
        
        contentView.addSubview(startDateLabel)
        contentView.addSubview(startDateTextField)
        
        startDateLabel.pinTop(to: descriptionTextField.bottomAnchor, Constants.spacing)
        startDateLabel.pinLeft(to: contentView, Constants.horizontalInset)
        startDateLabel.pinRight(to: contentView, Constants.horizontalInset)
        
        startDateTextField.pinTop(to: startDateLabel.bottomAnchor, 8)
        startDateTextField.pinLeft(to: contentView, Constants.horizontalInset)
        startDateTextField.pinRight(to: contentView, Constants.horizontalInset)
        startDateTextField.setHeight(Constants.fieldHeight)
    }
    
    private func configureEndDateSection() {
        endDateLabel.text = "End Date"
        endDateLabel.font = .boldSystemFont(ofSize: 16)
        
        endDateTextField.borderStyle = .roundedRect
        
        contentView.addSubview(endDateLabel)
        contentView.addSubview(endDateTextField)
        
        endDateLabel.pinTop(to: startDateTextField.bottomAnchor, Constants.spacing)
        endDateLabel.pinLeft(to: contentView, Constants.horizontalInset)
        endDateLabel.pinRight(to: contentView, Constants.horizontalInset)
        
        endDateTextField.pinTop(to: endDateLabel.bottomAnchor, 8)
        endDateTextField.pinLeft(to: contentView, Constants.horizontalInset)
        endDateTextField.pinRight(to: contentView, Constants.horizontalInset)
        endDateTextField.setHeight(Constants.fieldHeight)
    }
    
    private func configureButtons() {
        createButton.setTitle("Create Event", for: .normal)
        createButton.setTitleColor(.white, for: .normal)
        createButton.backgroundColor = .systemBlue
        createButton.layer.cornerRadius = Constants.cornerRadius
        createButton.addTarget(self, action: #selector(createTapped), for: .touchUpInside)
        
        cancelButton.setTitle("Cancel", for: .normal)
        cancelButton.setTitleColor(.systemRed, for: .normal)
        cancelButton.backgroundColor = .systemGray6
        cancelButton.layer.cornerRadius = Constants.cornerRadius
        cancelButton.addTarget(self, action: #selector(closeTapped), for: .touchUpInside)
        
        contentView.addSubview(createButton)
        contentView.addSubview(cancelButton)
        
        createButton.pinTop(to: endDateTextField.bottomAnchor, 24)
        createButton.pinLeft(to: contentView, Constants.horizontalInset)
        createButton.pinRight(to: contentView, Constants.horizontalInset)
        createButton.setHeight(Constants.buttonHeight)
        
        cancelButton.pinTop(to: createButton.bottomAnchor, 12)
        cancelButton.pinLeft(to: contentView, Constants.horizontalInset)
        cancelButton.pinRight(to: contentView, Constants.horizontalInset)
        cancelButton.setHeight(Constants.buttonHeight)
        cancelButton.pinBottom(to: contentView, 24, .lsOE)
    }
    
    private func configurePickers() {
        startDatePicker.datePickerMode = .dateAndTime
        endDatePicker.datePickerMode = .dateAndTime
        
        if #available(iOS 13.4, *) {
            startDatePicker.preferredDatePickerStyle = .wheels
            endDatePicker.preferredDatePickerStyle = .wheels
        }
        
        startDateTextField.inputView = startDatePicker
        endDateTextField.inputView = endDatePicker
        
        startDatePicker.addTarget(self, action: #selector(startDateChanged), for: .valueChanged)
        endDatePicker.addTarget(self, action: #selector(endDateChanged), for: .valueChanged)
    }
    
    private func configureKeyboardToolbar() {
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        
        let flexible = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let done = UIBarButtonItem(title: "Done", style: .done, target: self, action: #selector(doneInput))
        
        toolbar.items = [flexible, done]
        
        startDateTextField.inputAccessoryView = toolbar
        endDateTextField.inputAccessoryView = toolbar
    }
    
    private func fillCurrentDates() {
        startDatePicker.date = Date()
        endDatePicker.date = Date().addingTimeInterval(3600)
        
        startDateTextField.text = formatDate(startDatePicker.date)
        endDateTextField.text = formatDate(endDatePicker.date)
    }
    
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy HH:mm"
        return formatter.string(from: date)
    }
    
    private func showAlert(title: String, message: String, dismissAfterAction: Bool = false) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let action = UIAlertAction(title: "OK", style: .default) { [weak self] _ in
            if dismissAfterAction {
                self?.dismiss(animated: true)
            }
        }
        alert.addAction(action)
        present(alert, animated: true)
    }
    
    @objc private func startDateChanged() {
        startDateTextField.text = formatDate(startDatePicker.date)
    }
    
    @objc private func endDateChanged() {
        endDateTextField.text = formatDate(endDatePicker.date)
    }
    
    @objc private func doneInput() {
        view.endEditing(true)
    }
    
    @objc private func closeTapped() {
        dismiss(animated: true)
    }
    
    @objc private func createTapped() {
        let title = titleTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let description = descriptionTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let startDateText = startDateTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        let endDateText = endDateTextField.text?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        
        guard !title.isEmpty,
              !description.isEmpty,
              !startDateText.isEmpty,
              !endDateText.isEmpty,
              endDatePicker.date > startDatePicker.date else {
            showAlert(
                title: "Error",
                message: "Please fill in all fields and make sure end date is later than start date."
            )
            return
        }
        
        let wishEvent = WishEventModel(
            title: title,
            description: description,
            startDate: startDateText,
            endDate: endDateText
        )
        
        let calendarEvent = CalendarEventModel(
            title: title,
            startDate: startDatePicker.date,
            endDate: endDatePicker.date,
            note: description
        )
        
        calendarManager.create(eventModel: calendarEvent) { [weak self] isCreated in
            DispatchQueue.main.async {
                guard let self = self else { return }
                
                if isCreated {
                    self.delegate?.didCreateEvent(wishEvent)
                    self.showAlert(
                        title: "Success",
                        message: "The event was added to your app and system calendar.",
                        dismissAfterAction: true
                    )
                } else {
                    self.showAlert(
                        title: "Calendar Access Error",
                        message: "The event could not be added to the system calendar. Please check calendar permissions."
                    )
                }
            }
        }
    }
}
