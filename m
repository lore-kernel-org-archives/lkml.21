Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294671;
	b=oYunLNsnWPA5A2GOeV7wCr3aEMzXL/fQ+5vMmfRVezuuDCoASNpAJU3e2oDyMsJoVdjW
	 hTeYN2IQh5oEubMrsmFZsuQMFPmzGrIzamOzQVc7jObdxYHo226WpU41wcdjxgob60CtP
	 /BShbaOB8aap0SrT/x0BN/Ecl1f4FVXkv8gzprHxr3u/7XDe4N34x5nXp3y7/GMInMCTf
	 9V6In2/6Qqq64ZNHe4rKvBYEd33V5ekONtzhwyoIb0qRa3+a4fxcgFRiENC57tc07o7oO
	 fPHT4hEIVJjKN4m18hGbhYGWfM+xS5zRB1sD3FBC0nDO3vOfi1nWMYab7nvxY40PBcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294671;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=dwXkarPhfASMGcFfSHOuqLvy2L+KqebhZAGQ62R1ijU=;
	b=LB2QHmU/Roz1meKez8QqUWx/83/6xWBJ/gZNVqreow2Uy8IPf9PmiDtfhXy352bcZnij
	 6cf+FderypG46ojTWwdUf4tkYFOrsocVUs/Q3fy1tyTh12Bb5erToA2ZtaSAkbuN0Z7Qa
	 ADvDCrNU6TBRPIlz48DcA8BwXS2UtkSb+VAmgXOBD4tMTu9tzngOnzVjsoBGHXlx4hf4k
	 8Cmu3RVQg7IbD/enbfaFabodSql9Of1jzM4uaZhUNT0R6UzEYnyYbLMqsTpne5G/L3rJJ
	 ehZXO61GHBxQmjxku5gq8q0V5IohrAzWecWYbpCno4JvAWDocSmN4H/VLJS38hpW1AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qStIbhXF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BA2C9606A337;
	Thu,  3 Dec 2026 10:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA2C9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=qStIbhXF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D22141477;
	Thu,  3 Dec 2026 02:44:26 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 91DE03FA21;
	Thu,  3 Dec 2026 02:44:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796294669; bh=yXOS00dy6jZ2ce9aNdIF+lJmHV4nZa1dRhhQn8sgFY0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=qStIbhXFT3vc7n0e6uDdv88lorhsx02iZJrsUirHIH8KSH9/aiUfIYfN8nNzbjdVt
	 Obc5CLcR2VELdjY176Y/2BFOU840pZzQPr6Br4AtXzyhoecctLthA3drwBoqnEvihC
	 +oXOAIaX7bYMwLkK8JP8gBsUnU6m8SmvnszJqH2M=
Message-ID: <6dfbd47d-d676-46d9-bebf-c71d71dd4afe@arm.com>
Date: Thu, 3 Dec 2026 11:44:20 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7
 support
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev,
 linux-kernel@vger.kernel.org, Junhui Liu <junhui.liu@pigmoral.tech>,
 Jerome Brunet <jbrunet@baylibre.com>, Pablo Mazzini <pmazzini@gmail.com>,
 Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
 Alexander Sverdlin <alex@sverdlin.org>, Jun Yan <jerrysteve1101@gmail.com>,
 Lukas Schmid <lukas.schmid@netcube.li>,
 Cristian Filipescu <filipescu.cristian@gmail.com>,
 Norman Herms <dockseed@proton.me>, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, wens@kernel.org, jernej.skrabec@gmail.com,
 samuel@sholland.org
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Enzo,

On 11/26/26 21:35, Enzo Adriano wrote:
> Add the common Allwinner A733 device tree and initial Radxa Cubie A7A,
> A7S and A7Z support. V6 adds the tested A7A and A7Z board descriptions
> and their shared pin and binding updates. The A7S ELDO1 voltage range
> remains open pending Chen-Yu's answer on LPDDR5 VDD2L.

Can you please send out a v7 with all the fixes that you have so far? We 
need something up-to-date on the list now, since the deadline for the 
next merge window is within the next days.

Many thanks!
Andre

> Base: sunxi/for-next (abcb290978fbfddb56fc77171918dd8b8ef3e81b).
> V5: https://lore.kernel.org/r/20261121-a733-cubie-a7s-dt-v5-0@gmail.com
> 
> Schema check: arm/sunxi.yaml and all three DTBs with arm64 defconfig
> and W=2 CHECK_DTBS=y. The three schema prerequisites, in apply order:
> 
>    AXP318W PMIC v8, 3/5
>    https://lore.kernel.org/r/20260910-axp318-regulator-v8-3-e906a61a7f3d@baylibre.com
>    Pinctrl IRQ-bank RESEND v3, 2/3
>    https://lore.kernel.org/r/20261124215048.42074-3-pmazzini@gmail.com
>    A733 UART binding v2, 3/4
>    https://lore.kernel.org/r/09f3a181436e6f19317224e583c2fdaa787797d7.1792439398.git.vinicius.eduardo.pedrosa@gmail.com
> 
> The A733 CCU support is in the base. The remaining runtime dependencies
> are the full PMIC, IRQ-bank and UART series, firmware clocks for warm
> reboot with vendor firmware, and automatic pinctrl voltage detection:
> 
>    https://lore.kernel.org/r/20260910-axp318-regulator-v8-0-e906a61a7f3d@baylibre.com
>    https://lore.kernel.org/r/20261124215048.42074-1-pmazzini@gmail.com
>    https://lore.kernel.org/r/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com
>    https://lore.kernel.org/r/20261112-a733-fwclk-v2@gmail.com
>    https://lore.kernel.org/r/20261125-a733-pinctrl-v4@gmail.com
> 
> The card-detect EINT-mux fix is in pinctrl fixes as a256b8c8083e.
> It is outside the stated sunxi base.
> https://lore.kernel.org/r/20261110130157.112155-1-vinicius.eduardo.pedrosa@gmail.com
> 
> Boot: the v6 DTBs have yet to run on hardware.
> 
> - A7S v5 booted with vendor firmware and the runtime dependencies.
>    Console, PMIC readback, MMC enumeration, LED and EEPROM probe,
>    and warm reboot worked. A follow-up with the EINT-mux fix read
>    a matching 16 MiB MMC prefix at 50 MHz and 3.3 V. An earlier read
>    from a different offset returned an unexplained digest mismatch.
> - Norman tested A7S v5 with his own firmware and a 2 MiB RAM
>    reservation. He verified PMIC readback, PMU counting and overflow
>    on all CPUs, MMC reads and write/readback, EEPROM reads, visible
>    LEDs, warm reboot and power-off.
>    https://lore.kernel.org/r/CqGMQaDysL6l016qtEM8oOEnYUMKACgmwLUbb0wruVAzPcwiqrz00WCOhTrhkVEaZt1YB3xfucXdEc-ZFi-sCPgn69RNqtW0v4Gn_HjQZXs=@proton.me
> - Vinicius tested A7Z v1.11 with a local 16 MiB RAM reservation
>    and a subset of the dependencies. Eight CPUs, PMU counting
>    and overflow, PMIC probe, MMC readback and the LED worked. He
>    tested card hotplug on the preceding DTS with the EINT-mux fix.
>    https://lore.kernel.org/r/20261125131435.33190-1-vinicius.eduardo.pedrosa@gmail.com
> - Andre tested A7A with pinctrl and PMIC patches. MMC and its
>    card-detect IRQ, LEDs and EEPROM reads worked. The external RTC
>    probed and reported an invalid calendar format.
>    https://lore.kernel.org/r/20261126172253.1097838-1-andre.przywara@arm.com
> 
> Still untested: physical rail voltages and CPU/cache topology, EL2
> interrupts, ITS/MSI, stimulated PMIC/NMI interrupts, suspend, 1.8 V
> SD signalling, A7S card hotplug, EEPROM writes and write protection,
> A7Z v1.10 pull-up behaviour and A7Z v2.00.
> 
> Andre Przywara (1):
>    arm64: dts: allwinner: add Radxa Cubie A7A board
> 
> Enzo Adriano (3):
>    dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
>    arm64: dts: allwinner: add A733 SoC description
>    arm64: dts: allwinner: add Radxa Cubie A7S board
> 
> Vinicius Pedrosa (1):
>    arm64: dts: allwinner: add Radxa Cubie A7Z board
> 
>   .../devicetree/bindings/arm/sunxi.yaml        |  15 +
>   arch/arm64/boot/dts/allwinner/Makefile        |   3 +
>   .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 385 ++++++++++
>   .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 333 +++++++++
>   .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 349 +++++++++
>   .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 671 ++++++++++++++++++
>   6 files changed, 1756 insertions(+)
>   create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
>   create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
>   create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
>   create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
> 
> 
> base-commit: abcb290978fbfddb56fc77171918dd8b8ef3e81b

