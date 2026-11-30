Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796066287;
	b=hp6jkYDAjktqylttu9v3Jkbw4Z5X2FY1wiWA0CDnzmTjbMpZWexOrXXjAWfo+aCqFrX1
	 puDpZLUhOBjuIufVW+PNgok0hXh+sasJcDoDLND45DE3kg77TsMfjKacfixt4tRaKHhnH
	 tp7/9+eiL0dtss/RGbUezM0uFr/QDs/YlywWvENQlADhA7UPBnqydnuDTf12Ao4oacW75
	 M4CG7mmfHCD9VjoxXDdUl11TGTQCo6gMfObchsQUwO0UU7ntoQZizJn7/t1YWXKO3Y08r
	 xQ3bYdkN+86VmWYpVGn/iXOZyMwJci+6tUrPwpKGe2Vfatu9vejyyMv38vDkua7MgSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796066287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ebq/QYrLldlz5ZZ37viCaS+dlncyNw2vsYPocjtF3J4=;
	b=Eb+RIuhfzORvEO8z+F1kBoH5yAJ82pAuYYa9VhYKpDIajVrnZ3a1lQT2momS7XQVedwL
	 JWRjFFaf7lIzuW5bD4Tcd8LTachxWn47pS4n2kZyU2C6GZqHOoP/5YGtPaGiJi9HOp6e1
	 K2JRrJuNAkDHemay+0fMu9076u9exoe39w5VzXQxZpWJzJCiVbLvIMBmT40f5PPYenL94
	 0hKLBR2kq2O37ZHjX7Mh6wFc/iSixMYqDs+isFvP/QPePjQixM0ilbLB90wujN7GQMTw3
	 lck3LWQql7fW1w7IHCl9PsB8+X0U3Q41H+GLcMplr0kcgq4h7WGEix8N41isTWCZgtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeeC6YGL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D673606A31C;
	Mon, 30 Nov 2026 19:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DeeC6YGL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34D921F00899;
	Mon, 30 Nov 2026 19:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796066287;
	bh=ebq/QYrLldlz5ZZ37viCaS+dlncyNw2vsYPocjtF3J4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DeeC6YGLI/djuO4eer0tgDbi+/USlRyQnR/Lj1wsWztFD6Q4vSNiuOeiEiYxh5S8a
	 A9hqd0XnYbOFu+torIitHqyKdDRHGcDxSnfewvF4BwtmSD2TKdzXxv/zZCSed+c31b
	 x33VZCISeDpjxlaq8CMSQmY23lcM5LIv2msMyUNDRxpeol+/QDhZnAW+xR1zWw3nF7
	 MjN/1K3ETyMjEU15OFz7DFe4SuEcJ+gV40dQ1bLVw3Xg/gq+DXrrYHqXT0wCetlUbl
	 4ZLxUM0euM2Oh6mjZjkWBBlOgjLW9atUscu3j/agtL6yFHShh11LRI3JA4n6IBO2HL
	 GsZruXVpev+vg==
From: Dinh Nguyen <dinguyen@kernel.org>
To: bp@alien8.de,
	tony.luck@intel.com,
	yazen.ghannam@amd.com
Cc: dinguyen@kernel.org,
	rounakdas2025@gmail.com,
	niravkumar.l.rabara@altera.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-edac@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCHv5 3/4] EDAC/altera: Add support for Agilex5 ECC manager
Date: Mon, 30 Nov 2026 13:17:53 -0600
Message-ID: <20261130191754.3570042-4-dinguyen@kernel.org>
X-Mailer: git-send-email 2.42.0.411.g813d9a9188
In-Reply-To: <20261130191754.3570042-1-dinguyen@kernel.org>
References: <20261130191754.3570042-1-dinguyen@kernel.org>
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

Add support for the Agilex5 ECC manager, unlike Stratix10/Agilex7,
Agilex5 exposes 7 named interrupts on its DT node:

  global_sbe    - aggregate single-bit error (chained, drives IRQ domain)
  global_dbe    - aggregate double-bit error (chained; DBE is no longer
                  delivered exclusively through Asynchronous SError)
  io96b0        - IO96B0 DRAM controller ECC
  io96b1        - IO96B1 DRAM controller ECC
  sdm_qspi_sbe  - SDM QSPI single-bit error
  sdm_qspi_dbe  - SDM QSPI double-bit error
  sdm_seu       - SDM single-event-upset

Place all seven interrupt's name in a new agilex5_irqs[] array on struct
altr_arria10_edac so subsequent peripheral support (IO96B, SDM QSPI, CRAM
SEU) can consume them without re-parsing the DT.

global_sbe is wired up as the chained SBE handler (replacing the legacy
index-0 lookup). global_dbe is hooked into the same
altr_edac_a10_irq_handler() so that the existing sb_irq/db_irq demux
routes DBE events through the manager's IRQ domain.

Legacy A10/S10 probe paths are unchanged.

Signed-off-by: Dinh Nguyen <dinguyen@kernel.org>
---
v5: call irq_domain_remove() in the error path for all platforms
    move comments for Agilex5 db error to appropriate area
    move ALTR_AGILEX5_NUM_IRQS into enum
v4: The 7 named irqs for Agilex5 are all required properties
v3: Use irq_domain_remove() in error path of altr_edac_a10_probe() when
    irq names cannot be found.
    Return -EINVAL for when sbe irq is not found in
    altr_agilex5_get_named_irqs()
v2: Reorganize db_error so Agilex5 goes last to prevent going into
    default condition for A10
    Clean up the commit message to be less wordy
---
 drivers/edac/altera_edac.c | 83 +++++++++++++++++++++++++++++++++++---
 drivers/edac/altera_edac.h | 24 ++++++++++-
 2 files changed, 100 insertions(+), 7 deletions(-)

diff --git a/drivers/edac/altera_edac.c b/drivers/edac/altera_edac.c
index 5074ff9b5bbdb..d257852b5940a 100644
--- a/drivers/edac/altera_edac.c
+++ b/drivers/edac/altera_edac.c
@@ -2107,11 +2107,49 @@ static int s10_edac_dberr_handler(struct notifier_block *this,
 	return NOTIFY_DONE;
 }
 
+/*
+ * Ordered table of named interrupts published by an
+ * "altr,socfpga-agilex5-ecc-manager" device tree node. Indices match
+ * enum altr_agilex5_irq_idx. Every name is required.
+ */
+static const char * const altr_agilex5_irq_names[ALTR_AGILEX5_NUM_IRQS] = {
+	[ALTR_AGILEX5_IRQ_GLOBAL_SBE]   = "global_sbe",
+	[ALTR_AGILEX5_IRQ_GLOBAL_DBE]   = "global_dbe",
+	[ALTR_AGILEX5_IRQ_IO96B0]       = "io96b0",
+	[ALTR_AGILEX5_IRQ_IO96B1]       = "io96b1",
+	[ALTR_AGILEX5_IRQ_SDM_QSPI_SBE] = "sdm_qspi_sbe",
+	[ALTR_AGILEX5_IRQ_SDM_QSPI_DBE] = "sdm_qspi_dbe",
+	[ALTR_AGILEX5_IRQ_SDM_SEU]      = "sdm_seu",
+};
+
+/*
+ * Populate edac->agilex5_irqs[] from the named interrupts on the manager
+ * platform device. Every name is required. platform_get_irq_byname()
+ * reports a missing interrupt and returns -EPROBE_DEFER when the parent
+ * irqchip is not yet probed so probe can be retried.
+ */
+static int altr_agilex5_get_named_irqs(struct platform_device *pdev,
+				       struct altr_arria10_edac *edac)
+{
+	int i, irq;
+
+	for (i = 0; i < ALTR_AGILEX5_NUM_IRQS; i++) {
+		irq = platform_get_irq_byname(pdev, altr_agilex5_irq_names[i]);
+		if (irq < 0)
+			return irq;
+
+		edac->agilex5_irqs[i] = irq;
+	}
+
+	return 0;
+}
+
 /****************** Arria 10 EDAC Probe Function *********************/
 static int altr_edac_a10_probe(struct platform_device *pdev)
 {
 	struct altr_arria10_edac *edac;
 	struct device_node *child;
+	int rc;
 
 	edac = devm_kzalloc_obj(&pdev->dev, *edac);
 	if (!edac)
@@ -2147,9 +2185,19 @@ static int altr_edac_a10_probe(struct platform_device *pdev)
 		return -ENOMEM;
 	}
 
-	edac->sb_irq = platform_get_irq(pdev, 0);
-	if (edac->sb_irq < 0)
-		return edac->sb_irq;
+	if (edac->platform == SOCFPGA_AGILEX5) {
+		rc = altr_agilex5_get_named_irqs(pdev, edac);
+		if (rc)
+			goto err_domain;
+
+		edac->sb_irq = edac->agilex5_irqs[ALTR_AGILEX5_IRQ_GLOBAL_SBE];
+	} else {
+		edac->sb_irq = platform_get_irq(pdev, 0);
+		if (edac->sb_irq < 0) {
+			rc = edac->sb_irq;
+			goto err_domain;
+		}
+	}
 
 	irq_set_chained_handler_and_data(edac->sb_irq,
 					 altr_edac_a10_irq_handler,
@@ -2177,13 +2225,28 @@ static int altr_edac_a10_probe(struct platform_device *pdev)
 			regmap_write(edac->ecc_mgr_map,
 				     S10_SYSMGR_UE_ADDR_OFST, 0);
 		}
-	} else {
+	} else if (edac->platform == SOCFPGA_A10) {
 		edac->db_irq = platform_get_irq(pdev, 1);
-		if (edac->db_irq < 0)
-			return edac->db_irq;
+		if (edac->db_irq < 0) {
+			rc = edac->db_irq;
+			goto err_sb_irq;
+		}
 
 		irq_set_chained_handler_and_data(edac->db_irq,
 						 altr_edac_a10_irq_handler, edac);
+	} else if (edac->platform == SOCFPGA_AGILEX5) {
+		/*
+		 * Unlike Stratix10/Agilex7 (which deliver uncorrectable errors as
+		 * Asynchronous SError), Agilex5 routes the global double-bit error
+		 * through a dedicated SPI ("global_dbe"). Hook it into the same
+		 * chained handler so the existing sb_irq/db_irq demux in
+		 * altr_edac_a10_irq_handler() routes DBE events through the manager's
+		 * IRQ domain.
+		 */
+		edac->db_irq = edac->agilex5_irqs[ALTR_AGILEX5_IRQ_GLOBAL_DBE];
+		irq_set_chained_handler_and_data(edac->db_irq,
+						 altr_edac_a10_irq_handler,
+						 edac);
 	}
 
 	for_each_child_of_node(pdev->dev.of_node, child) {
@@ -2202,6 +2265,12 @@ static int altr_edac_a10_probe(struct platform_device *pdev)
 	}
 
 	return 0;
+
+err_sb_irq:
+	irq_set_chained_handler_and_data(edac->sb_irq, NULL, NULL);
+err_domain:
+	irq_domain_remove(edac->domain);
+	return rc;
 }
 
 static const struct of_device_id altr_edac_a10_of_match[] = {
@@ -2209,6 +2278,8 @@ static const struct of_device_id altr_edac_a10_of_match[] = {
 	  .data = (void *)SOCFPGA_A10 },
 	{ .compatible = "altr,socfpga-s10-ecc-manager",
 	  .data = (void *)SOCFPGA_S10 },
+	{ .compatible = "altr,socfpga-agilex5-ecc-manager",
+	  .data = (void *)SOCFPGA_AGILEX5 },
 	{},
 };
 MODULE_DEVICE_TABLE(of, altr_edac_a10_of_match);
diff --git a/drivers/edac/altera_edac.h b/drivers/edac/altera_edac.h
index 32392685641ea..993e9e76cce6d 100644
--- a/drivers/edac/altera_edac.h
+++ b/drivers/edac/altera_edac.h
@@ -326,6 +326,26 @@ struct altr_sdram_mc_data {
 #define S10_DDR0_IRQ_MASK                 BIT(16)
 #define S10_DBE_IRQ_MASK                  0x3FFFE
 
+/************* Agilex5 Defines **************/
+/*
+ * The Agilex5 ECC manager exposes 7 named interrupts on the manager
+ * node. global_sbe and global_dbe are aggregate single/double-bit error
+ * interrupts that fan-out through the manager's IRQ domain to the child
+ * peripheral ECCs. The remaining named interrupts are routed directly from
+ * dedicated controllers (IO96B memory controllers and Secure Device Manager)
+ * to the GIC.
+ */
+enum altr_agilex5_irq_idx {
+	ALTR_AGILEX5_IRQ_GLOBAL_SBE,
+	ALTR_AGILEX5_IRQ_GLOBAL_DBE,
+	ALTR_AGILEX5_IRQ_IO96B0,
+	ALTR_AGILEX5_IRQ_IO96B1,
+	ALTR_AGILEX5_IRQ_SDM_QSPI_SBE,
+	ALTR_AGILEX5_IRQ_SDM_QSPI_DBE,
+	ALTR_AGILEX5_IRQ_SDM_SEU,
+	ALTR_AGILEX5_NUM_IRQS
+};
+
 /* Define ECC Block Offsets for peripherals */
 #define ECC_BLK_ADDRESS_OFST              0x40
 #define ECC_BLK_RDATA0_OFST               0x44
@@ -354,6 +374,7 @@ struct altr_sdram_mc_data {
 enum altr_platform {
 	SOCFPGA_A10,
 	SOCFPGA_S10,
+	SOCFPGA_AGILEX5,
 };
 
 struct altr_edac_device_dev;
@@ -399,8 +420,9 @@ struct altr_arria10_edac {
 	struct irq_chip		irq_chip;
 	struct list_head	a10_ecc_devices;
 	struct notifier_block	panic_notifier;
-
 	enum altr_platform	platform;
+
+	u32			agilex5_irqs[ALTR_AGILEX5_NUM_IRQS];
 };
 
 #endif	/* #ifndef _ALTERA_EDAC_H */
-- 
2.42.0.411.g813d9a9188

