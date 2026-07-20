/* SPDX-License-Identifier: GPL-2.0-only */

// Thermal Zone

External (\PPKG, MethodObj)

Scope (\_TZ)
{
	ThermalZone (THRM)
	{
		Name (_TC1, 0x02)
		Name (_TC2, 0x03)

		Name (_TZP, 100)

		Name (_TSP, 100)

		Method (CTOK, 1)
		{
			// 10th of Degrees C
			Local0 = Arg0 * 10

			// Convert to Kelvin
			Local0 += 2732

			Return (Local0)
		}

		Method (_CRT, 0, Serialized)
		{
			Return (CTOK (\TCRT))
		}

		Method (_PSV, 0, Serialized)
		{
			Return (CTOK (\TPSV))
		}

		Method (_PSL, 0, Serialized)
		{
			Return (\PPKG ())
		}
	}
}
