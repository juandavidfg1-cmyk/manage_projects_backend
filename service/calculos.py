class calculos():
    
    def calculate_evm(self,activity):
        bac = float(activity[5])
        pv = (float(activity[6]) / 100) * bac
        ev = (float(activity[7]) / 100) * bac
        ac = float(activity[8])

        cpi = ev / ac if ac != 0 else 0
        spi = ev / pv if pv != 0 else 0

        return {
            "PV": pv,
            "EV": ev,
            "AC": ac,
            "CPI": cpi,
            "SPI": spi
        }