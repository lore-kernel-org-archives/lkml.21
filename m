Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.154.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141230;
	b=AAjYrs1RcgHLkxwGwGagEY1joDz++yk7hNIXbtv9zmP8JMFyv2MFi085uWL/l5WTuGJm
	 uA0+bnIq8xr9YCp5MG1Pi0k0tsV2wFJZ1lT/wPUdLk6Tz/QJDx2rfjQ2v0RkV4X/ItltN
	 ZDp7chOBJo0N3pNDUVGH4HQskj72YkCavcHa8C+gdWcO+8J7BWj8JjMAU9iSKLGoqt/QH
	 CraucuGsqB8pqsHZHO+qixYfR8ghGC/RzPQ8OVseCBWKMuHdbHgSvWxAf8qrOSr5xhV8v
	 DdYNR/n7N6QznYl+27n9pmuiLmegHE+ZgWBUVa59AWQNSk7f2RKsMdufazMGeVG9KxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141230;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-Amp-Result:Received:Received:Received:From:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:CC:X-Mailer;
	bh=v+NKNzelQ/U3gvG0Bvkx9Wcz8/jLGi0seh7p1OE2XIw=;
	b=eIW0NVpkIBz/YmEc51WtkrzHwmN8Zb7bvWb/GnjAGbo8+EA0iiPQZrmAT2J03l0P7/S9
	 u6zboHNpHfCX+AIZb95fvNNJi6y082QFM3ApdY8WBmU1ATXB3NSJuf367ZvJClx5V1NGO
	 yOQYzKQhLf8cgU+vrdXIx3pjtGN/s6W1JgpEFPH5XjJ+z8gEPCRm/+9HZx/Txuw+0L3AP
	 ul6L4ROV2deSNvPnAl2kWWkuQ05Iq+rV1f56Qa8ibBpGcfM+xbbH6plxAeaodZrGr2X1a
	 xdiZGhy+qMwnoBSJpVvYAeOmsdysRp085KWq1IiTEu3Wd8DfyrTvwcIxLXQ4IPbMdEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microchip.com;
	spf=pass smtp.mailfrom=microchip.com;
	dkim=pass header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=GzT7S0qa;
	arc=none smtp.remote-ip=68.232.154.123
Received: from esa.microchip.iphmx.com (esa.microchip.iphmx.com [68.232.154.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115F6606A32D;
	Tue,  1 Dec 2026 16:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115F6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microchip.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microchip.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=GzT7S0qa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1796141238; x=1827677238;
  h=from:subject:date:message-id:mime-version:
   content-transfer-encoding:to:cc;
  bh=Tfv7zzappNaGxEfc8FVVOG9wdPzkRyqpJkYJBxJ5pFw=;
  b=GzT7S0qaUQQgYGuX5/1O6ZlaTKHtjgRz7nI3boaPpIzocNJJ3cl9LUIS
   9dJV4UTE4iugc5dkdAILEpXbAPnArSB+VJy/PGeWKygDca+xQ/bvVsG8h
   d4tz424oDPLU216Ocdw0EAsb4Jj4Ei8UkP9jj+N1nqtRwZCbuic0LoiFS
   M8FDJSX+rnGKsC8+sYgoBW9ApYIX48mAP8+jf2KHI4/pytwc3kAVrgtJI
   klyccdks3z6qF1HLvk+H0lQJ2rSAmOZ4mwKd630qUXYIuE3hQQGphbxSe
   WaMVZu0ZyE0YFpcHmQNuoXTKaASV1AwiRfOBBjge/dmoY8zqvvcFxgXRa
   w==;
X-CSE-ConnectionGUID: oMdNCybJQhuk3c+3v0w0tw==
X-CSE-MsgGUID: g3uo1AxkQFeFt4QOYkpmKg==
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="67518011"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa2.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:07:17 -0700
Received: from chn-vm-ex04.mchp-main.com (10.10.87.151) by
 chn-vm-ex2.mchp-main.com (10.10.87.31) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Tue, 1 Dec 2026 09:07:08 -0700
Received: from MON-LT-C78453.mchp-main.com (10.10.85.11) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58 via Frontend Transport; Tue, 1 Dec 2026 09:07:07 -0700
From: Charles Perry <charles.perry@microchip.com>
Subject: [PATCH 0/2] Add support for Microchip PIC64-HPSC/HX NVM interrupt
 controller
Date: Tue, 1 Dec 2026 11:06:25 -0500
Message-ID: <20261201-linux-7-4-rc4-pic64hpsc-nvm-intc-v1-0-e87ed786dc1b@microchip.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3NwQqDMAyA4VeRnBdYY2lhrzJ20CydAc1KO0UQ3
 92y43f5/wOqFJUKj+6AIptW/VqDu3XA02AfQX03A90pOEcRZ7V1x4geC3vMysFPuTLatqDaj5H
 S6BMNYwyxh5bJRZLu/8XzdZ4XvWmAFnIAAAA=
X-Change-ID: 20261127-linux-7-4-rc4-pic64hpsc-nvm-intc-2fb4f2ab7673
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, "Rob
 Herring" <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>
CC: Romain Caritey <romain.caritey@microchip.com>,
	<linux-kernel@vger.kernel.org>, <devicetree@vger.kernel.org>, Charles Perry
	<charles.perry@microchip.com>
X-Mailer: b4 0.16.0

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
Charles Perry (1):
      dt-bindings: interrupt-controller: document Microchip PIC64-HPSC/HX NVM intc

Romain Caritey (1):
      irqchip: Add Microchip PIC64-HPSC/HX NVM interrupt controller

 .../microchip,pic64hpsc-nvm-intc.yaml              |  59 ++++++
 MAINTAINERS                                        |   2 +
 drivers/irqchip/Kconfig                            |   8 +
 drivers/irqchip/Makefile                           |   1 +
 drivers/irqchip/irq-mchp-pic64hpsc-nvm-intc.c      | 226 +++++++++++++++++++++
 5 files changed, 296 insertions(+)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20261127-linux-7-4-rc4-pic64hpsc-nvm-intc-2fb4f2ab7673

Best regards,
--  
Thanks,
Charles

