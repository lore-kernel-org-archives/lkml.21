Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211024;
	b=rxKp49UdOyp7t65VInBcRMbP8mGflqaNuSbmayDXXYZv3zsyellDVN/DJOQPxnkLbAzs
	 yqxjUo2ISU9j6Wrba/Sq4TMfNW5odBzgZxbJsmKltufs5rhMW15rIy5Opf5tv15YuTzey
	 17Mla+GabvoHjxVh2LgaHkfPLTkvSHiGMP82+5BJm8hGxcwK5vpb0ZFdYI1YReMxjQtEb
	 QVOML9ShAjyuY/5MAt1nai7jPH0k2BbwGofAC2X4EnsD50vc/VgXaUedb+1CFIthCWBOL
	 Pt8Dvo0oSfJSKrkdHmMnrAH+py7WeDaJJqlXle5ZnxurcIVd4r0/NHEUehtScqcHSOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211024;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=QuwO0s8BgVexfuluFVKgHtSb7ChcXJgSOVeOyiQislQ=;
	b=vMyVY74PxSXbbpNaydoCgs/JB7G/xcHH3SBKFcRkKkDBzENG1TJPfN2SHj7bw5xdypcL
	 3nWctQ8eYUga4C/dW8eYBbot7idaIzRIAKXTDEpQDLYI/OSdMj5qmxj+egkVz8Jvlgkbk
	 CjzzHSVMKjBTE4OVXgW8C6r7wNryjrYcCJStDb+QJPgbK0uMy/r0StblAzXRG8QfCYAhz
	 qsSnn+TUJaMB+UOr8nNcwtvNgtYRsDT1MC7g9qorTcpYYcpx2TCCzouxxyaY4Hp69kDhp
	 E0nropoLFZgpctXR7kHU57yHOYgFiy6111uIqtH2G7JzQ6QTxbAySTlR77EiKkvzK0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Es9s1SQb;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0B8606A329;
	Wed,  2 Dec 2026 11:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0B8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Es9s1SQb
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56d4c0588;
	Wed, 2 Dec 2026 19:30:19 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: tglx@kernel.org
Cc: radu@rendec.net,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	linux-kernel@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH] irqchip/renesas-rzv2h: Fix potential stale state on probe failure
Date: Wed,  2 Dec 2026 19:30:18 +0800
Message-ID: <20261202-85cdeb22ca-irqchip-renesas@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa236850f7503a1kunmbf6c278f57fbb6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkhOVktLGEIYQ0tPHU9NTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Es9s1SQbOJhBVz/k94PJfbqh5m09pRcNXBqFR0VrkJZlHHVC+ieteWz26drr1UNRasYyjyj3017h0A+6GCCdRtpfVoeSUmbomFobzFiJa65fRWORH6d4UFfgRTT1r5tzuA7FFb52HGS0TUwTjqZA10zebLHZtPb/sWPt+cliP7c=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=QuwO0s8BgVexfuluFVKgHtSb7ChcXJgSOVeOyiQislQ=;
	h=date:mime-version:subject:message-id:from;

An IRQ setup failure releases the managed controller data but leaves its
domain and syscore callbacks registered. Partially created IRQ mappings
also retain controller pointers.

Dispose of each mapping after its managed handler is released, then
remove the domain. Register the syscore callbacks only after IRQ setup
succeeds.

This issue was found by our static analysis tool under development.

Fixes: 61adc4813d67 ("irqchip/renesas-rzv2h: Add CA55 software interrupt support")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/irqchip/irq-renesas-rzv2h.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-renesas-rzv2h.c b/drivers/irqchip/irq-renesas-rzv2h.c
index 806be528b6d4..d9b9d82e44c2 100644
--- a/drivers/irqchip/irq-renesas-rzv2h.c
+++ b/drivers/irqchip/irq-renesas-rzv2h.c
@@ -793,6 +793,16 @@ static irqreturn_t rzv2h_icu_swint_irq(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+static void rzv2h_icu_remove_domain(void *data)
+{
+	irq_domain_remove(data);
+}
+
+static void rzv2h_icu_dispose_mapping(void *data)
+{
+	irq_dispose_mapping((unsigned long)data);
+}
+
 static int rzv2h_icu_setup_irqs(struct platform_device *pdev, struct irq_domain *irq_domain)
 {
 	const struct rzv2h_hw_info *hw_info = rzv2h_icu_data->info;
@@ -815,6 +825,11 @@ static int rzv2h_icu_setup_irqs(struct platform_device *pdev, struct irq_domain
 					     "failed to create int-ca55-%u IRQ mapping\n", i);
 		}
 
+		ret = devm_add_action_or_reset(dev, rzv2h_icu_dispose_mapping,
+					       (void *)(unsigned long)virq);
+		if (ret)
+			return ret;
+
 		ret = devm_request_irq(dev, virq, rzv2h_icu_swint_irq, 0, dev_name(dev),
 				       (void *)(uintptr_t)i);
 		if (ret)
@@ -844,6 +859,11 @@ static int rzv2h_icu_setup_irqs(struct platform_device *pdev, struct irq_domain
 	if (!virq)
 		return dev_err_probe(dev, -EINVAL, "failed to create icu-error-ca55 IRQ mapping\n");
 
+	ret = devm_add_action_or_reset(dev, rzv2h_icu_dispose_mapping,
+				       (void *)(unsigned long)virq);
+	if (ret)
+		return ret;
+
 	ret = devm_request_irq(dev, virq, rzv2h_icu_error_irq, 0, dev_name(dev), rzv2h_icu_data);
 	if (ret)
 		return ret;
@@ -901,14 +921,18 @@ static int rzv2h_icu_probe_common(struct platform_device *pdev, struct device_no
 		goto pm_put;
 	}
 
-	rzv2h_icu_data->info = hw_info;
+	ret = devm_add_action_or_reset(dev, rzv2h_icu_remove_domain, irq_domain);
+	if (ret)
+		goto pm_put;
 
-	register_syscore(&rzv2h_irqc_syscore);
+	rzv2h_icu_data->info = hw_info;
 
 	ret = rzv2h_icu_setup_irqs(pdev, irq_domain);
 	if (ret)
 		goto pm_put;
 
+	register_syscore(&rzv2h_irqc_syscore);
+
 	/*
 	 * coccicheck complains about a missing put_device call before returning, but it's a false
 	 * positive. We still need dev after successfully returning from this function.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
