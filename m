Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152155;
	b=4wDjIc9k1oh8uyZRYa5TYz8f95hVFWg4gvLWid1tKULhPgJSa6ZA0/41BxiaubB3WQbn
	 XFgl+TMyoS+b/38ZiVSY3BUbRsyLxr95f5PEkE8LIQgLOKfbbxDfXw+Qauw+lT0Pdo2aJ
	 rHiEwVFBwK4wJ7eNuUUt4z/ssK4O2tWLN5Un9QDCXrYMYh9eMB18WvICTXahBwA81DZgl
	 SQjQng1THotyo1u+DM08mo9roqAO5U4Uxp+ZcKpyjIOyVniflfSju5qRIpcBk+w2+PF40
	 901CiTi5YiRlYKlPlvxxTVCKd+nMPn5YlzuTvstMYCwnM7igFtRv2HS5tSckhKsdUVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152155;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=xAI1b8aWqdYaqjxGnOVA6gS8t5xeOYHBAsoOxFR3iGY=;
	b=HeyeCK894R4kWwz19G6PG3RWUgL6kJDgONp//shfPrZaGvWxIt3I/qA/7d26WSQosAnF
	 iPh9GP1MvElZVZBmhkXOoZhGR7d7F7hILBIOx5ci7R0ot3/kuxkpYo9rawwPzCm+IFYLq
	 PyGcvVZEZ2KonM+88pru6n7ydq7gd/n7+w4qtEhFClcjxKjgDBmxqs6TcVVE90UPL0szo
	 2eraZ8l4ZVR3IpUTUAjJlcQznDCRWVxk4WBSjwQNCvYnmSjxRrgL8uwJxYACwQgYPXoKp
	 Mq03cfr8cHYBQQAupYGV8ZsFvnpibNzzS+vQ/zmlygiL591p2SakfbKRL8F+/SdEpLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="FxZc5/Cf";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F42606A31D;
	Sun, 13 Dec 2026 08:55:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=FxZc5/Cf
Received: from PKU.. (unknown [223.104.3.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b889e68;
	Sun, 13 Dec 2026 16:55:47 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH v2] soc: qcom: smsm: disable per-entry IRQ before domain removal
Date: Sun, 13 Dec 2026 16:55:42 +0800
Message-Id: <20261213085542.3343923-1-haojiang@stu.pku.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212092845.2753155-1-haojiang@stu.pku.edu.cn>
References: <20261212092845.2753155-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26e9d899a03a1kunma354cc2714cad6
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUIdVkIYHRkfGh1OGk9PGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVSktPVUhVSUlOWVdZFhoPEhUdFFlBWU9LSFVKS0hKT0
	hMVUpLS1VKQktLWQY+
DKIM-Signature: a=rsa-sha256;
	b=FxZc5/CftMlxw2TmAZ+y3SROsdMvFEdH2qMnozpACvzA9L7zJtgbvaTOnFV4M9QyTGTYQDu8udtwy9dc7jcZ9CjNUOy72X+2ga+mtZd2zhDKq6jMqKjmnIhj8VTNhD638aAy/XtWTTpWRJdjrvuKKK+zDtltBdwx3PAx4CcY5ng=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=xAI1b8aWqdYaqjxGnOVA6gS8t5xeOYHBAsoOxFR3iGY=;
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
Changes in v2:
- Add the missing @irq kernel-doc entry for struct smsm_entry, fixing the
  W=1 warning reported by kernel test robot:

    drivers/soc/qcom/smsm.c:120 struct member 'irq' not described in 'smsm_entry'

  No functional change.

Tested in QEMU on Linux 7.4-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_QCOM_SMEM=y, CONFIG_QCOM_SMSM=m) with a fake DT/irq_sim
environment and the unmodified driver: the report reproduces in 3/3
runs on the unpatched kernel, and does not appear in 1/1 run with the
fix applied, while the remove() window is still widened and interrupts
are still injected into it.  v2 only adds a kernel-doc comment, so the
compiled code is unchanged and the same result applies; a W=1 build of
drivers/soc/qcom/smsm.o and scripts/kernel-doc -none report no
kernel-doc warnings, and checkpatch.pl --strict is clean.  A reproducer
is available privately on request.

Frames marked [test_env] in the report below are from the test helper
module that models the fake platform device and irqchip, and that
triggers remove(); they are not part of the driver under test.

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
[    8.731424]  rm_threadfn+0x26/0x50 [test_env]

 drivers/soc/qcom/smsm.c |   26 ++++++++++++++++++++------
 1 file changed, 20 insertions(+), 6 deletions(-)
diff --git a/drivers/soc/qcom/smsm.c b/drivers/soc/qcom/smsm.c
index f6b7266a5..f90fd080b 100644
--- a/drivers/soc/qcom/smsm.c
+++ b/drivers/soc/qcom/smsm.c
@@ -105,6 +105,7 @@ struct qcom_smsm {
  * @remote_state: pointer to this entry's state bits
  * @subscription: pointer to a row in the subscription matrix representing this
  *		entry
+ * @irq:	Linux IRQ number of this entry's threaded interrupt handler
  */
 struct smsm_entry {
 	struct qcom_smsm *smsm;
@@ -117,6 +118,7 @@ struct smsm_entry {
 
 	u32 __iomem *remote_state;
 	u32 __iomem *subscription;
+	int irq;
 };
 
 /**
@@ -446,6 +448,8 @@ static int smsm_inbound_entry(struct qcom_smsm *smsm,
 	if (ret)
 		return ret;
 
+	entry->irq = irq;
+
 	entry->domain = irq_domain_create_linear(of_fwnode_handle(node), 32, &smsm_irq_ops, entry);
 	if (!entry->domain) {
 		dev_err(smsm->dev, "failed to add irq_domain\n");
@@ -632,9 +636,14 @@ static int qcom_smsm_probe(struct platform_device *pdev)
 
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
@@ -650,9 +659,14 @@ static void qcom_smsm_remove(struct platform_device *pdev)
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
