# Transcutaneous Electrical Nerve Stimulation (TENS) Device

A portable, microcontroller-based **Transcutaneous Electrical Nerve Stimulation (TENS)** prototype designed and implemented for non-pharmacological pain relief, developed as a graduation project in Biomedical Electronics Engineering at the University of Aleppo.

<p align="center">
  <a href="images/3d.gif">
    <img src="images/thumbs/3d.gif" alt="TENS Prototype Demo" width="75%">
  </a><br>
  <sub><b>3D Prototype Demo</b> — click here to view full resolution</sub>
</p>

---

## Prototype Showcase

<p align="center">
  <a href="images/1.png">
    <img src="images/thumbs/1.jpg" alt="Showcase View" width="75%">
  </a><br>
  <sub><b>Showcase View</b> — click here to view full resolution</sub>
</p>

<table>
  <tr>
    <td align="center" width="50%">
      <a href="images/2.png">
        <img src="images/thumbs/2.jpg" alt="Back View" width="100%">
      </a><br>
      <sub><b>Back View</b> — click here to view full resolution</sub>
    </td>
    <td align="center" width="50%">
      <a href="images/3.png">
        <img src="images/thumbs/3.jpg" alt="Front View" width="100%">
      </a><br>
      <sub><b>Front View</b> — click here to view full resolution</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%" valign="top">
      <a href="images/4.png">
        <img src="images/thumbs/4.jpg" alt="Detailed View" width="100%">
      </a><br>
      <sub><b>Detailed View</b> — click here to view full resolution</sub><br>
      <sub><b>A:</b> Variable resistor controlling current intensity.<br><sub>هي المقاومة المتغيرة التي تتحكم في شدة التيار.</sub></sub><br>
      <sub><b>B:</b> Rotary Encoder controlling all parameters.<br><sub>هو Rotary Encoder يتحكم بضبط كافة البرامترات.</sub></sub><br>
      <sub><b>C:</b> Circuit power switch.<br><sub>هو مفتاح تشغيل الدارة.</sub></sub>
    </td>
    <td align="center" width="50%" valign="top">
      <a href="images/5.png">
        <img src="images/thumbs/5.jpg" alt="High-Voltage Boost & Stimulation Unit" width="100%">
      </a><br>
      <sub><b>5.png</b> — click here to view full resolution</sub><br>
      <sub>Shows the voltage boost unit and stimulation unit, where <b>E</b> represents the voltage boost unit and <b>D</b> represents the stimulation circuit.<br><sub>صورة تبين وحدة رفع الجهد ووحدة التنبيه، حيث E تمثل وحدة رفع الجهد و D تمثل دارة التنبيه.</sub></sub>
    </td>
  </tr>
</table>

---

## Circuit Diagrams

<table>
  <tr>
    <td align="center" width="33.33%">
      <a href="hardware/circuit-diagram-1.png">
        <img src="hardware/thumbs/circuit-diagram-1.jpg" alt="Circuit Diagram 1" width="100%">
      </a><br>
      <sub><b>Circuit Diagram 1</b> — click here to view full resolution</sub>
    </td>
    <td align="center" width="33.33%">
      <a href="hardware/circuit-diagram-2.png">
        <img src="hardware/thumbs/circuit-diagram-2.jpg" alt="Circuit Diagram 2" width="100%">
      </a><br>
      <sub><b>Circuit Diagram 2</b> — click here to view full resolution</sub>
    </td>
    <td align="center" width="33.33%">
      <a href="hardware/circuit-diagram-3.png">
        <img src="hardware/thumbs/circuit-diagram-3.jpg" alt="Circuit Diagram 3" width="100%">
      </a><br>
      <sub><b>Circuit Diagram 3</b> — click here to view full resolution</sub>
    </td>
  </tr>
</table>

- **PCB Layout & Hardware Files:** [View in `hardware/`](https://github.com/ali200105/ESP32-TENS-Pain-Relief-Device/tree/main/hardware)

---

## PCB Diagram

<p align="center">
  <a href="hardware/PCB-diagram.png">
    <img src="hardware/thumbs/PCB-diagram.jpg" alt="PCB diagram" width="85%">
  </a><br>
  <sub><b>PCB diagram</b> — click here to view full resolution</sub>
</p>

---

## Circuit Working Principle

The circuit first steps up a **12 V** supply to a variable high voltage reaching approximately **100 V**. This stepped-up output is then fed into an **H-Bridge** stage to generate a **Biphasic Symmetrical Waveform**, which is the most widely used waveform in electrical stimulation.

* **H-Bridge & Timing Control:** The H-Bridge receives its control signals (pulse width, frequency, and active duration) from the **ESP32** microcontroller, and its output drives **four MOSFETs** to deliver stimulation pulses to the patient with a resolution down to **10 µs**.
* **Charge Balancing MOSFETs:** **Two additional MOSFETs** driven by a **TC4427** gate driver short both electrodes to ground at the end of the positive and negative stimulation phases to balance electrical charge, prevent charge buildup on the skin, and avoid skin irritation.
* **Session Timer & Buzzer:** A built-in alert system activates a **Buzzer** when the treatment session time ends.
* **Parameter Adjustment:** A **Rotary Encoder** connected to the **ESP32** adjusts **pulse width**, **frequency**, and **session duration**, while a **potentiometer** controls the variable high-voltage intensity by changing the **duty cycle** of the primary transformer drive pulses to achieve mild paresthesia (tingling) or gentle muscle contraction for nerve stimulation.

---

## System Architecture & Flowchart

<table>
  <tr>
    <td align="center" width="50%">
      <a href="images/boxdiagram.png">
        <img src="images/thumbs/boxdiagram.jpg" alt="System Block Diagram" width="100%">
      </a><br>
      <sub><b>System Block Diagram</b> — click here to view full resolution</sub>
    </td>
    <td align="center" width="50%">
      <a href="images/flowchart.png">
        <img src="images/thumbs/flowchart.jpg" alt="System Flowchart" width="100%">
      </a><br>
      <sub><b>System Flowchart</b> — click here to view full resolution</sub>
    </td>
  </tr>
</table>

---

## Oscilloscope Measurements & Research Poster

### Control & Stimulation Waveforms

<table>
  <tr>
    <td align="center" width="50%">
      <a href="images/driver-pulses.png">
        <img src="images/thumbs/driver-pulses.jpg" alt="Driver Pulses" width="100%">
      </a><br>
      <sub><b>Driver Pulses</b> — click here to view full resolution</sub>
    </td>
    <td align="center" width="50%">
      <a href="images/stimulation-pulses.png">
        <img src="images/thumbs/stimulation-pulses.jpg" alt="Stimulation Pulses" width="100%">
      </a><br>
      <sub><b>Stimulation Pulses</b> — click here to view full resolution</sub>
    </td>
  </tr>
</table>

### Research Poster

<p align="center">
  <a href="images/A0-poster.jpg">
    <img src="images/thumbs/A0-poster.jpg" alt="A0 Research Poster" width="80%">
  </a><br>
  <sub><b>A0 Research Poster</b> — click here to view full resolution</sub>
</p>

---

## Repository Structure

- **`docs/`:** [Open `docs`](https://github.com/ali200105/ESP32-TENS-Pain-Relief-Device/tree/main/docs) — Thesis & project documents
- **`images/`:** [Open `images`](https://github.com/ali200105/ESP32-TENS-Pain-Relief-Device/tree/main/images) — Prototype views, GIF, waveforms, block diagram, flowchart, and poster
- **`hardware/`:** [Open `hardware`](https://github.com/ali200105/ESP32-TENS-Pain-Relief-Device/tree/main/hardware) — Schematics, PCB files, and hardware assets

---

## Safety Notice

This prototype was developed for academic and research purposes. TENS devices should **not** be used on individuals with cardiac pacemakers, across the neck or carotid sinus area, in paths crossing the heart, or on the head/for headaches without proper medical supervision.
