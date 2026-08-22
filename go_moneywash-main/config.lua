Config = {}

Config.Locale = 'es'

Config.Locales = {
    es = {
        title = 'Lavado de Dinero',
        level = 'Nivel',
        experience = 'Experiencia',
        progress = 'Progreso al siguiente nivel',
        amountLabel = 'Cantidad a lavar ($)',
        amountPlaceholder = '2500 - 100000',
        wash = 'Lavar Dinero',
        close = 'Cerrar',
        invalidAmount = 'Ingresa una cantidad válida.',
        washing = 'Lavando dinero...',
        error = 'Error',
        minimumAmount = 'La cantidad mínima es 2.500.',
        maximumAmount = 'La cantidad máxima es 100.000.',
        notEnoughMoney = 'No tienes suficiente dinero sucio.',
        targetWash = 'Lavar dinero'
    },
    en = {
        title = 'Money Laundering',
        level = 'Level',
        experience = 'Experience',
        progress = 'Progress to next level',
        amountLabel = 'Amount to wash ($)',
        amountPlaceholder = '2500 - 100000',
        wash = 'Wash Money',
        close = 'Close',
        invalidAmount = 'Enter a valid amount.',
        washing = 'Washing money...',
        error = 'Error',
        minimumAmount = 'The minimum amount is 2,500.',
        maximumAmount = 'The maximum amount is 100,000.',
        notEnoughMoney = 'You do not have enough dirty money.',
        targetWash = 'Wash money'
    },
    fr = {
        title = 'Blanchiment d\'argent',
        level = 'Niveau',
        experience = 'Experience',
        progress = 'Progression vers le niveau suivant',
        amountLabel = 'Montant a blanchir ($)',
        amountPlaceholder = '2500 - 100000',
        wash = 'Blanchir l\'argent',
        close = 'Fermer',
        invalidAmount = 'Saisissez un montant valide.',
        washing = 'Blanchiment en cours...',
        error = 'Erreur',
        minimumAmount = 'Le montant minimum est de 2 500.',
        maximumAmount = 'Le montant maximum est de 100 000.',
        notEnoughMoney = 'Vous n\'avez pas assez d\'argent sale.',
        targetWash = 'Blanchir l\'argent'
    }
}

Config.NPC = {
    model = `ig_fbisuit_01`,
    coords = vec4(2634.1238, 2935.0928, 44.7390, 155.5222)
}

Config.XPPerLevel = 200000

--- ESTOS VALORES SIRVEN PARA CONTROLAR LA CANTIDAD DE PORCENTAJE DE DINERO QUE SE QUEDA EL NPC A LA HORA DE LIMPIAR EL DINERO SEGUN EL NIVEL ---

Config.Levels = {
    [1] = 0.25,  -- 25%
    [2] = 0.20,  -- 20%
    [3] = 0.15,  -- 15%
    [4] = 0.05,  -- 5%
    [5] = 0.00   -- 0%
}

