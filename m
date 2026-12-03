Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315095;
	b=PdAr74TQTzIYIpb3mMsVm+ZM/Kz5tJLtlRubqnCYKs2+a94TzrY1lGN8YGUqbSzhmkT7
	 5t3GVf8C8SKxelDCJSq3nQFpO45XwibqZiVvph0u1bawIu80f3Q8o+Z3ys5Mqx+RzPe8o
	 HIm672cPOTeNnNd5EExgZGPx5W+yfrgwIN5QLZhoP/CPIQFvCW1OQMglazpTyfkpMKJsC
	 YHGHBGO6KmsJHHbJoasS5csOSnVWiESI/L5caG9tFdcUnHudugfBEPrBppPFFn/TnynnW
	 mSJBZv5djoYVWopJ/AF9bia0FlCVxzBGfIxIak2idmtxjdKabD0OWtjkHkLk48WW2Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pExQHCQ9zm8xNjEsInn2Tf6EeMHXpl1f+VbOX1ZboW0=;
	b=KDBhMkTTpWJCbUQqyfS+dGA7vAMNbQaAx4WkecIXAFMpN9BrncAJIAChpGB6WqW5prtz
	 CZ+yPlwVDJYAxP/dU9jtVxCsGPKegVN6A1m1Ou6+fa+TIrxt6/q/9EMUeVn9PziDeJW0J
	 9moZNCjuq/qw9k35y8D5LsaLySlu+6Sjv4MiaeVY29+STKlxZXi01H3f4pGcHZ1HRco5I
	 X/XAN7tmbqSE00pGtvQqyeYE6coVjFNWGV4s87PoELlNtsfPV8/48o1269sW9tLWZZ971
	 zTlcvRCYKIeFMdlaNBQRvN2OxUc/7EQ7VrBQJ/v3l62cM3dYFOJAziGdVK/3PwMOdlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzRcTruh;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44802606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44802606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzRcTruh
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5ee2ad94713so8901496e0c.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:24:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315094; x=1796919894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pExQHCQ9zm8xNjEsInn2Tf6EeMHXpl1f+VbOX1ZboW0=;
        b=AzRcTruhxg+Jw9JtdrYldiWb/sKKjvyw1izz8hs/fZ74AJBesHpTRJB7rEs5IrL8gm
         URkhOh74JQ9cLBOzVN7fbPe3/Kw0OyeInBGUFxN74ZCUtW9EzKVMA7QhnMa5olpO4ve4
         IH6QIBC0r68+Nm72NY1sPqHxN6OW1ALTov1VUjLfYiBn8crvNx2Kz5IcUK3sO7dY9rq9
         61LiXbG11Q7nTE6bCoSzgKhOpSEQGUqtjMoVYnvAbe5lj2eX59QSG8wHTEHiQTnMkPDE
         b0KRsl+fcPwCjc4M/qYjxaC9Y6Q9X+TMaKEYmY6+/3NeiyAWEqFl7oYbZOExqswAAELg
         F28g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315094; x=1796919894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pExQHCQ9zm8xNjEsInn2Tf6EeMHXpl1f+VbOX1ZboW0=;
        b=N0/c6sG489QKmojzvRaCnDCE0+kyLHmcJRMPaPeekSNLmOE3ErtZ0/hI+rtsutPg1T
         mkUIZIC9004mrQeuiVKLngx6Tk75LJe++SC8SKxIzm16dfAYK2+ec+CpaCDpzRWQr79g
         lrrectBDJ6snFLm5FTfwxtIoFvidt9X9gzoU5QIFcno1fcAYLh5/s6ivqEKY6pTTMZkd
         VZGO2PRJh8aiTyrbQhmMEkHPzJvTQNjfj/FH2bX4dsR5jrU5AmAjRxeFddufJeh1aCqj
         5ibT3GFL4cONzYrsec1TfxuobSv4JeQ5M3taoTDI4pc4kfzn7Zc1xC1py8A3tnQSsbIW
         F0Ig==
X-Forwarded-Encrypted: i=1; AL+hErEj793EOvsjR+ATqcMmFR7wgmeeD/pORYAzdPCi/hvvgFctY0SxSaD6h2yBvD8Oj1oxy5Acbx/p3EkXLjc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bhDDMKJY048YvgSnS+qaWVGh09KqupycWwdKEJ2ewYKDIFWqt
	rJf+c/VrUMXIJ8XSh1uu1xfbS7pDe/sSHk7qDvkYXucsvlzD0G3F+Uqx
X-Gm-Gg: AZFdTZdeglA1JmtR/Gme5LPbD+BEaJl48F6hVdr4p0jaASdJvMkDA8xDjd6cOVS8/Ip
	Lnh8VQxMTHzc0F5gz1FaONMP2yXxN0zNVdLox4OkzMUhuDpgWYOqdntuawsILlriEILgsdpCJsI
	Qtd1BdeEwNQQc8T/me5WxpfeNxEk+gLKvgzXCeAizFsTgv5/kZK6b8bvKlOKWjQda4vlhQh6Nlk
	j6Wf6nfiH2pYpoVDbCI7ZehDr0YsVdS7IQst2Yw9XSEyrKZAHds3qsu5G/RgdOa8fDn7GDrKrgD
	P1qtzAJo/5iSpVZpkejC4mfz89EOzK5xFTB/8toX8suEn275nehzS/8R+vdQG/Lu78Vw9CRazxe
	ClMZ6SUt8PsIilQf+t2OOwxHnZ9OTAhM9cntf2ndPQo/2B9M3X5sse85B6eaK6qakOEufg44vDa
	rG3hcQPOZp1aMkf0fpyAELQ7olG0aHO+4dPjueLrhmnUez9jbZ4qPQJLBK/OIuHIjvi2UkOj59U
	q4290eO+MNQ+1ZrmQ9xlicYWcHZvuCXY3GQd2X9NWcqqZKHIb8uVNH7K5u3X2ihw3Rg17RpqfzB
	LqzQXmiGBKYf30Z1vOYyAaBkw9hDCW7XFtxNvO1MYwp6KZRgtVHM0xMgVEt4MKBDtRG7IEOzqF6
	BBXUc
X-Received: by 2002:a05:6122:3b84:b0:5c9:a60b:e5a6 with SMTP id 71dfb90a1353d-5ee8af7690fmr31390313e0c.17.1796315094269;
        Thu, 03 Dec 2026 08:24:54 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm10286939e0c.10.2026.12.03.08.24.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:24:53 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v7 0/5] arm64: dts: allwinner: add A733 and Radxa Cubie A7 support
Date: Thu,  3 Dec 2026 11:24:50 -0500
Message-ID: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the common Allwinner A733 device tree and initial Radxa Cubie A7A,
A7S and A7Z support. V7 collects the v6 review, including the LPDDR5
VDD2L (ELDO1) range, the eMMC PC0/PC1 pins and the DTS coding style.

Base: sunxi/for-next (e100b2aed274024be7608900fafdc59a386edb3e).
V6: https://lore.kernel.org/r/20261126-a733-cubie-a7s-dt-v6-0@gmail.com

Schema check: arm/sunxi.yaml and all three DTBs with arm64 defconfig
and W=2 CHECK_DTBS=y. The three schema prerequisites, in apply order:

  AXP318W PMIC v9, 3/5
  https://lore.kernel.org/r/20261127-axp318-regulator-v9-3-986b68f3c4a0@baylibre.com
  Pinctrl IRQ-bank v4, 2/3
  https://lore.kernel.org/r/20261203024338.13729-3-pmazzini@gmail.com
  A733 UART binding v3
  https://lore.kernel.org/r/20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com

The A733 CCU support is in the base. The remaining runtime dependencies
are the full PMIC and IRQ-bank series, the UART driver patches, firmware
clocks for warm reboot with vendor firmware, and automatic pinctrl
voltage detection:

  https://lore.kernel.org/r/20261127-axp318-regulator-v9-0-986b68f3c4a0@baylibre.com
  https://lore.kernel.org/r/20261203024338.13729-1-pmazzini@gmail.com
  https://lore.kernel.org/r/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com
  https://lore.kernel.org/r/20261112-a733-fwclk-v2@gmail.com
  https://lore.kernel.org/r/20261125-a733-pinctrl-v4@gmail.com

Card-detect interrupts on the A7S also need Vinicius' "pinctrl: sunxi:
a733: do not switch the mux to read IRQ lines", in pinctrl fixes as
a256b8c8083e, outside the stated sunxi base.
https://lore.kernel.org/r/20261110130157.112155-1-vinicius.eduardo.pedrosa@gmail.com

Boot: the v7 DTBs have yet to run on hardware. The DTB changes from v6
are listed in each patch.

- Norman tested v6 1-3 on A7S with his own firmware. The PMIC rails
  read back inside the v7 bounds. PMU counting and overflow on all
  CPUs, MMC reads and write/readback, EEPROM reads, warm reboot and
  power-off worked. Card hotplug worked with the EINT-mux fix.
  https://lore.kernel.org/r/z51JFKDjnRGxR5v8f-2sigY7Ih39S9_hQJF-C7-0jwRzGvAZcyniqmAsBFOyj_Vci0JDoXGMbuWcop6uSGRMUon5bqjJFMIjMk9jN8TbaLU=@proton.me
- Alastair booted the v6 DTSI on an Orange Pi 4 Pro.
  https://lore.kernel.org/r/20261127112608.2586434-1-alastair@d-silva.org
- Vinicius tested the v5 DTSI on A7Z v1.11, and Andre tested A7A with
  the board file in 5/5, as described in the v6 cover.

Still untested: physical rail voltages, EL2 interrupts, ITS/MSI,
stimulated PMIC/NMI interrupts, suspend, 1.8 V SD signalling, EEPROM
writes and write protection, the MMC2 eMMC pins, A7Z v1.10 pull-up
behaviour and A7Z v2.00.

Jernej asked for the board MMC0 supply to come from a Port F regulator
provided by the pin controller. That needs a pinctrl binding and driver
first, so v7 still uses SWOUT2.
https://lore.kernel.org/r/Z0TCXVcTQNqeYPeVJpqj-w@gmail.com

Andre Przywara (1):
  arm64: dts: allwinner: add Radxa Cubie A7A board

Enzo Adriano (3):
  dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
  arm64: dts: allwinner: add A733 SoC description
  arm64: dts: allwinner: add Radxa Cubie A7S board

Vinicius Pedrosa (1):
  arm64: dts: allwinner: add Radxa Cubie A7Z board

 .../devicetree/bindings/arm/sunxi.yaml        |   8 +
 arch/arm64/boot/dts/allwinner/Makefile        |   3 +
 .../dts/allwinner/sun60i-a733-cubie-a7a.dts   | 378 ++++++++++
 .../dts/allwinner/sun60i-a733-cubie-a7s.dts   | 328 +++++++++
 .../dts/allwinner/sun60i-a733-cubie-a7z.dts   | 340 +++++++++
 .../arm64/boot/dts/allwinner/sun60i-a733.dtsi | 671 ++++++++++++++++++
 6 files changed, 1728 insertions(+)
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7a.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7s.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733-cubie-a7z.dts
 create mode 100644 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi


base-commit: e100b2aed274024be7608900fafdc59a386edb3e
-- 
2.53.0

