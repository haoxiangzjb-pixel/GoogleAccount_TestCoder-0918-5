const persona = {
  _nombre: '',
  
  getNombre() {
    return this._nombre;
  },
  
  setNombre(nuevoNombre) {
    this._nombre = nuevoNombre;
  }
};

module.exports = persona;
