Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781459;
	b=QqylxeGn/EsPeGM+NEkQA4QyntYvXNR/wOTueJgs9AtSCiJKzfBHmG2ky++4zZ7yoKDc
	 /Bzl6xv/lKG8VvYE5Y6SFikq8yUvwD7HG+Ch56G+S57nWV15XpCuyIED3BhoCQo4b384d
	 o22CHT12C3WTvBYRN43Ur2Me0PSN0dj8qYnm4dD+n8g6fN28p4S6MDEBxfw5Z9tE4tWZd
	 Q8s0mUWt7Gg3v45OlHqgBYLMGyIYaBuzF/ZOn/Ev3HLeBQsPIrRTajf5LiO1DLfccK5hT
	 d0TQ64LMMSn6+u7Y6rWxdE4Rvs5t5nXoh2rDGtg3BrDl+yFov5WWAQ5h4nZBO3JkuEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781459;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=1vLpvJbnAgty9bVypVKAx26WhQ5MtAdo0IZwb6NPWhA=;
	b=y1NaG1RSnQtnDZNsiSFN6KHKsGSZlYJFpeErcEQzH6G2z3ic5Y0G+98ItDv3oMKm1thf
	 2lbuMd4c/OOyYvOGiwmoNQJCPywELENsjuxH48YXOdI/09kzlG6yi6pqjFM6zfRJRzsV6
	 /e7kmHCwtjHea0yXqX+ayKBb60Kkk8ORRhnrrDdTqbIMvky1ddn90NlajEw2eX8/7/ebS
	 XeuvtOUFBaPSLb3T+zo0IWgWoQZ0FpHIKran3tXSrWxz2e/TuwZODqCUOaD3hqcc0FE4w
	 gRwk52T8b6BkIG9wT+1RMGmWj2Y4Mn3c+v9TctuZabb64EF6K5snpG/syTUwLAF9arA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=QsKjZx01;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2611F606A31A;
	Sun, 20 Dec 2026 15:44:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2611F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=QsKjZx01
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BKFi88a94057688, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797781448; bh=1vLpvJbnAgty9bVypVKAx26WhQ5MtAdo0IZwb6NPWhA=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=QsKjZx01jPfXLNTGGh/iZvU2ZVsnxyVNcklX3TarWXZIzRvuqpUMQuelYnd5NZHN0
	 kYG7J3M5kMR68eVQyL2bfkq2kYAyj0r+Kc0SzVdeNTGFP8ZMGjodpNc6kBAyFjMITb
	 D5XO6A5ibKQm92A+pIU/DUN12hbPxw+pHqGvz02QzQ1vx0H9K9oQ9eAyxOHzBN3doV
	 OMWoW4tz19KiSn+cgiT68Z3vtffe58tmqaEUJZEzbWu6dq1Z0LELulgG/BliqynVAy
	 /aD6ulwhmD76C1BrmDT5Bn5AcCR8oftUa31p8ZOCLR4E6sNStrkuLhD4OP2V+Q4HnH
	 HqNzFpEjoDExA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BKFi88a94057688
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 20 Dec 2026 23:44:08 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 23:44:08 +0800
Received: from cn1dhc-k02 (172.21.252.101) by RTKEXHMBS05.realtek.com.tw
 (10.21.1.55) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Sun, 20 Dec 2026 23:44:08 +0800
From: Yu-Chun Lin <eleanor.lin@realtek.com>
To: <lee@kernel.org>, <robh@kernel.org>, <krzk+dt@kernel.org>,
	<conor+dt@kernel.org>, <tglx@kernel.org>, <radu@rendec.net>
CC: <mfd@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<devicetree@vger.kernel.org>, <james.tai@realtek.com>,
	<cy.huang@realtek.com>, <stanley_chang@realtek.com>,
	<eleanor.lin@realtek.com>
Subject: [PATCH v6 0/6] Initial support for the Realtek interrupt controller
Date: Sun, 20 Dec 2026 23:44:02 +0800
Message-ID: <20261220154408.2351892-1-eleanor.lin@realtek.com>
X-Mailer: git-send-email 2.50.1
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
Content-Type: text/plain

This patch series introduces the initial driver support for the interrupt
controller found on Realtek DHC (Digital Home Center) SoCs.

---
Changes in v6:

dt-bindings
- The interrupt controller registers are scattered inside the SoC system
controller block, so describe the controller as the syscon node itself
instead of a child node of a simple-mfd syscon.
- Add two compatible strings for RTD1325 SoCs.

irqchip common:
- Access the registers through a local regmap with use_raw_spinlock
  (devm_regmap_init_mmio()) instead of syscon_node_to_regmap().
- Clear the ISR bit in ->irq_ack so dispatched interrupts are acked by the
  core flow handler, and clear ISR bits that cannot be dispatched in the
  demux loop.
- Use guard_chained_irq(), generic_handle_demux_domain_irq()
  and devm_irq_domain_create_linear().
- Add SMP interrupt affinity support via ->irq_pre_redirect and
  irq_chip_redirect_set_affinity().
- Add ->irq_set_wake() and keep the enable bits of wakeup sources set
  across suspend instead of gating the whole bank.  The wakeup itself
  is performed by the always-on PCPU.
- Don't clear the ISR status register in resume, so a wakeup
  event latched during suspend is still dispatched and acked afterwards.
- Add write-enable (scpu_int_en_we) handling to all enable-register
  updates.

irqchip/realtek-rtd1319d:
- Add match realtek,rtd1325-{iso,misc}.

irqchip/realtek-rtd1625:
- MISC2 sets .scpu_int_en_we = true.

v5: https://lore.kernel.org/lkml/20261018160653.3940371-1-eleanor.lin@realtek.com/
v4: https://lore.kernel.org/lkml/20231228060825.1380439-1-james.tai@realtek.com/
v3: https://lore.kernel.org/lkml/20231129054339.3054202-1-james.tai@realtek.com/
v2: https://lore.kernel.org/lkml/20231117162709.1096585-1-james.tai@realtek.com/
v1: https://lore.kernel.org/lkml/20231102142731.2087245-1-james.tai@realtek.com/

James Tai (5):
  irqchip/realtek-intc-common: Add basic support for Realtek DHC SoCs
  irqchip/realtek-rtd1319: Add driver for Realtek DHC RTD1319 SoC
  irqchip/realtek-rtd1319d: Add driver for Realtek RTD1319D and RTD1325
    SoCs
  irqchip/realtek-rtd1619b: Add driver for Realtek DHC RTD1619B SoC
  irqchip/realtek-rtd1625: Add driver for Realtek DHC rtd1625 SoC

Yu-Chun Lin (1):
  dt-bindings: mfd: Add RTD1319 and later system controllers

 .../bindings/mfd/realtek,rtd1319-iso.yaml     |  63 +++
 MAINTAINERS                                   |   2 +
 drivers/irqchip/Kconfig                       |  50 ++
 drivers/irqchip/Makefile                      |   5 +
 drivers/irqchip/irq-realtek-intc-common.c     | 429 ++++++++++++++++++
 drivers/irqchip/irq-realtek-intc-common.h     | 106 +++++
 drivers/irqchip/irq-realtek-rtd1319.c         | 188 ++++++++
 drivers/irqchip/irq-realtek-rtd1319d.c        | 204 +++++++++
 drivers/irqchip/irq-realtek-rtd1619b.c        | 187 ++++++++
 drivers/irqchip/irq-realtek-rtd1625.c         | 262 +++++++++++
 10 files changed, 1496 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mfd/realtek,rtd1319-iso.yaml
 create mode 100644 drivers/irqchip/irq-realtek-intc-common.c
 create mode 100644 drivers/irqchip/irq-realtek-intc-common.h
 create mode 100644 drivers/irqchip/irq-realtek-rtd1319.c
 create mode 100644 drivers/irqchip/irq-realtek-rtd1319d.c
 create mode 100644 drivers/irqchip/irq-realtek-rtd1619b.c
 create mode 100644 drivers/irqchip/irq-realtek-rtd1625.c

-- 
2.43.0

