//
//  ViewController.swift
//  testCoreML
//
//  Created by AhmadALshafei on 9/26/25.
//

import UIKit
import CoreML
import Vision

class ViewController: UIViewController, UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    
    @IBOutlet var imageView: UIImageView!
    
    @IBOutlet weak var scrollView: UIScrollView!
    @IBOutlet weak var top1: UILabel!
    @IBOutlet weak var top2: UILabel!
    @IBOutlet weak var top3: UILabel!
    
    @IBOutlet weak var label1: UILabel!
    
    @IBOutlet weak var label2: UILabel!
    
    @IBOutlet weak var myView: UIView!
    
    
    let imagePeker = UIImagePickerController()
    let imagePeker2 = UIImagePickerController()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // خلفية
        imageView.image = UIImage(named: "Background")
        imageView.frame = view.bounds
        imageView.contentMode = .scaleAspectFill
        
        // شكل myView
        myView.layer.cornerRadius = 15        // الحواف مدورة
        myView.layer.borderWidth = 1          // سمك البوردر
        myView.layer.borderColor = UIColor.lightGray.cgColor
        
        // Shadow
        myView.layer.shadowColor = UIColor.black.cgColor
        myView.layer.shadowOpacity = 0.2      // شفافية الشادو
        myView.layer.shadowOffset = CGSize(width: 0, height: 4) // اتجاه الشادو
        myView.layer.shadowRadius = 6         // نعومة الشادو
        
        // تحسين الأداء مع الشادو
        myView.layer.masksToBounds = false
        UserDefaults.standard.set(["en"], forKey: "AppleLanguages")
        UserDefaults.standard.synchronize()

        // باقي الكود بتاعك…
        scrollView.isHidden = true
        imagePeker.delegate = self
        imagePeker2.delegate = self
        imagePeker.sourceType = .camera
        imagePeker2.sourceType = .photoLibrary
        imagePeker.allowsEditing = true
        imagePeker2.allowsEditing = true
    }

    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        label1.isHidden = true
        label2.isHidden = true
        imageView.contentMode = .scaleAspectFit

        if let userpickedImage = info[.originalImage] as? UIImage {
            imageView.image = userpickedImage
            
            guard let ciimage = CIImage(image: userpickedImage) else {
                fatalError("Error in convert to CIImage")
            }
            detect(image: ciimage)
        }
        picker.dismiss(animated: true, completion: nil)
    }
    
    func detect(image: CIImage) {
        guard let model = try? VNCoreMLModel(for: Inceptionv3(configuration: MLModelConfiguration()).model) else {
            fatalError("Loading CoreML model failed")
        }
        
        let request = VNCoreMLRequest(model: model) { (request, error) in
            guard let results = request.results as? [VNClassificationObservation] else {
                fatalError("Error in getting result")
            }
            
            DispatchQueue.main.async {
                self.scrollView.isHidden = false
                self.scrollView.layer.cornerRadius = 10
                let topResults = results.prefix(3)
                let labels = [self.top1, self.top2, self.top3]
                
                for (index, result) in topResults.enumerated() {
                    let confidence = String(format: "%.2f", result.confidence * 100)
                    labels[index]?.text = "\(result.identifier) : \(confidence)%"
                }
                
                // لو عدد النتائج أقل من 3 فضّي الباقي
                if topResults.count < 3 {
                    for i in topResults.count..<3 {
                        labels[i]?.text = ""
                    }
                }
            }
        }
        
        let handler = VNImageRequestHandler(ciImage: image)
        do {
            try handler.perform([request])
        } catch {
            print("Error performing CoreML request: \(error)")
        }
    }
    
    @IBAction func cameraButton(_ sender: UIButton) {
        present(imagePeker, animated: true, completion: nil)
    }
    
    @IBAction func photoButton(_ sender: UIButton) {
        present(imagePeker2, animated: true, completion: nil)
    }
    
    @IBAction func settingButton(_ sender: UIButton) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let settingsVC = storyboard.instantiateViewController(withIdentifier: "settingTableViewController") as? settingTableViewController {
            
            // خليها sheet مش fullscreen
            settingsVC.modalPresentationStyle = .pageSheet
            
            if let sheet = settingsVC.sheetPresentationController {
                // هنا تقدر تتحكم في شكل الـ sheet
                sheet.detents = [.medium(), .large()] // يفتح نص الشاشة أو فلها
                sheet.prefersGrabberVisible = true    // يظهر الخط الصغير اللي فوق للسحب
            }
            
            present(settingsVC, animated: true, completion: nil)
        }
    }


}
