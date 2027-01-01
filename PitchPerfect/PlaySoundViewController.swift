//
//  PlaySoundViewController.swift
//  PitchPerfect2
//
//  Created by Olena Rostovtseva on 2/1/20.
//  Copyright © 2020 Udacity. All rights reserved.
//

import UIKit
import AVFoundation

class PlaySoundViewController: UIViewController {
    
    var recordedAudioURL:URL!
    var audioFile:AVAudioFile!
    var audioEngine:AVAudioEngine!
    var audioPlayerNode: AVAudioPlayerNode!
    var stopTimer: Timer!

    enum ButtonType: Int {
        case slow = 0, fast, chipmunk, vader, echo, reverb, original
    }
    
    @IBOutlet weak var snailButton: UIButton!
    @IBOutlet weak var chipmunkButton: UIButton!
    @IBOutlet weak var rabbitButton: UIButton!
    @IBOutlet weak var vaderButton: UIButton!
    @IBOutlet weak var echoButton: UIButton!
    @IBOutlet weak var reverbButton: UIButton!
    @IBOutlet weak var speedSlider: UISlider!
    @IBOutlet weak var pitchSlider: UISlider!
    @IBOutlet weak var originalButton: UIButton!
    @IBOutlet weak var stopButton: UIButton!

    override func viewDidLoad() {
        super.viewDidLoad()
        setupAudio()
        print(recordedAudioURL.absoluteString)
    }
    
    override func viewWillAppear(_ animated: Bool) {
        configureUI(.notPlaying)
    }

    @IBAction func playSoundForButton(_ sender: UIButton) {
        let rate = speedSlider.value
        let pitch = pitchSlider.value
        switch(ButtonType(rawValue: sender.tag)!) {
        case .slow:
            playSound(rate: 0.5 * rate, pitch: pitch)
        case .fast:
            playSound(rate: 1.5 * rate, pitch: pitch)
        case .chipmunk:
            playSound(rate: rate, pitch: pitch + 1000)
        case .vader:
            playSound(rate: rate, pitch: pitch - 1000)
        case .echo:
            playSound(rate: rate, pitch: pitch, echo: true)
        case .reverb:
            playSound(rate: rate, pitch: pitch, reverb: true)
        case .original:
            playSound()
        }

        configureUI(.playing)
    }

    @IBAction func stopButtonPressed(_ sender: AnyObject) {
        stopAudio()
    }

}
