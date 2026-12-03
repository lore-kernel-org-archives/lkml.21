Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.153.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321776;
	b=NFpFPzI6K0S56QI+N35Z5/XFmtig51aH9HnWBtxzOJKxTDgOHZgU1X4cAKUJ2HlK/Lx2
	 HtPcsr3b87yU0INauNjgj32u27AOdjW9Bs7Hm9QKH6clHYWYU8ZOsW/B0lVSlrKgof49T
	 otXuMvUUPzK1SII24a65dhZakHn3bUpl68ChHngqxO6puV+dIAUr/eGufP0ANrG7pnMU0
	 TxEObprjezdkFVWf2aFQyuj9uNh4F2Oe9Tsg/He/nvIES9YsdnRLjp4A8R/n9gdjHSvJN
	 efgUl8RGxcTwBWSRW7cJjSIrIqFIy7F5rP3staFpjvXY5OE0aDTMatIHx3DONDV5igw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321776;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer;
	bh=G1KRzc8zj108JzwEJT5GHjgEus4shiJStYPEEoGdZMA=;
	b=Dmjso9TeKstBgQDr334iDSWBjzXSgYVWw6casdIlAEMiiu4r9FRipIz08soX6Bc87PED
	 aGnd8fBrv9B58wDk6UNf+CV0VCZNR/fIHPzGO+wdVsxBQr1bpItrZKNs19bysDtqMAoWX
	 aKpzWv6iQeDQMei5uvY6JeNvBOc8/4/0rbdCq+btfrcRhDL5FAKPe2zm5SUQC6XXahafB
	 8+TGI9gSLKEsk9N6IHOSWTCHc233KU1MB6q0XctoYJUUxE3QKj6BKKEoyd0hN6y9QGasv
	 cNWOHkQ5yEA63nil5k9R3CBC3idSi3WIW0E/vYZArHqBIVsc4d/jG/2Srk4SrCkSKBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=iaKifCve;
	arc=none smtp.remote-ip=68.232.153.233
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.153.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48A46606A32C;
	Thu,  3 Dec 2026 18:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48A46606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=iaKifCve
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796321785; x=1827857785;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=nTxYqcgFBE8IjmEtbwOm8++jhKKzeD4fcJxwk7RWGqo=;
  b=iaKifCvePw06vvt82aj6MdKi78k3Vi1ey6xTAR1UDOgZ65WWsoJriJij
   weF5MCAgQo+AkA6WVbLKVsAvfQteEManHlS6KGNEUZ7ho9pzQZZNksOIW
   CdPsvWDQc1j4LdZTrzJjfwW8P/yvOtNbLzzHW7tSAmrLNppdNgNUznKB8
   xfxvkEHfbOjmD/47p8tH7n8DhqlL7zA7Ss9SJlJVeEy82JsfgafTZNM3G
   ekXN5PwUbCG3QQpksggkj9Gzx4/PM8DD0WUtA4xaeO272bgKHDcwHj5lL
   Gah8mLGItYxiBLnxEXCWe+n93FWr1lRCvrVagN/9BueWcIn2Au32ahiE/
   g==;
X-CSE-ConnectionGUID: /25Hjj1hSISspqjOYT/dDQ==
X-CSE-MsgGUID: k/+y8O97Q0WGN7TplYSYKA==
X-IronPort-AV: E=Sophos;i="6.29,77,1794898800"; 
   d="scan'208";a="298835980"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 11:16:24 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Thu, 3 Dec 2026 11:16:14 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Thu, 3 Dec 2026 11:16:13 -0700
From: Charles Perry <charles.perry@microchip.com>
Subject: [PATCH v2 0/2] Add support for Microchip PIC64-HPSC/HX NVM
 interrupt controller
Date: Thu, 3 Dec 2026 13:15:15 -0500
Message-ID: <20261203-linux-7-4-rc4-pic64hpsc-nvm-intc-v2-0-a2621f8147bd@microchip.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ7CIBAAv9Jwdk1BAo0n/2F6KFsqm1ggUElN0
 7+L9QEeZw4zG8s2kc3s2mws2UKZgq8gTg1DN/iHBRorM9EKxbnQ8CT/WkGDhIQSIqGSLmYEX2Y
 gvyCIychJDEYrfWE1E5OdaD0W976yo7yE9D6OhX/tLy5a/j9eOLRgO21H3akRubnNhCmgo3jGM
 LN+3/cPzLdsj9QAAAA=
X-Change-ID: 20261127-linux-7-4-rc4-pic64hpsc-nvm-intc-2fb4f2ab7673
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, "Rob
 Herring" <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>
CC: Romain Caritey <romain.caritey@microchip.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>, Charles Perry
	<charles.perry@microchip.com>
X-Mailer: b4 0.14.3

Hello,

This series add support for a small wired interrupt controller present in
PIC64-HPSC/HX SoCs [1]

Microchip PIC64-HPSC has 4 NVM subsystems. Each one has a NAND, an xSPI
and a pflash controller. PIC64-HX has 2 NVM subsystems with the same
controllers, plus an eMMC/SD controller.

On both SoCs, the interrupts from the NAND, xSPI and eMMC/SD controllers
in a subsystem do not go straight to the APLIC. They go through a small
interrupt controller local to that NVM subsystem, which then signals the
APLIC.

All source interrupts in a subsystem share a single APLIC line, so their
affinity cannot be set individually. The driver therefore registers a
regular IRQ handler rather than a chained handler. This lets userspace set
the affinity of the parent NVM interrupt, which then applies to all the
sources behind it.

[1]: https://www.microchip.com/en-us/products/microprocessors/64-bit-mpus

Signed-off-by: Charles Perry <charles.perry@microchip.com>
---
Changes in v2:
- document and add support for the clock
- Use tabular formatting and 100 char columns
- Remove irqsave from the mask/unmask spinlocks
- cache the enable state instead of reading it back everytime
- drop the unneeded ->irq_disable() callback
- don't ack the interrupt in p64h_nvm_intc_handler(), let the ->irq_ack()
handler do it.
- don't mask pending with VALUE in p64h_nvm_intc_handler()
- use devm_irq_domain_create_linear()
- grab and enable the clock in p64h_nvm_intc_probe()
- Link to v1: https://patch.msgid.link/20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-0-e87ed786dc1b@microchip.com

---
Charles Perry (1):
      dt-bindings: interrupt-controller: document Microchip PIC64-HPSC/HX NVM intc

Romain Caritey (1):
      irqchip: Add Microchip PIC64-HPSC/HX NVM interrupt controller

 .../microchip,pic64hpsc-nvm-intc.yaml              |  62 +++++++
 MAINTAINERS                                        |   2 +
 drivers/irqchip/Kconfig                            |   8 +
 drivers/irqchip/Makefile                           |   1 +
 drivers/irqchip/irq-mchp-pic64hpsc-nvm-intc.c      | 199 +++++++++++++++++++++
 5 files changed, 272 insertions(+)
---
base-commit: 782a14f283513f52785f7f9c207b0af2ba4aecb6
change-id: 20261127-linux-7-4-rc4-pic64hpsc-nvm-intc-2fb4f2ab7673

Best regards,
-- 
Thanks,
Charles

