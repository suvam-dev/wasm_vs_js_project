function handleFile(event) {
    const file = event.target.files[0];
    if (!file || file.type !== 'application/pdf') {
        alert("Please select a valid PDF file.");
        return;
    }

    const viewer = document.getElementById('pdf-frame');
    const objectURL = URL.createObjectURL(file);
    
    // Update the iframe to show the newly uploaded PDF
    viewer.src = objectURL;
    
    console.log("PDF loaded:", file.name);
}

// Memory clean up if needed
window.onbeforeunload = function() {
    const viewer = document.getElementById('pdf-frame');
    if (viewer.src.startsWith('blob:')) {
        URL.revokeObjectURL(viewer.src);
    }
};
