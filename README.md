# Controllo-ottimo-per-chemioterapia
In questa cartella sono contenuti i file di codice Matlab che ho utilizzato per costruire controlli ottimi per il problema di crescita tumorale e chemioterapia che ho affrontato nella mai tesi magistrale.

-Controlloottimo.m è uno script con cui è possibile trovare il controllo ottimo del sistema con dati iniziali beta,p0,q0,
 liberamente modificabili nel file.

-singtraj.m analizza la traiettoria del sistema quando viene utilizzato solo il controllo singolare.

-maxtraj.m analizza la traiettoria del sistema quando viene utilizzato solo il controllo a dose massima.

-controlfab.m restituisce la traiettoria del sistema con i dati iniziali specificati in entrata e utilizzando un controllo 
del tipo v_sing->v_max, con tempo di uscita dal controllo singolare specificato nel parametro eps.

-singcon.m restituisce il valore del controllo singolare nel punto (p,q) specificato in entrata.

-dyn.m restituisce il valore delle dinamiche nel punto (p,q) specificato in entrata.

-curve.m e baseplot.m disegnano la curva S  e p=q da incorporare nei graifici delle traiettorie ottenuti da Controlloottimo.m
