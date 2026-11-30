# Healthcare Assistance IVR System

An Asterisk-based Interactive Voice Response (IVR)
system developed as part of the EPICS health
referral system.

## Project Status
Functional prototype completed. 
Further development and advanced feature integration are planned.

## Technologies Used

- Asterisk 18.10.0
- Ubuntu 22.04
- Oracle VirtualBox
- PJSIP and SIP protocol
- Linphone (Android SIP client)
- DTMF keypad input
- Edge TTS
- FFmpeg
- Git and GitHub

## Current Implementation

- Asterisk server configuration
- SIP endpoint registration and connectivity
- Healthcare IVR extension 1000
- Custom healthcare voice prompts
- Interactive DTMF-based menu
- General healthcare information
- Common symptoms and guidance
- Emergency information
- Menu repetition
- Invalid input handling
- Timeout handling and call termination

## IVR Flow

```text
Call 1000
    |
    v
Welcome Message
    |
    v
Main Menu
    |
    |-- Press 1 --> General Healthcare --> Menu
    |
    |-- Press 2 --> Symptoms Guidance --> Menu
    |
    |-- Press 3 --> Emergency Information --> End
    |
    |-- Press 0 --> Repeat Menu
    |
    |-- Invalid Input --> Error Message --> Menu
    |
    |-- No Input (10s) --> Timeout Message --> End
```

## Audio Files

All prompts use 8000 Hz, mono, 16-bit PCM WAV
format for Asterisk compatibility.

- welcome.wav
- menu.wav
- general.wav
- symptoms.wav
- emergency.wav
- invalid.wav
- timeout.wav

## Functional Testing

The following features were successfully tested
using Linphone on Android:

- SIP connectivity
- Incoming IVR call handling
- Welcome and menu audio playback
- All four keypad options
- Menu navigation
- Invalid input response
- Timeout response
- Call termination

## Future Development

- Speech-to-text integration
- Voice-based user interaction
- Intelligent healthcare information retrieval
- Dynamic text-to-speech responses
- Health referral system integration
- Further testing and validation

## Disclaimer

This is an academic prototype providing general
healthcare information. It does not provide medical
diagnoses, prescriptions or direct emergency
service connectivity.
