# Fiat 500e (332) — 3D-printed front mudflaps

**Dislciamer:** This is a user-designed, experimental accessory, not a Fiat-approved part. **USE AT YOUR OWN RISKS**

Parametric front mudflaps for the modern electric **Fiat 500e (332)**, designed to use the **two existing wheel-arch fasteners** on each side, without drilling additional holes in the car.

## Project status

Version **6.7**. The A/B mounting positions and screw-hole diameters have been checked with a printed fit-test template. The conical mounting recesses were adjusted to fit the vehicle. The mudflap outline and length are still subject to further on-car testing, especially ground clearance at kerbs and abrupt ramp transitions.

## Files

- [`Fiat_500e_Front_Mudflaps_V6_7.scad`](Fiat_500e_Front_Mudflaps.scad) — editable OpenSCAD source and Customizer controls.
- [`stl/`](stl/) — pre-rendered left/right mudflaps, mounting templates and individual cone tests with the default parameters.

## How to customize

1. Open the `.scad` file in **OpenSCAD**.
2. In the **Customizer**, choose `part` (`mudflap`, `template`, `test_a`, `test_b`) and `side` (`L` or `R`).
3. Adjust the visible cone and mudflap parameters as necessary.
4. Press **F6** to render and select **File → Export → Export as STL**.

All exposed controls, including **width**, **thickness**, and **corner radius**, are at the beginning of the file. The validated screw positions and internal cup dimensions remain in the hidden section.

### Default dimensions

| Parameter | Default |
| --- | ---: |
| Main body height | 175 mm |
| Bottom extension | 30 mm |
| Bottom straight-edge width (before rounding) | 147 mm |
| Nominal width | 162 mm |
| Thickness | 4 mm |
| Corner radius | 20 mm |
| Cone A: depth / base diameter / tip diameter | 4 / 32 / 17 mm |
| Cone B: depth / base diameter / tip diameter | 10 / 32 / 17 mm |
| Screw hole diameter at both mounts | 6.5 mm |
| Fit-test template cone margin | 0 mm |


## Printing and fitting

- I used flexible **TPU 95A**. Material, temperature, printer and slicer settings will affect flex and strength. For maximum strength, use 100% infill. I used zigzag. pattern.
- Print the **template** or **cone tests** first to check fit before printing a full mudflap.
- No temporary supports are included. Let the slicer generate any required supports.
- Check that both factory fasteners engage properly and that the cone floors retain the screw heads securely.
- Verify full steering and suspension clearance, ground clearance, and secure mounting before using the vehicle. Reinspect the parts after initial use.

 
Released under Creative Commons License, see license file for more information.
