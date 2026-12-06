Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.86.107.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796593428;
	b=o7XgzUhjGE9kdo7Vo5gh77gQrBM4AAQKuVoKn1xMdIjst1J2xumadCk4DKWi7RAeqWUS
	 xKvQQxmyUvbXwhN052QLBEd/ZAmrCisAMX5ZPlXByk9z4hCus/yHzhWuq8b0pJAmtpUG+
	 Ojh+H94h11klg3A42Sck5qdJknqpUL+hEXEs3wKlOZoDXfR2tm8zZmZdYHzSxgKMuoKLf
	 fdvA2CHdUKQdZBD8zF1eyScypHTQiQwUVBvNRMPlunTTGAgmfqsHvbE4m7T2B/4aZTPD5
	 TRyOpv+pTRmLaOPj9BEpkxoWTdgN6MDYe8o2gzi631F3pi3AzZhzzoOhPmaFPRbkMPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796593428;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=y5V6ySlPZwUMosd8mht/P5Tn1vxpod41a8XkofVBpmw=;
	b=lpEOfb+AGAIE2aAqmUhr9nqBjiDN2UN7fktm8K1aeFThiEjP4e5oxzhvQHPQmlT0ft8J
	 H7lQlMV8vI01nLPKsojvYu+u1JJhoff0RANKRrRaXF5ipGWR0WbOcrjgKPsgByOFJ1/ND
	 MGq2D3bo7ZCxcLITl+8jXRP0ND+WZ80VA+1qu0s+hVOvdTbGGTdk6XKgD/Bm9cCr6IJ6k
	 qAnMqHN1AnhCRDtdpSbPWjZHw8PTW8q5t6P58VYXEtl0I7bbUbZDLl2Vh/wKSD2uxThLZ
	 28LZWXtKMZYndZEUccP7nbfcyftblTySozphww6YqmrUBIEFkZ+rf7tZkxGqkFuIZZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rendec.net;
	spf=pass smtp.mailfrom=rendec.net;
	dkim=pass header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=ZUgIcZHV;
	arc=none smtp.remote-ip=80.86.107.70
Received: from mail.mindbit.ro (xs1.mindbit.ro [80.86.107.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2615B606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2615B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=rendec.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rendec.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rendec.net header.i=@rendec.net header.a=rsa-sha256 header.s=default header.b=ZUgIcZHV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=rendec.net;
	s=default; t=1796593424;
	bh=nmIjoHcqyqfmgTOpoll8acQQJbmh1xfAdPtnzpt1MF0=;
	h=From:Subject:Date:To:Cc:From;
	b=ZUgIcZHVJdByiEGo72ljtCiEMmuTzYgR/9X2CLOrhWLZxSyg1oMoMWzgx+IWofH/4
	 quHBmGNJQJWNKSFn3KyFU/9NTtJ5BDIr3JYStxhgdWQhVytZZPrhN7udvOuRPep7Q0
	 4vz6ATQFMZ57TOc2Kb+4CozrwMIJkBAIhdsxjbVfXYv0rkNKR91jZDaKbgCnqTw830
	 pC7VHzNIpGFnrDFArWvHbhbFIN143QtCUE2oIIQZJ8ZfLLiu3Ss0DJ06WlHSLkJl2N
	 XGyTxTecx+Gn7MBahKKEwcmMkVn29onnqFymohQFpNhwoea/2JvdKNVBgVoZaV0xpr
	 NKgNE3L37dpOA==
Received: from dog.kanata.rendec.net (pool-174-112-193-187.cpe.net.cable.rogers.com [174.112.193.187])
	by mail.mindbit.ro (Postfix) with ESMTPSA id 754451C00FA;
	Sun, 06 Dec 2026 23:43:42 +0200 (EET)
From: Radu Rendec <radu@rendec.net>
Subject: [PATCH 0/5] genirq/irqdomain: Dispose of irq mappings
 automatically on domain removal
Date: Sun, 06 Dec 2026 16:43:02 -0500
Message-Id: <20261206-irq-rm-mappings-v1-0-47f61a6ef487@rendec.net>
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
X-B4-Tracking: v=1; b=H4sIAObWFWsC/x3MPQqAMAxA4atIZgNtBEWvIg7+pDWDtaYgQvHuF
 sdveC9DYhVOMFQZlG9JcoYCW1ew7nPwjLIVAxlqLZkWRS/UA485Rgk+oWm6fiXXdGQXKFVUdvL
 8x3F63w+YN1TBYQAAAA==
X-Change-ID: 20261206-irq-rm-mappings-0379c2f3721b
To: Thomas Gleixner <tglx@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Zhipeng Wang <zhipeng.wang_1@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Fabien Dessenne <fabien.dessenne@st.com>, Marc Zyngier <maz@kernel.org>
Cc: linux-kernel@vger.kernel.org, imx@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, Radu Rendec <radu@rendec.net>
X-Mailer: b4 0.14.2

irq_domain_remove() does not check for outstanding irq mappings, so any
mapping left behind becomes a dangling pointer to the freed domain
structure and is a prime candidate for a use-after-free. The API
documents this: the caller must dispose of all mappings before removing
the domain. In practice this has led to drivers open-coding the same
remove() pattern - iterate over all hwirqs and call
irq_dispose_mapping(irq_find_mapping()) for each - which is duplicated
code at best, and a silent crash waiting to happen at worst when a
driver gets it wrong or forgets (e.g. stm32mp-exti, patched by patch 5).

Address this by adding a new core domain flag, IRQ_DOMAIN_FLAG_RM_MAPPINGS,
which makes irq_domain_remove() dispose of all irq mappings automatically.
The flag is checked in irq_domain_remove() itself rather than by creating
new devm variants of every domain allocation helper, since the devm helpers
already funnel through irq_domain_remove() and adding parallel APIs would
bloat rather than clean up the code. Automatic disposal currently works
only for linear domains; the core WARNs and skips otherwise (tree domain
iteration would require locking domain->root->mutex, which is already
taken downstream of irq_dispose_mapping()).

With the flag in place, convert the drivers that open-code the disposal,
and add devm_irq_domain_create_hierarchy() so hierarchical domains tied
to a device lifetime no longer need a hand-rolled devm action wrapper.

Signed-off-by: Radu Rendec <radu@rendec.net>
---
Radu Rendec (5):
      genirq/irqdomain: Add flag to dispose of all irq mappings on remove
      irqchip/imx-irqsteer: Use the implicit irq mapping disposal on remove
      irqchip/ts4800: Use the implicit irq mapping disposal on remove
      genirq/irqdomain: Add devm_irq_domain_create_hierarchy()
      irqchip/stm32mp-exti: Use devm_irq_domain_create_hierarchy()

 drivers/irqchip/irq-imx-irqsteer.c |  4 +---
 drivers/irqchip/irq-stm32mp-exti.c | 18 +++++-----------
 drivers/irqchip/irq-ts4800.c       |  7 ++----
 include/linux/irqdomain.h          | 44 ++++++++++++++++++++++++++++++++++++++
 kernel/irq/irqdomain.c             | 41 ++++++++++++++++++++++++++++++++---
 5 files changed, 90 insertions(+), 24 deletions(-)
---
base-commit: 645e24b8905ef7548201ab8262def82a3434d466
change-id: 20261206-irq-rm-mappings-0379c2f3721b

Best regards,
-- 
Radu Rendec <radu@rendec.net>

