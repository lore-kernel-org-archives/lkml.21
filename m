Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305416;
	b=TinhTqmQs9WZif+tLYbVsWgh8oGsdPi735GeXa3Mx540V9PCdYlRnOIQvazl3NeyQ7kj
	 plzLJFWBnGPYFYW3oivcgJb4SQ9DglucZbkPURQh2t8SoyPdETN/KGdT7MwbtF0QDk7/S
	 HFVg81v68bTUVtSF78oPySxPsrOZh2sacqqBYQkwrdvZwr0yEr6EpCJeaGpoICI/OM1N9
	 CgrdDD3Rx/1U6jI2uuumP9MTiDhkbL93hBwJ/u91d1OmT9Hb1aohctWdJGvZ2ok3z3l1+
	 JdAvIErFuovz9MDWz4BkX10+qW+g040RyVPpQmAmm2bAAcf7KE+aZsaoMVeUUy9/tcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305416;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Z2c6jlI6uwF0qJG4MxFdAjLBJv0n6R5iOkvvMmr8mOw=;
	b=nBvXMt0R+NkTqpG2OctLKQxHH5x5ERcL1+8MmRlNUFw1j9re1lV8zW5/3ntZoH4McY5m
	 azGTO8f/0Lv2rX/Vh5vOcj5QSiYmiSyXCM2bi8zoJKTR9Wxw0i7KsbOCRaAqb/wmRk/SU
	 CcuGGAZqk6pBhXAncJKy7n7EwbN/qMknl5W9HHd09KHK3IihLXvdDZSkxCePK5q8AHIkV
	 s/YtHkSf9wZhkaxcgQTVxiCzoChpAAM+l51wyCsRF9POql6jV3Zt2jw0sSYN881be8Wud
	 2o11gOrmeEKJAiD+j2aInY8Cwgi+xqrXDRYhfRle9ZPkgicX9NyIvEciuJff/wOB7RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IeajqboM;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19EDF606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19EDF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=IeajqboM
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AD010497;
	Thu,  3 Dec 2026 05:43:32 -0800 (PST)
Received: from login2.euhpc2.arm.com (login2.euhpc2.arm.com [10.58.100.22])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 22A483F7D8;
	Thu,  3 Dec 2026 05:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796305415; bh=9atIVMouZKorWK/jevrWgWaLzBAXNQF2gDVVYs/3qQw=;
	h=From:To:Cc:Subject:Date:From;
	b=IeajqboMBWwVktnX27/RICALMQJHh9YUAd4aaTBOuWCOCeADYxeeENnvxinkY3PsG
	 CxfCRaJiOgAeXIev9mxRIPJu+9t1SO4NB8P20B6GQ8xcjtHhE5HpfIPd9s82HViLVa
	 1RNi42f3oHInPGZ3fLU9RxId7P7gV7H7EkGK7lQw=
From: Vladimir Murzin <vladimir.murzin@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	radu@rendec.net,
	tglx@kernel.org,
	lpieralisi@kernel.org,
	maz@kernel.org
Subject: [PATCH v2] irqchip/gic-v5: Rename gicv5_hwirq_init() to gicv5_hwirq_set_priority()
Date: Thu,  3 Dec 2026 13:43:19 +0000
Message-Id: <20261203134319.126071-1-vladimir.murzin@arm.com>
X-Mailer: git-send-email 2.24.0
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

Since commit a1ee1a1ca75b ("irqchip/gic-v5: Defer default SPI and LPI
IAFFID programming"), gicv5_hwirq_init() only sets the interrupt
priority. Rename it to reflect its actual functionality.

Once here add compile time check to prevent accidental misuse.

Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
Acked-by: Marc Zyngier <maz@kernel.org>
---

Changelog:

 v1 -> v2
    - Turned runtime check into compile time check (Lorenzo)
    - Added tags, yet please shout if I should have not done that (Marc)
    - Updated commit message about added check.

 drivers/irqchip/irq-gic-v5.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
index 8c0303af71e7..f51e94f041ae 100644
--- a/drivers/irqchip/irq-gic-v5.c
+++ b/drivers/irqchip/irq-gic-v5.c
@@ -85,16 +85,17 @@ static void gicv5_ppi_priority_init(void)
 	isb();
 }
 
-static void gicv5_hwirq_init(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
+static __always_inline void gicv5_hwirq_set_priority(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
 {
 	u64 cdpri;
 
-	if (hwirq_type == GICV5_HWIRQ_TYPE_LPI || hwirq_type == GICV5_HWIRQ_TYPE_SPI) {
-		cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
-			FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
-			FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
-		gic_insn(cdpri, CDPRI);
-	}
+	BUILD_BUG_ON(hwirq_type != GICV5_HWIRQ_TYPE_LPI && hwirq_type != GICV5_HWIRQ_TYPE_SPI);
+
+	cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
+		FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
+		FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
+
+	gic_insn(cdpri, CDPRI);
 }
 
 static void gicv5_ppi_irq_mask(struct irq_data *d)
@@ -733,7 +734,7 @@ static int gicv5_irq_spi_domain_alloc(struct irq_domain *domain, unsigned int vi
 	irq_set_probe(virq);
 	irqd_set_single_target(irqd);
 
-	gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
+	gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
 
 	return 0;
 }
@@ -824,7 +825,7 @@ static int gicv5_irq_lpi_domain_alloc(struct irq_domain *domain, unsigned int vi
 				    NULL, handle_fasteoi_irq, NULL, NULL);
 		irqd_set_single_target(irqd);
 
-		gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
+		gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
 		gicv5_lpi_config_reset(irqd);
 	}
 
-- 
2.34.1

