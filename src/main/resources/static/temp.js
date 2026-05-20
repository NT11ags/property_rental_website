function populateFilters() {
    const types = new Set();
    const bedrooms = new Set();
    const locations = new Set();
    const rents = [];

    allProperties.forEach(p => {
        if (p.propertyType) types.add(p.propertyType);
        if (p.bedrooms) bedrooms.add(p.bedrooms);
        if (p.location) locations.add(p.location);
        if (p.rent) rents.push(p.rent);
    });

    // Property Type
    const typeSelect = document.getElementById("property-type");
    types.forEach(t => typeSelect.innerHTML += `<option value="${t}">${t}</option>`);

    // Bedrooms
    const bedSelect = document.getElementById("bedrooms");
    [...bedrooms].sort((a,b)=>a-b).forEach(b => {
        bedSelect.innerHTML += `<option value="${b}">${b} Bedroom</option>`;
    });

    // Location
    const locSelect = document.getElementById("location");
    locations.forEach(l => {
        locSelect.innerHTML += `<option value="${l.toLowerCase()}">${l}</option>`;
    });

    // Rent ranges (auto bucket)
    const priceSelect = document.getElementById("rent-price");
    if (rents.length) {
        const min = Math.min(...rents);
        const max = Math.max(...rents);

        const step = 500;
        for (let i = Math.floor(min/step)*step; i <= max; i += step) {
            priceSelect.innerHTML += `<option value="${i}-${i+step}">£${i} - £${i+step}</option>`;
        }
    }
}