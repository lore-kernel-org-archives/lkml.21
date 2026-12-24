Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121935;
	b=k0ZA5Bj7MefSkFSNOhR66zrfXZE7osDssHNGMzhy9kkOoFbs1ZSu7egyzzQLbEhfObw4
	 7DyCXCVW7WEd8Ju8PBcSc/B5G+x8cV6gkJTrzVAj6kvsYeFYQQt1TZI+0ySTW7a91t7ZW
	 066Xosc2Zczc4RXgu0VQkrBXc8hVM+qjkUB9pSslCn+v0KIk6lszy5ggCn3czrypoh6rn
	 bBI15UJ0pTHu/n9hf+olhXTEva0giFHXx4RaEkJrrzGN/Tf588dyzGpsBHTGcaWEjIOPd
	 Ml/iVSBQd/kYJRxoGy2Kl700B/HWWF2bDF126GoofxzfY8eMPDRHNSule5cNb8WS5Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121935;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=PINl+P5VtKGZs4ME51GnsHeL7/raJ5ysY2Z6UaciHDA=;
	b=23SsE81cCOO45pA0FuoadCOFz8u9FOTh7Fti/10XjR/fi5IUVYcpJk9ADA7/o1I4lexS
	 AaVzqvAtWUrjlIICNS8AzByM3NXWT85/7RZ522HABO5EGTEFu+7Q+KzDqS26gwnH1coBo
	 pXkhqNToDNB4wd11Ah0jjV2od8UwPwtMc4hgTwtjPn4Lwh4mSAG1daT0un4w1iCS/snLh
	 lIQrd3W8qCSnmqzAX1+571Hwth9GsDeCbH9QsgubcWA0msHb3cPveKjl6bdVB357o9ARj
	 BJXxm/cyRpkZ217iDeXJWqVJoc2RvXLMVnnuIHormg2QVOIyU9c2+3Yn8cUUAACMnpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Cztyyt1n;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5297606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5297606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Cztyyt1n
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 722463e11;
	Thu, 24 Dec 2026 22:18:45 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tglx@kernel.org,
	nm@ti.com,
	kristo@kernel.org,
	ssantosh@kernel.org,
	hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org
Cc: radu@rendec.net,
	afd@ti.com,
	maz@kernel.org,
	ioana.ciornei@nxp.com,
	alexander.stein@ew.tq-group.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2 2/3] irqchip/ti-sci-intr: Dispose of mappings and remove domain on unbind
Date: Thu, 24 Dec 2026 22:18:40 +0800
Message-ID: <20261224141841.1265627-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
References: <20261224141841.1265627-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2a86b2bea03a1kunmf4c5a2541d69b6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTBoaVhlOGR4aSE1OSE8YGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0hKTE
	xJVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Cztyyt1nkPJ8NofwjGJqV7oT724u5Fk5NlqeEqmOf668i/g9ub3DZ2KOQQK5mbuqNvzbk3kcRUVV5GMq/xK6XnBHKqRk+DchBwiD6lUH9motky9dsAdfa2YWshquiZhDtaML+OOIrYLtyBg/j14BEekMkirvUX95kbVDm0+wKkE=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=PINl+P5VtKGZs4ME51GnsHeL7/raJ5ysY2Z6UaciHDA=;
	h=date:mime-version:subject:message-id:from;

ti_sci_intr_irq_domain_driver can be built as a loadable module, but it
leaves its hierarchical IRQ domain and any mapped virtual IRQs
registered when the platform device is unbound or the module is
unloaded, after devres releases the TISCI handle, output IRQ resources,
and private state.

Because the domain is created as a tree domain (size 0) for arbitrary
router input numbers, track allocated virtual IRQs in an XArray and
dispose of any remaining mappings via irq_dispose_mapping() in .remove()
before calling irq_domain_remove().

Fixes: cd844b0715ce ("irqchip/ti-sci-intr: Add support for Interrupt Router driver")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Changes in v2:
- Dispose of active IRQ mappings before calling irq_domain_remove(), as
  pointed out by Radu Rendec and Andrew Davis. Since ti-sci-intr uses a
  tree domain (size = 0), track allocated virqs in an XArray rather than
  iterating over a fixed hwirq range.

 drivers/irqchip/irq-ti-sci-intr.c | 44 ++++++++++++++++++++++++++++---
 1 file changed, 40 insertions(+), 4 deletions(-)

diff --git a/drivers/irqchip/irq-ti-sci-intr.c b/drivers/irqchip/irq-ti-sci-intr.c
index 1d2e5af3ac4f..6b9efe2d1149 100644
--- a/drivers/irqchip/irq-ti-sci-intr.c
+++ b/drivers/irqchip/irq-ti-sci-intr.c
@@ -16,12 +16,15 @@
 #include <linux/of_irq.h>
 #include <linux/platform_device.h>
 #include <linux/soc/ti/ti_sci_protocol.h>
+#include <linux/xarray.h>
 
 /**
  * struct ti_sci_intr_irq_domain - Structure representing a TISCI based
  *				   Interrupt Router IRQ domain.
  * @sci:	Pointer to TISCI handle
  * @out_irqs:	TISCI resource pointer representing INTR irqs.
+ * @domain:	Pointer to Interrupt Router IRQ domain
+ * @virqs:	XArray tracking active virtual IRQs mapped in @domain
  * @dev:	Struct device pointer.
  * @ti_sci_id:	TI-SCI device identifier
  * @type:	Specifies the trigger type supported by this Interrupt Router
@@ -29,6 +32,8 @@
 struct ti_sci_intr_irq_domain {
 	const struct ti_sci_handle *sci;
 	struct ti_sci_resource *out_irqs;
+	struct irq_domain *domain;
+	struct xarray virqs;
 	struct device *dev;
 	u32 ti_sci_id;
 	u32 type;
@@ -124,6 +129,7 @@ static void ti_sci_intr_irq_domain_free(struct irq_domain *domain,
 	data = irq_domain_get_irq_data(domain, virq);
 	out_irq = (uintptr_t)data->chip_data;
 
+	xa_erase(&intr->virqs, virq);
 	intr->sci->ops.rm_irq_ops.free_irq(intr->sci,
 					   intr->ti_sci_id, data->hwirq,
 					   intr->ti_sci_id, out_irq);
@@ -216,6 +222,7 @@ static int ti_sci_intr_irq_domain_alloc(struct irq_domain *domain,
 					unsigned int virq, unsigned int nr_irqs,
 					void *data)
 {
+	struct ti_sci_intr_irq_domain *intr = domain->host_data;
 	struct irq_fwspec *fwspec = data;
 	unsigned int hwirq_type;
 	unsigned long hwirq;
@@ -229,6 +236,16 @@ static int ti_sci_intr_irq_domain_alloc(struct irq_domain *domain,
 	if (out_irq < 0)
 		return out_irq;
 
+	err = xa_err(xa_store(&intr->virqs, virq, xa_mk_value(virq), GFP_KERNEL));
+	if (err) {
+		intr->sci->ops.rm_irq_ops.free_irq(intr->sci,
+						   intr->ti_sci_id, hwirq,
+						   intr->ti_sci_id, out_irq);
+		ti_sci_release_resource(intr->out_irqs, out_irq);
+		irq_domain_free_irqs_parent(domain, virq, 1);
+		return err;
+	}
+
 	irq_domain_set_hwirq_and_chip(domain, virq, hwirq,
 				      &ti_sci_intr_irq_chip,
 				      (void *)(uintptr_t)out_irq);
@@ -244,7 +261,7 @@ static const struct irq_domain_ops ti_sci_intr_irq_domain_ops = {
 
 static int ti_sci_intr_irq_domain_probe(struct platform_device *pdev)
 {
-	struct irq_domain *parent_domain, *domain;
+	struct irq_domain *parent_domain;
 	struct ti_sci_intr_irq_domain *intr;
 	struct device_node *parent_node;
 	struct device *dev = &pdev->dev;
@@ -292,18 +309,36 @@ static int ti_sci_intr_irq_domain_probe(struct platform_device *pdev)
 		return PTR_ERR(intr->out_irqs);
 	}
 
-	domain = irq_domain_create_hierarchy(parent_domain, 0, 0, dev_fwnode(dev),
-					     &ti_sci_intr_irq_domain_ops, intr);
-	if (!domain) {
+	xa_init(&intr->virqs);
+
+	intr->domain = irq_domain_create_hierarchy(parent_domain, 0, 0,
+						   dev_fwnode(dev),
+						   &ti_sci_intr_irq_domain_ops,
+						   intr);
+	if (!intr->domain) {
 		dev_err(dev, "Failed to allocate IRQ domain\n");
 		return -ENOMEM;
 	}
 
+	platform_set_drvdata(pdev, intr);
 	dev_info(dev, "Interrupt Router %d domain created\n", intr->ti_sci_id);
 
 	return 0;
 }
 
+static void ti_sci_intr_irq_domain_remove(struct platform_device *pdev)
+{
+	struct ti_sci_intr_irq_domain *intr = platform_get_drvdata(pdev);
+	unsigned long virq;
+	void *entry;
+
+	xa_for_each(&intr->virqs, virq, entry)
+		irq_dispose_mapping(virq);
+
+	xa_destroy(&intr->virqs);
+	irq_domain_remove(intr->domain);
+}
+
 static const struct of_device_id ti_sci_intr_irq_domain_of_match[] = {
 	{ .compatible = "ti,sci-intr", },
 	{ /* sentinel */ },
@@ -312,6 +347,7 @@ MODULE_DEVICE_TABLE(of, ti_sci_intr_irq_domain_of_match);
 
 static struct platform_driver ti_sci_intr_irq_domain_driver = {
 	.probe = ti_sci_intr_irq_domain_probe,
+	.remove = ti_sci_intr_irq_domain_remove,
 	.driver = {
 		.name = "ti-sci-intr",
 		.of_match_table = ti_sci_intr_irq_domain_of_match,
-- 
2.43.0

