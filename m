Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067731;
	b=y9WJ6x5e2wXVRSrgA+wFEDLucLk8hF3jmJrerjXPxb2fX+8WrCEQYo+x+FUCumybEvsh
	 rCdm3inB72yDiwbEyzoHI4ao7HBImwdQcD/3Ax+CPvgIY2YTvUUE6xw6TvvXAMp5c04wz
	 7HFZHN94MecLbXJhr288w3+BeEu08P4mYDsz4heIMVjO+OemDc51+DrAz1P/zGd6zTOC1
	 8yiZPBbV1oC9jc6KgwRxlaDaGnIPHtFx+Dg0FLM2/8V+S998B7/Q2+reehkvevXExpj4x
	 itNA3aJ4xcBZQ6gWOBEJ2x7TDPX6BadAESJkRkXnSuLKdRLfJ4/RWwwavudBlH2yHeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067731;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=AE5Nhw8gOeRjS0/QZ+XgWU7me8qytbFSjylgH9jU/Hc=;
	b=2QEYX6Vwi39/8wDWc+izeoBbJL5U4SJWTNYb6GDwU6PWv1deXPe8BrD1uMyYYlG94GH6
	 K5Gfc/drkcVF8+i6A68xxX/ODZIEzQxO/Qr8cX4sEhaWH/26RUD6C0i4CxEX5CH65suU8
	 RIMjQOldOGp5JE9kvoy1wENwXcvF65uRxsEFJ0zy3YOpiAtJqzlsExcQedSsoIpGjOHt1
	 AbfGl3nF+Ou2R39Vq25ZgGMUZlrQ2lW3CxxuhRthb6RdgRZ1KBn3PvIeH2OTnKLTfKIsG
	 f5Gka4SHyrER8PNrtLwYjzoyfgVdurxwlOsc1DTGjau7sVAhhJy9KAvk7h1rjym1N5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=P1hWpvJ1;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1543B606A32D;
	Sat, 12 Dec 2026 09:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1543B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=P1hWpvJ1
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad910f7;
	Sat, 12 Dec 2026 17:28:46 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] soc: qcom: smsm: disable per-entry IRQ before domain removal
Date: Sat, 12 Dec 2026 17:28:45 +0800
Message-Id: <20261212092845.2753155-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa269955ee603a1kunmaaf7e0ea1110e7
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGk0dVhgZT0lMGE5IHUhKTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=P1hWpvJ1a93YlwgDX7JsVS6nIfQL2xRet7e6rlta2WI9Cw1g7/lgm+BrIbVbV6pRkHo/QS76GngCbX0mXiLXKKSpJvi2vmwOx32Gw9twjVrl51KgkthgZrqXy0wyMwNIeoOTod6LZ2cr7naAfrK8AUnw9swyqBH46gDK9UsNbWo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=AE5Nhw8gOeRjS0/QZ+XgWU7me8qytbFSjylgH9jU/Hc=;
	h=date:mime-version:subject:message-id:from;

qcom_smsm_remove() tears down each entry's irq_domain with
irq_domain_remove() and lets the driver core release the devres-managed
threaded IRQ only afterwards. smsm_intr() resolves the cascaded child
interrupts through entry->domain in irq_find_mapping(), so a
remote-system interrupt that is delivered between the domain teardown
and free_irq() makes the threaded handler read the freed struct
irq_domain: a slab-use-after-free in __irq_resolve_mapping(). The same
ordering exists in the probe error path (unwind_interfaces), and every
interrupt-controller entry registers its own IRQ from its child DT
node, so freeing one IRQ would not close the window for the others.

The report below was captured in QEMU on a 7.4-rc6 kernel built with
CONFIG_KASAN=y and CONFIG_DEBUG_SHIRQ=y, with the unmodified smsm
driver. qcom_smsm_remove() frees the domain, and the threaded handler
for IRQ 26 reads it while remove() is still running.

Fix this by caching the Linux IRQ number of each entry when its
threaded handler is set up, and by disabling that IRQ before
irq_domain_remove() runs, in both qcom_smsm_remove() and the probe
unwind path.  The IRQ remains devres-managed: it stays requested by
devm_request_threaded_irq() and is released by devres_release_all()
later.  disable_irq() keeps smsm_intr() from being invoked and also
waits for a threaded handler that is already running, so smsm_intr()
cannot resolve a child interrupt through a domain after it has been
freed; no explicit free_irq() is needed.

Fixes: c97c4090ff72 ("soc: qcom: smsm: Add driver for Qualcomm SMSM")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_QCOM_SMEM=y, CONFIG_QCOM_SMSM=m) with a fake DT/irq_sim
environment and the unmodified driver: the report reproduces in 3/3
runs on the unpatched kernel, and does not appear in 1/1 run with this
patch applied, while the remove() window is still widened and
interrupts are still injected into it.  The patch builds without new
warnings and passes checkpatch.  A reproducer is available privately on
request.

[    8.730365] BUG: KASAN: slab-use-after-free in __irq_resolve_mapping+0x5f/0x210
[    8.730390] Read of size 4 at addr ffff88800cc95908 by task irq/26-smsm/81
[    8.730579]  __irq_resolve_mapping+0x5f/0x210
[    8.730598]  smsm_intr+0x1a0/0x1c0 [smsm]
[    8.730682]  irq_thread_fn+0x40/0xb0
[    8.730709]  irq_thread+0x28a/0x4b0
[    8.730794]  kthread+0x1d7/0x220
[    8.730930] Allocated by task 80:
[    8.730985]  __irq_domain_instantiate+0xb0/0x8a0
[    8.730996]  irq_domain_create_linear.constprop.0+0x9f/0xe0 [smsm]
[    8.731009]  qcom_smsm_probe+0x72c/0xaa0 [smsm]
[    8.731246] Freed by task 83:
[    8.731307]  kfree+0x31f/0x500
[    8.731318]  qcom_smsm_remove+0x66/0xf0 [smsm]

 drivers/soc/qcom/smsm.c |   25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)
diff --git a/drivers/soc/qcom/smsm.c b/drivers/soc/qcom/smsm.c
index f6b7266a5..2c6ab1ec3 100644
--- a/drivers/soc/qcom/smsm.c
+++ b/drivers/soc/qcom/smsm.c
@@ -117,6 +117,7 @@ struct smsm_entry {
 
 	u32 __iomem *remote_state;
 	u32 __iomem *subscription;
+	int irq;
 };
 
 /**
@@ -446,6 +447,8 @@ static int smsm_inbound_entry(struct qcom_smsm *smsm,
 	if (ret)
 		return ret;
 
+	entry->irq = irq;
+
 	entry->domain = irq_domain_create_linear(of_fwnode_handle(node), 32, &smsm_irq_ops, entry);
 	if (!entry->domain) {
 		dev_err(smsm->dev, "failed to add irq_domain\n");
@@ -632,9 +635,14 @@ static int qcom_smsm_probe(struct platform_device *pdev)
 
 unwind_interfaces:
 	of_node_put(node);
-	for (id = 0; id < smsm->num_entries; id++)
-		if (smsm->entries[id].domain)
-			irq_domain_remove(smsm->entries[id].domain);
+	for (id = 0; id < smsm->num_entries; id++) {
+		if (!smsm->entries[id].domain)
+			continue;
+
+		if (smsm->entries[id].irq > 0)
+			disable_irq(smsm->entries[id].irq);
+		irq_domain_remove(smsm->entries[id].domain);
+	}
 
 	qcom_smem_state_unregister(smsm->state);
 out_put:
@@ -650,9 +658,14 @@ static void qcom_smsm_remove(struct platform_device *pdev)
 	struct qcom_smsm *smsm = platform_get_drvdata(pdev);
 	unsigned id;
 
-	for (id = 0; id < smsm->num_entries; id++)
-		if (smsm->entries[id].domain)
-			irq_domain_remove(smsm->entries[id].domain);
+	for (id = 0; id < smsm->num_entries; id++) {
+		if (!smsm->entries[id].domain)
+			continue;
+
+		if (smsm->entries[id].irq > 0)
+			disable_irq(smsm->entries[id].irq);
+		irq_domain_remove(smsm->entries[id].domain);
+	}
 
 	for (id = 0; id < smsm->num_hosts; id++)
 		mbox_free_channel(smsm->hosts[id].mbox_chan);
-- 
2.34.1
