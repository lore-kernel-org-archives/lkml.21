Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291633;
	b=ltPfM9d2Wmp8pfUa24uKNvWwlrtMskGu455cXtu5K+S57oLVTcUTz2pKEmo3R0+S8rZk
	 qEhRnfTQRL7zkkV9J/Lmdsh685ekQejf1hyNzSpnDYd88QcElbo8wjziv3WGXru1gQwC7
	 VNw7OHwxUrGZU6u2AzHX72qmYB3akSmWGb8hr+JOCbj/J2cOOds4MLGPivqFWs++oHPwR
	 hOphjyRy+wsWD5WToew5DLEW4NNgxIQyLmmiAOapNfoEx5f0s9hYw4QT0EtdbtJKc93tf
	 8R8sdzzMIPuUOsUnwoB8e36iCGB6gxSeo5iUCez4OEnypkNFBnsD8xGd2+26QsKj64w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291633;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=d3+0+Uq2eTriRrvEvpbY7pNHoGi7zrlEpLOVvh8zYds=;
	b=2ZzsEExCp/lZLM6Ll1oNHDzK9E6SB6exR4R1OY1PTjfMjodtlV09qOfns8V/uYsvpjSA
	 DvJl3IlXGGM1xPE2+LOqt/VKr2nHXAfId71b8tcMAWe5kjS2/kRZZYS+FfIIMmbHpeudQ
	 YM/kh9pFUoq4PDI+X580BbuBwLfsaXSIrBr1FFSd1S5PgGBheu9DgXBj+ZHtGJER8Au+i
	 JgNZYqqur43IoQYxKk6PyyEkphvb5KeltNQXz8TyrZUmiAFnHr0/r+C1OtH+NBqciKYCK
	 zzhHn+/xuU98Sxbrs/BKxa+Imr7pcSxzfuVFr8c+0169W142Ub7WEcRxtKKgzY20Myw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="X9j/tcKb";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D3EE7606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3EE7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=X9j/tcKb
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 644CF1516;
	Thu,  3 Dec 2026 01:53:49 -0800 (PST)
Received: from login2.euhpc2.arm.com (login2.euhpc2.arm.com [10.58.100.22])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 76B3C3F7D8;
	Thu,  3 Dec 2026 01:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796291632; bh=8PkTu81iYHmDXg+cXWxKV8w6EMZBWjqPDKKWIeFGw98=;
	h=From:To:Cc:Subject:Date:From;
	b=X9j/tcKbFMYmu1FNRqt6IysKepdLfU89jz0B7SYH/IIQBXaPBwMaNfWvQfmut/lla
	 XpWS9J907M7RLysYR82VO04Ly826O5gZjJgNp5PbwMeWPbe4tUwTHwaDgxTHkERlR1
	 Aaw+rOmCPHIbjDe2znAVhUuWsZxNvfThIkfoTCFI=
From: Vladimir Murzin <vladimir.murzin@arm.com>
To: linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	radu@rendec.net,
	tglx@kernel.org,
	lpieralisi@kernel.org,
	maz@kernel.org
Subject: [PATCH] irqchip/gic-v5: Rename gicv5_hwirq_init() to gicv5_hwirq_set_priority()
Date: Thu,  3 Dec 2026 09:53:38 +0000
Message-Id: <20261203095338.111945-1-vladimir.murzin@arm.com>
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

Signed-off-by: Vladimir Murzin <vladimir.murzin@arm.com>
---
 drivers/irqchip/irq-gic-v5.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
index 8c0303af71e7..14ed0c384f72 100644
--- a/drivers/irqchip/irq-gic-v5.c
+++ b/drivers/irqchip/irq-gic-v5.c
@@ -85,16 +85,18 @@ static void gicv5_ppi_priority_init(void)
 	isb();
 }
 
-static void gicv5_hwirq_init(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
+static void gicv5_hwirq_set_priority(irq_hw_number_t hwirq, u8 priority, u8 hwirq_type)
 {
 	u64 cdpri;
 
-	if (hwirq_type == GICV5_HWIRQ_TYPE_LPI || hwirq_type == GICV5_HWIRQ_TYPE_SPI) {
-		cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
-			FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
-			FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
-		gic_insn(cdpri, CDPRI);
-	}
+	if (WARN_ON(hwirq_type != GICV5_HWIRQ_TYPE_LPI && hwirq_type != GICV5_HWIRQ_TYPE_SPI))
+		return;
+
+	cdpri = FIELD_PREP(GICV5_GIC_CDPRI_PRIORITY_MASK, priority)	|
+		FIELD_PREP(GICV5_GIC_CDPRI_TYPE_MASK, hwirq_type)	|
+		FIELD_PREP(GICV5_GIC_CDPRI_ID_MASK, hwirq);
+
+	gic_insn(cdpri, CDPRI);
 }
 
 static void gicv5_ppi_irq_mask(struct irq_data *d)
@@ -733,7 +735,7 @@ static int gicv5_irq_spi_domain_alloc(struct irq_domain *domain, unsigned int vi
 	irq_set_probe(virq);
 	irqd_set_single_target(irqd);
 
-	gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
+	gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_SPI);
 
 	return 0;
 }
@@ -824,7 +826,7 @@ static int gicv5_irq_lpi_domain_alloc(struct irq_domain *domain, unsigned int vi
 				    NULL, handle_fasteoi_irq, NULL, NULL);
 		irqd_set_single_target(irqd);
 
-		gicv5_hwirq_init(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
+		gicv5_hwirq_set_priority(hwirq, GICV5_IRQ_PRI_MI, GICV5_HWIRQ_TYPE_LPI);
 		gicv5_lpi_config_reset(irqd);
 	}
 
-- 
2.34.1

