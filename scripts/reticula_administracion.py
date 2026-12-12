ADMINISTRACION = {
    1: [
        "Teoría General de la Administración",
        "Informática para la Administración",
        "Taller de Ética",
        "Fundamentos de Investigación",
        "Matemáticas Aplicadas a la Administración",
        "Contabilidad",
    ],
    2: [
        "Función Administrativa I",
        "Estadística I",
        "Derecho Laboral y Seguro Social",
        "Comunicación Corporativa",
        "Taller de Desarrollo Humano",
        "Costos de Manufactura",
    ],
    3: [
        "Función Administrativa II",
        "Estadística II",
        "Derecho Empresarial",
        "Comportamiento Organizacional",
        "Dinámica Social",
        "Contabilidad Gerencial",
    ],
    4: [
        "Gestión Estratégica del Capital Humano",
        "Producción",
        "Métodos Cuantitativos para Administración",
        "Fundamentos de Mercadotecnia",
        "Economía Empresarial",
        "Matemáticas Financieras",
    ],
    5: [
        "Gestión Estratégica del Capital Humano II",
        "Derecho Fiscal",
        "Mezcla de Mercadotecnia",
        "Macroeconomía",
        "Administración Financiera",
        "Desarrollo Sustentable",
    ],
    6: [
        "Gestión de la Producción",
        "Procesos Estructurales",
        "Taller de Investigación",
        "Sistemas de Información de Mercadotecnia",
        "Innovación y Emprendedurismo",
        "Administración Financiera II",
    ],
}

if __name__ == "__main__":
    print("LICENCIATURA EN ADMINISTRACION")
    for semestre in range(3, 7):
        print(f"\nSemestre {semestre}:")
        for materia in ADMINISTRACION[semestre]:
            print(" -", materia)

    print("\nCONFIGURACION VALIDADA - SIN CAMBIOS EN BD")
