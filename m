Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067721;
	b=EzLYLFoE71Q/GUJvniS2cuu2jiOQVONjnGIBd2nFpQJzkozQ8u23MzPCU6ZV1u97w4E1
	 NGS6YmB1dwqimucIFzOsHGpoZqRubQemd94LqO5M+m3rf4SASi0KYr9M45FzniW5WM8Fi
	 kGNdimmYUoKp3iPlc8IUuzpvr8L7U+04p1tDYoyvbLArVWIU246nBEOmoUSM76mKJXURc
	 18UFHzXcUVuEjlxQjKvdHHilkGgO9TkBqGlEftQ53TfJ9PqaqdNSWhnXDWCrkzu9f+C4W
	 +JOmAdL8xNZ+msnsBXtI5ACrgg4B++w3jR8kZRReHD6mPIgb3n21VUavrLzIX2oGDNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067721;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=ue9c4tkLuxf0FgFSd21DcEQZzcm7jzg4LsKvsejJk8k=;
	b=1DfJeCSREvipyV+swt2jQIi98cmehyB5rcj+H4xDJMLcPMPv8cI9IzvBL5EVvksL7NEd
	 R+fYt2WA7ZZZZyntRY6pg24d/8A4TWRaKVS3v7AaxUQKyJ6rPjOCQoWHqFSnGQ2dHxX9l
	 PufJoP8SjuvMv/YLPNPgPAM1dXqXIiyKfTVI1PKRq0P37IctBpY0/xRB3rbDNTtM8wZhy
	 zyR9OFNhUuKjZCwiyCqVgTiCVGUZ7errta5r+jesw9zv5AZHZcV5IEhgKEResCKafZQud
	 qmk5Jttah9UeylrLQ8NBFpKTXC1afMVP/tCSAyIqX6Jlxmp7FcrKbOd4LE7LQ6tY41Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ElIDPppm;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70C5606A31A;
	Sat, 12 Dec 2026 09:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C70C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=ElIDPppm
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad92670;
	Sat, 12 Dec 2026 17:28:36 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] soc: qcom: smp2p: disable the IRQ before removing the irq domain
Date: Sat, 12 Dec 2026 17:28:35 +0800
Message-Id: <20261212092835.2753082-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26995383a03a1kunmbb13fcff1110cb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDT09KVk5IGElDHkIdSUpNHVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=ElIDPppmFRuF+DUEfpARQxCmiDvMSCrj9xGTulX2f0Hv92NEvTZcSajU1MLJomSgyTK++84o6rnQgdunjN4zkGzCV3UIQnZRn58zwA6qpwQmQq9P77AXtxwNcYAGPfjmJDA5cPLMjEAo71HfI/MpVJzKJn+mmo7uW4Yvsoog1kE=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ue9c4tkLuxf0FgFSd21DcEQZzcm7jzg4LsKvsejJk8k=;
	h=date:mime-version:subject:message-id:from;

qcom_smp2p_remove() destroys every inbound irq_domain with
irq_domain_remove() while the threaded IRQ installed by
qcom_smp2p_probe() is still registered. The IRQ is devres-managed and is
only released by devres_release_all() after qcom_smp2p_remove() returns,
so an interrupt in that window wakes qcom_smp2p_intr(), which calls
qcom_smp2p_notify_in() and then irq_find_mapping() on the freed
irq_domain, reading domain->revmap_size from freed memory.

The same ordering exists in the probe rollback path. When
dev_pm_set_wake_irq() fails, set_wake_irq_fail/unwind_interfaces removes
the domains while the IRQ requested earlier in qcom_smp2p_probe() is
still installed, so the same use-after-free is reachable from there.

A KASAN report in qcom_smp2p_intr() from the removal path is included
below.  Stop the interrupt before the domains are destroyed, in
qcom_smp2p_remove() and in the set_wake_irq_fail rollback of
qcom_smp2p_probe(), where the IRQ is known to be registered: disable
the IRQ after dev_pm_clear_wake_irq() and before the first
irq_domain_remove().  disable_irq() keeps qcom_smp2p_intr() from being
invoked while the domains are being torn down and also waits for a
handler that is already running, so qcom_smp2p_notify_in() can no
longer call irq_find_mapping() on a freed domain.  The IRQ stays
devres-managed by devm_request_threaded_irq(), so devres_release_all()
still releases it and no explicit free_irq() is needed.

Fixes: 1a561c521ba9 ("soc: qcom: smp2p: Add wakeup capability to SMP2P IRQ")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on 7.4.0-rc6 (CONFIG_KASAN=y, CONFIG_DEBUG_SHIRQ=y,
CONFIG_QCOM_SMP2P=m).  Without the change, 4/4 runs report the
slab-use-after-free below; with the change applied, 1/1 run completes
with no KASAN report, while the interrupt is still injected into the
remove() window.  The remove() window was widened in the test environment
only; the driver source and the module under test were not changed.  The
set_wake_irq_fail rollback is compile-tested only, as the stub device
always probes successfully.  A reproducer is available privately on
request.

 [   11.244653] BUG: KASAN: slab-use-after-free in __irq_resolve_mapping+0x5f/0x210
 [   11.244679] Read of size 4 at addr ffff88800bfce908 by task irq/26-qcom_smp/80
 [   11.244745] Call Trace:
 [   11.244874]  __irq_resolve_mapping+0x5f/0x210
 [   11.244893]  qcom_smp2p_intr+0x3c7/0x980 [smp2p]
 [   11.245380] Allocated by task 79:
 [   11.245479]  qcom_smp2p_probe+0x4e7/0xd10 [smp2p]
 [   11.245762] Freed by task 87:
 [   11.245824]  qcom_smp2p_remove+0x57/0xe0 [smp2p]

 drivers/soc/qcom/smp2p.c |    7 +++++++
 1 file changed, 7 insertions(+)
diff --git a/drivers/soc/qcom/smp2p.c b/drivers/soc/qcom/smp2p.c
index 027c588ee..e1b9bcc9c 100644
--- a/drivers/soc/qcom/smp2p.c
+++ b/drivers/soc/qcom/smp2p.c
@@ -736,6 +736,8 @@ static int qcom_smp2p_probe(struct platform_device *pdev)
 
 set_wake_irq_fail:
 	dev_pm_clear_wake_irq(&pdev->dev);
+	if (irq > 0)
+		disable_irq(irq);
 
 unwind_interfaces:
 	list_for_each_entry(entry, &smp2p->inbound, node)
@@ -760,9 +762,14 @@ static void qcom_smp2p_remove(struct platform_device *pdev)
 {
 	struct qcom_smp2p *smp2p = platform_get_drvdata(pdev);
 	struct smp2p_entry *entry;
+	int irq;
 
 	dev_pm_clear_wake_irq(&pdev->dev);
 
+	irq = platform_get_irq(pdev, 0);
+	if (irq > 0)
+		disable_irq(irq);
+
 	list_for_each_entry(entry, &smp2p->inbound, node)
 		irq_domain_remove(entry->domain);
 
-- 
2.43.0
