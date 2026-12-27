Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798371667;
	b=kqLKy8h2jgkqYfy4qZ0e1AIJAkKCANQHjYNSXoqmvVC+NaZLEwTuVpWY+D0txSeAMAex
	 MbKZdndARSaPufYtAJwt4oHuYGsWesChfwisCprTIp+3FofUC6DdfLmjWO2ZKXFMlBYvo
	 mVQnU0t3+a0VmSNwMI5acE5YWOMFNH6X7bcXVS+f+CBazEGRuuAyuEeugNs6igsAGb64+
	 OsOUnBD4BCo0qNR3HED2h1tzwxLt0rlpXvnDbZ735mXx9wkLhHNCf/vnlbUIMzoOC1xbA
	 7FLAGl+hZJNNNiuninJFscptGsAEfSOBJcaOMcTt0IvsgsAViQvE1YQXlSzbEmmzDgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798371667;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=lDlRwe63NElQwF4ke2srhNGvSL+tHQ5Vtnz5xAXv+sc=;
	b=fSQ4uSQTyZR5OTWH+NvFk3z3k1HKoOkd2SV7T36JYApFCJPGBQUWyDl25A626P92el5f
	 SrPfIxnfMwtJeK2AwRS+wU2uXwFosrkFljIgl1rfS60Hb9NrzwNWbQN/s2f1aJHCXQ8hz
	 09eezA9Vll6Pkf2ZDRjRiEV6sRlB4JlfI1Z6nsnCK0yXGHlZJ/Gl37NY7ZSD9Ss1MJW00
	 plNErYdi2YkBk9GJHs6DmJj9HfhQBtrmNtvbQVraN1MSs6Qm6ihEx/HEqLNp3L16HgBaz
	 ftdoBpHtnOGq/rJtDZ82H+sP/DiZNhzT/GkE9yyzsz/Nb/0tQzHA6pnU9wJn38nNIRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=DJDtNtD+;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E9F606A31A;
	Sun, 27 Dec 2026 11:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=DJDtNtD+
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 725bff53b;
	Sun, 27 Dec 2026 19:41:02 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tglx@kernel.org
Cc: radu@rendec.net,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] irqchip/renesas-rzv2h: Clean up IRQ domain and syscore state on probe failure
Date: Sun, 27 Dec 2026 19:41:01 +0800
Message-ID: <20261227114102.1498455-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa2b74ddb9003a1kunm810c9ffe286059
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSUxLVktLQk0eTB9KTxhDT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTk
	xOVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=DJDtNtD+bp2QDv9r2o1O8XrhfQZ9cVoIzhIw1iQnqplVOZS6oHBwSHHh4rYkL7WVoGf6AZvoCIcj5VmU9dxdWG6IkjMd34hdwPoTNDqTKDYdBgJG2S8i88KyK9fq838n8h9VovWw/4VwJDnbtByH6Nu3R3a6kKPWODw2yDo3bRI=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=lDlRwe63NElQwF4ke2srhNGvSL+tHQ5Vtnz5xAXv+sc=;
	h=date:mime-version:subject:message-id:from;

If rzv2h_icu_setup_irqs() fails, rzv2h_icu_probe_common() releases its
device-managed private state and MMIO mapping while leaving the
hierarchical IRQ domain, any already created CA55 software interrupt
mappings, the global rzv2h_icu_data pointer, and rzv2h_irqc_syscore
registered.

Because IRQCHIP_PLATFORM_DRIVER_END() already marks the built-in driver
with .suppress_bind_attrs = true, teardown is only needed on the probe
failure path. Unwind any requested software interrupts and dispose of
their mappings on error in rzv2h_icu_setup_irqs(), remove the IRQ domain
when IRQ setup fails, and publish rzv2h_icu_data and rzv2h_irqc_syscore
only after setup succeeds.

Fixes: 61adc4813d67 ("irqchip/renesas-rzv2h: Add CA55 software interrupt support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Replace the devm_add_action_or_reset() callbacks with explicit error
  unwinding on the probe failure path, since IRQCHIP_PLATFORM_DRIVER_END()
  already sets .suppress_bind_attrs = true on this built-in driver (Radu
  Rendec).
- Re-mask CA55 error interrupts and avoid publishing rzv2h_icu_data until
  rzv2h_icu_setup_irqs() succeeds.

 drivers/irqchip/irq-renesas-rzv2h.c | 81 +++++++++++++++++++----------
 1 file changed, 54 insertions(+), 27 deletions(-)

diff --git a/drivers/irqchip/irq-renesas-rzv2h.c b/drivers/irqchip/irq-renesas-rzv2h.c
index 806be528b6d4..0be816ddac16 100644
--- a/drivers/irqchip/irq-renesas-rzv2h.c
+++ b/drivers/irqchip/irq-renesas-rzv2h.c
@@ -793,14 +793,17 @@ static irqreturn_t rzv2h_icu_swint_irq(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
-static int rzv2h_icu_setup_irqs(struct platform_device *pdev, struct irq_domain *irq_domain)
+static int rzv2h_icu_setup_irqs(struct platform_device *pdev,
+				struct rzv2h_icu_priv *priv,
+				struct irq_domain *irq_domain)
 {
-	const struct rzv2h_hw_info *hw_info = rzv2h_icu_data->info;
 	bool irq_inject = IS_ENABLED(CONFIG_GENERIC_IRQ_INJECTION);
-	void __iomem *base = rzv2h_icu_data->base;
+	const struct rzv2h_hw_info *hw_info = priv->info;
+	void __iomem *base = priv->base;
 	struct device *dev = &pdev->dev;
+	unsigned int i, swint_cnt = 0;
 	struct irq_fwspec fwspec;
-	unsigned int i, virq;
+	unsigned int virq;
 	int ret;
 
 	for (i = 0; i < ICU_CA55_INT_COUNT && irq_inject; i++) {
@@ -811,14 +814,19 @@ static int rzv2h_icu_setup_irqs(struct platform_device *pdev, struct irq_domain
 
 		virq = irq_create_fwspec_mapping(&fwspec);
 		if (!virq) {
-			return dev_err_probe(dev, -EINVAL,
-					     "failed to create int-ca55-%u IRQ mapping\n", i);
+			ret = dev_err_probe(dev, -EINVAL,
+					    "failed to create int-ca55-%u IRQ mapping\n", i);
+			goto err_free_swint;
 		}
 
 		ret = devm_request_irq(dev, virq, rzv2h_icu_swint_irq, 0, dev_name(dev),
 				       (void *)(uintptr_t)i);
-		if (ret)
-			return ret;
+		if (ret) {
+			irq_dispose_mapping(virq);
+			goto err_free_swint;
+		}
+
+		swint_cnt++;
 	}
 
 	/* Unmask and clear all IP/CA55 error interrupts */
@@ -841,14 +849,29 @@ static int rzv2h_icu_setup_irqs(struct platform_device *pdev, struct irq_domain
 	fwspec.param[1] = IRQ_TYPE_LEVEL_HIGH;
 
 	virq = irq_create_fwspec_mapping(&fwspec);
-	if (!virq)
-		return dev_err_probe(dev, -EINVAL, "failed to create icu-error-ca55 IRQ mapping\n");
+	if (!virq) {
+		ret = dev_err_probe(dev, -EINVAL, "failed to create icu-error-ca55 IRQ mapping\n");
+		goto err_mask_err;
+	}
 
-	ret = devm_request_irq(dev, virq, rzv2h_icu_error_irq, 0, dev_name(dev), rzv2h_icu_data);
-	if (ret)
-		return ret;
+	ret = devm_request_irq(dev, virq, rzv2h_icu_error_irq, 0, dev_name(dev), priv);
+	if (ret) {
+		irq_dispose_mapping(virq);
+		goto err_mask_err;
+	}
 
 	return 0;
+
+err_mask_err:
+	for (i = 0; i < ICU_NUM_A55ERR; i++)
+		writel_relaxed(0xffffffff, base + ICU_ERINTA55MSK(i));
+err_free_swint:
+	while (swint_cnt--) {
+		virq = irq_find_mapping(irq_domain, ICU_CA55_INT_START + swint_cnt);
+		devm_free_irq(dev, virq, (void *)(uintptr_t)swint_cnt);
+		irq_dispose_mapping(virq);
+	}
+	return ret;
 }
 
 static int rzv2h_icu_probe_common(struct platform_device *pdev, struct device_node *parent,
@@ -856,6 +879,7 @@ static int rzv2h_icu_probe_common(struct platform_device *pdev, struct device_no
 {
 	struct irq_domain *irq_domain, *parent_domain;
 	struct device_node *node = pdev->dev.of_node;
+	struct rzv2h_icu_priv *priv;
 	struct device *dev = &pdev->dev;
 	struct reset_control *resetn;
 	int ret;
@@ -864,17 +888,17 @@ static int rzv2h_icu_probe_common(struct platform_device *pdev, struct device_no
 	if (!parent_domain)
 		return dev_err_probe(dev, -ENODEV, "cannot find parent domain\n");
 
-	rzv2h_icu_data = devm_kzalloc_obj(dev, *rzv2h_icu_data);
-	if (!rzv2h_icu_data)
+	priv = devm_kzalloc_obj(dev, *priv);
+	if (!priv)
 		return -ENOMEM;
 
-	platform_set_drvdata(pdev, rzv2h_icu_data);
+	platform_set_drvdata(pdev, priv);
 
-	rzv2h_icu_data->base = devm_of_iomap(dev, node, 0, NULL);
-	if (IS_ERR(rzv2h_icu_data->base))
-		return PTR_ERR(rzv2h_icu_data->base);
+	priv->base = devm_of_iomap(dev, node, 0, NULL);
+	if (IS_ERR(priv->base))
+		return PTR_ERR(priv->base);
 
-	ret = rzv2h_icu_parse_interrupts(rzv2h_icu_data, node);
+	ret = rzv2h_icu_parse_interrupts(priv, node);
 	if (ret)
 		return dev_err_probe(dev, ret, "cannot parse interrupts\n");
 
@@ -890,24 +914,25 @@ static int rzv2h_icu_probe_common(struct platform_device *pdev, struct device_no
 	if (ret < 0)
 		return dev_err_probe(dev, ret, "pm_runtime_resume_and_get failed\n");
 
-	raw_spin_lock_init(&rzv2h_icu_data->lock);
+	raw_spin_lock_init(&priv->lock);
 
 	irq_domain = irq_domain_create_hierarchy(parent_domain, 0, ICU_NUM_IRQ,
 						 dev_fwnode(dev), &rzv2h_icu_domain_ops,
-						 rzv2h_icu_data);
+						 priv);
 	if (!irq_domain) {
 		dev_err(dev, "failed to add irq domain\n");
 		ret = -ENOMEM;
 		goto pm_put;
 	}
 
-	rzv2h_icu_data->info = hw_info;
+	priv->info = hw_info;
 
-	register_syscore(&rzv2h_irqc_syscore);
-
-	ret = rzv2h_icu_setup_irqs(pdev, irq_domain);
+	ret = rzv2h_icu_setup_irqs(pdev, priv, irq_domain);
 	if (ret)
-		goto pm_put;
+		goto err_remove_domain;
+
+	rzv2h_icu_data = priv;
+	register_syscore(&rzv2h_irqc_syscore);
 
 	/*
 	 * coccicheck complains about a missing put_device call before returning, but it's a false
@@ -915,6 +940,8 @@ static int rzv2h_icu_probe_common(struct platform_device *pdev, struct device_no
 	 */
 	return 0;
 
+err_remove_domain:
+	irq_domain_remove(irq_domain);
 pm_put:
 	pm_runtime_put_sync(dev);
 	return ret;

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

