final report = await recircleClient.waste.createWaste(
  backend.Waste(
    siteName: locationController.text.trim(),
    wasteType: category,
    quantity: kg.toDouble(),
    unit: 'kg',
    description: descriptionController.text.trim(),
  ),
);