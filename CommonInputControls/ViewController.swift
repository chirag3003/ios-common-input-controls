//
//  ViewController.swift
//  CommonInputControls
//
//  Created by SDC-USER on 04/08/25.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var sliderLabel: UILabel!
    @IBOutlet weak var switchLabel: UILabel!
    @IBOutlet weak var counter: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func onClick(_ sender: Any, forEvent event: UIEvent) {
        let currCount = Int(counter.text ?? "0") ?? 0
        counter.text = String(currCount + 1)
    }

    @IBAction func onSwitchToggle(_ sender: UISwitch) {
        if sender.isOn {
            switchLabel.text = "On"
        } else {
            switchLabel.text = "Off"
        }
    }
    
    @IBAction func onSliderChange(_ sender: UISlider) {
        sliderLabel.text = String(format: "%.1f", sender.value)
    }
    
    @IBAction func onTap(_ sender: UITapGestureRecognizer) {
        let location  = sender.location(in: view)
        print(location)
        let dot = UIView(frame: CGRect(x: 0, y: 0 , width: 10, height: 10))
        dot.center = location
        dot.backgroundColor = .red
        dot.layer.cornerRadius = 5
        view.addSubview(dot)
    }
}
