Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261922;
	b=R4ELR84F12PpQNu6Q5xZdGjLbSJVVgpMzWqIftxRjWQzaRftO7vztSDG9iDaZ1ujNeVe
	 6e7Sft3KX5J1Ksh48Foly2hE9aWaS8JwWlpijoxwJwTynFm4brv3zucskeS3lJgr7cEul
	 xFsgkwQeVSNzpeZVDWed0MuH1d8ziPij2jhkSCnS7jNIjjJY9OBCcnGGEiMa01LhX1sBu
	 2qfKaRNM/FwwB0tTnmfpgF7Nv2iBKytmBKtUgi2qcL+xOqHxXvCKQ0clwIl+UA4J/a1rJ
	 dFUAXrxtBEZTEUDLY2SIJj3dtoO0UJmL9maqvlgAh3YLU16MHfjKapjvALceUe5x64Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261922;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=J8sNWp0lQ+1noVr5hk23jxx2fz6z9sMMU7EexkVOHJA=;
	b=WGMq2pD/QSNlTF5SaJ3iHXm30e2l6EGAK4xKykHcE4VkkTRl+DsLtt97i8/V7AKUzOHV
	 9wfENK4mvU7voNeUJ6vpJxXzNG5XXMx1dJgCQg5ajfJoZPxB6RfDkl/SDlvph90QXNKf8
	 4GwOPT0SZcZILPwP88u4YNJPNDmGkm6vBF9qxv1qKevDoFMt3QfQafXvFOtsMY6v+GcAj
	 dGOrO7d0SL2isxdHar8QRCcVYWASPXr6Nbtmi0RMzUF9YFUpZ1PPkL//1I8Sk6BKZ++1V
	 viiCmyn403HKgcZWNn354zsEIM0h3O9UKK1e/IWiShzKQqHSJY5wcy15oW4vTJ98hVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OQJiQv0b;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85212606A682
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85212606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=OQJiQv0b
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796261917; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=J8sNWp0lQ+1noVr5hk23jxx2fz6z9sMMU7EexkVOHJA=;
	b=OQJiQv0bin6I5jbo28EBtucWsVpNQgubX5oJ2EFOXijcuFzYMpwmckAuDYvQBckI/G3dVSD2PCeTWgmUk7PcbxDBlWqTTcQrARFHftRIshBu/b837lQarrM862NmoHWwHj/bpnWyVkA0Ekkpar7XoDNrurknGAglxe2iizpZX3E=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R451e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045133197;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=10;SR=0;TI=SMTPD_---0XGCLwFL_1796261915;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGCLwFL_1796261915 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 03 Dec 2026 09:38:36 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: andre.przywara@arm.com
Cc: mark.rutland@arm.com,
	lpieralisi@kernel.org,
	sudeep.holla@kernel.org,
	salman.nabi@arm.com,
	vvidwans@nvidia.com,
	nirmoyd@nvidia.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH 4/4] firmware: smccc: lfa: Close DT IRQ mapping lifetime
Date: Thu,  3 Dec 2026 09:38:17 +0800
Message-ID: <20261203013817.1215179-5-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
References: <20261102165421.3651202-1-andre.przywara@arm.com>
 <20261203013817.1215179-1-jiangtianfeng@linux.alibaba.com>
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

A failed devm_request_threaded_irq() has no devres entry, so calling
devm_free_irq() during rollback can trigger WARN_ON.

Dispose the OF mapping on request failure instead, and use a common
helper for real teardown that frees a successfully requested IRQ,
disposes its mapping and clears lfa_irq. This also fixes the pre-existing
mapping leak on remove. Independent review finding.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/firmware/smccc/lfa_fw.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/firmware/smccc/lfa_fw.c b/drivers/firmware/smccc/lfa_fw.c
index 0a3bbf76e5f7..0ddfe7b98f5d 100644
--- a/drivers/firmware/smccc/lfa_fw.c
+++ b/drivers/firmware/smccc/lfa_fw.c
@@ -923,6 +923,7 @@ static irqreturn_t lfa_irq_handler_thread(int irq, void *dev_id)
 static int lfa_register_dt(struct device *dev)
 {
 	struct device_node *np;
+	int ret;
 
 	np = of_find_compatible_node(NULL, NULL, "arm,lfa");
 	if (!np)
@@ -933,9 +934,25 @@ static int lfa_register_dt(struct device *dev)
 	if (!lfa_irq)
 		return -ENODEV;
 
-	return devm_request_threaded_irq(dev, lfa_irq, NULL,
-					 lfa_irq_handler_thread, IRQF_COND_ONESHOT,
-					 NULL, NULL);
+	ret = devm_request_threaded_irq(dev, lfa_irq, NULL,
+					lfa_irq_handler_thread, IRQF_COND_ONESHOT,
+					NULL, NULL);
+	if (ret) {
+		irq_dispose_mapping(lfa_irq);
+		lfa_irq = 0;
+	}
+
+	return ret;
+}
+
+static void lfa_remove_dt(struct device *dev)
+{
+	if (!lfa_irq)
+		return;
+
+	devm_free_irq(dev, lfa_irq, NULL);
+	irq_dispose_mapping(lfa_irq);
+	lfa_irq = 0;
 }
 
 static bool lfa_smccc_has_all_functions(void)
@@ -1021,7 +1038,7 @@ static int lfa_smccc_probe(struct arm_smccc_device *sdev)
 		if (!acpi_disabled)
 			lfa_remove_acpi(&sdev->dev);
 		if (lfa_irq)
-			devm_free_irq(&sdev->dev, lfa_irq, NULL);
+			lfa_remove_dt(&sdev->dev);
 		flush_workqueue(fw_comps_update_wq);
 		clean_fw_components_tree();
 		kset_unregister(lfa_kset);
@@ -1036,7 +1053,7 @@ static void lfa_smccc_remove(struct arm_smccc_device *sdev)
 {
 	if (!acpi_disabled)
 		lfa_remove_acpi(&sdev->dev);
-	devm_free_irq(&sdev->dev, lfa_irq, NULL);
+	lfa_remove_dt(&sdev->dev);
 	clean_fw_components_tree();
 	flush_workqueue(fw_comps_update_wq);
 	destroy_workqueue(fw_comps_update_wq);
-- 
2.47.3

