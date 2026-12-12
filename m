Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067917;
	b=BH5b66bgYxwFgk+EKyAkbYRNLIxF+ZOleOb0PnyIJY2F9krjRIoR7xfkbE0yLlADyDIo
	 rtg5P3e3HAL9muGGbsiXqgA1xVaHpz4Dq8/RfTNl8zU9z2XxrePzoz9Oqjpe2K5WSZZEl
	 8d377Uy8Frw7V46BtR2mfYozfYkxXz+JxQe8D5LssbEIml1qZ7c4AC+Vj2L/9mIk+xErj
	 h+LgqSy+xIIxzIuEKvEMqthbRMKthEBlx3G3jKeLoWq933vaU70zSwS/RXHuXyqWOM4sa
	 qxQQxZ9UgIDh+euuMo9N9+zeYEcWWe9ehe3lv2sJ3mTWMMU4BmepCA3jB4mg7ZTcPVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067917;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=xmy4OInAXv46znzJ4AAAKj6F6uYfw/9l1Ze7uhaKQyY=;
	b=O3A5QofcjTsbV7kAz7Yfonc9oN60ob66T0+DhN1jnA2YVAR79QsxCtkvcE4n+XPcIyEe
	 m1b0wD9BBMC9ejtcsEm8cHhLU9Mab5hO3NulRXw/QRHd1iICIDrifZU5z0yn1l5UN4pKY
	 Nx0vOBA/1QkoAftiPdT8sGv8qaq9Vt3YmN/DyH2cx4GVcRfaE5Qj2s26y63RRTCdYuC5L
	 ptpQcRGru8v3X4Ep9dfP2GSFPLwf4PxG8WWmJTIHQjDhD3SEmDwBowXrH88KTiaM81ILI
	 z9cXmrSgPorGyJQIgvMy7m2V9nelsb3X+tvBCsk1X28JEJaC4eXhCn2VU6UxmYmZ1iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=O9soCltq;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5FF606A33A;
	Sat, 12 Dec 2026 09:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB5FF606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=O9soCltq
Received: from PKU.. (unknown [61.148.245.227])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ad9c144;
	Sat, 12 Dec 2026 17:31:53 +0800 (GMT+08:00)
From: Hao Jiang <haojiang@stu.pku.edu.cn>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Hao Jiang <haojiang@stu.pku.edu.cn>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] soc: qcom: pdr: stop the workers before freeing the lookups
Date: Sat, 12 Dec 2026 17:31:52 +0800
Message-Id: <20261212093152.2754830-1-haojiang@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26998372503a1kunm83d8970e11138e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCT0IdVkNCTh5CTU8dQ00aHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKT0NVSU9OVUlJTFlXWRYaDxIVHRRZQVlPS0hVSktISk
	9ITFVKS0tVSkJLS1kG
DKIM-Signature: a=rsa-sha256;
	b=O9soCltqvBW8g9FZGvQCGeBB2h47rIcUpziULL23K6BcjfTgzKNzHrqc7qOMlJkg3Kvm7S9eJnVuuik7CrTAfFWWuAcqeDxPCzpdr0mzeXoN64Tt+SuVZujhfwJ/+3I8RMdvXA8VHzOhxEEqvgmpUlhlaF16AjkSvDrw0dnfV9M=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=xmy4OInAXv46znzJ4AAAKj6F6uYfw/9l1Ze7uhaKQyY=;
	h=date:mime-version:subject:message-id:from;

pdr_handle_release() frees every struct pdr_service hanging off
pdr->lookups before it cancels pdr->indack_work.  pdr_indack_work()
walks pdr->indack_list without taking list_lock and stores into the
pdr_service it reaches through ind->pds, so an indication that was
queued before the teardown can still be processed after its lookup has
been freed.  A KASAN report for the write of pds->state in a freed
object is included below.

The failure reproduces on Linux 7.4-rc6 (292ac9b693fa) with the
unmodified pdr_interface module, using a minimal PDR client and a stub
ADSP provider that sends SERVREG_STATE_UPDATED_IND indications.  The
same report is produced on current mainline (07aa4b02beee).

Fix the order of the teardown: release the two QMI handles first, so no
indication callback can queue pdr_indack_work any more; cancel the
three works next, which waits for a running pdr_indack_work to finish
its status callback; then free the lookups; destroy the workqueues and
free the handle last.  The lookup free loop and the two
qmi_handle_release() calls swap places, so the change is a 7-line move
and the existing ordering that keeps queue_work() away from a destroyed
workqueue is kept.

Fixes: fbe639b44a82 ("soc: qcom: Introduce Protection Domain Restart helpers")
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Hao Jiang <haojiang@stu.pku.edu.cn>
---
Tested in QEMU on Linux 7.4-rc6 (292ac9b693fa) and on current mainline
(07aa4b02beee), with CONFIG_KASAN=y.  Without the patch the unmodified
module reports the KASAN use-after-free below in 3 of 3 runs on
7.4-rc6 and in 2 of 2 runs on mainline; with the patch applied the same
trigger produces no KASAN report and no kernel warning in 2 of 2 runs,
and the teardown completes.
A reproducer is available privately on request.

[   12.485936] ==================================================================
[   12.485940] BUG: KASAN: slab-use-after-free in pdr_indack_work+0xbf/0x200 [pdr_interface]
[   12.485954] Write of size 4 at addr ffff88800b7386a0 by task kworker/u9:0/87
[   12.485985] Workqueue: pdr_indack_wq pdr_indack_work [pdr_interface]
[   12.486070]  pdr_indack_work+0xbf/0x200 [pdr_interface]
[   12.486082]  process_one_work+0x5a2/0xcf0
[   12.486140]  worker_thread+0x30a/0x5a0
[   12.486156]  kthread+0x1d7/0x220
[   12.486227] Allocated by task 85:
[   12.486255]  pdr_add_lookup+0x90/0x230 [pdr_interface]
[   12.486289] Freed by task 88:
[   12.486320]  pdr_handle_release+0x1bb/0x200 [pdr_interface]
[   12.486365] The buggy address is located 160 bytes inside of
[   12.486365]  freed 192-byte region [ffff88800b738600, ffff88800b7386c0)

 drivers/soc/qcom/pdr_interface.c |   14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)
diff --git a/drivers/soc/qcom/pdr_interface.c b/drivers/soc/qcom/pdr_interface.c
index 6d879e154..b0ebf15e1 100644
--- a/drivers/soc/qcom/pdr_interface.c
+++ b/drivers/soc/qcom/pdr_interface.c
@@ -715,6 +715,13 @@ void pdr_handle_release(struct pdr_handle *pdr)
 	if (IS_ERR_OR_NULL(pdr))
 		return;
 
+	qmi_handle_release(&pdr->locator_hdl);
+	qmi_handle_release(&pdr->notifier_hdl);
+
+	cancel_work_sync(&pdr->locator_work);
+	cancel_work_sync(&pdr->notifier_work);
+	cancel_work_sync(&pdr->indack_work);
+
 	mutex_lock(&pdr->list_lock);
 	list_for_each_entry_safe(pds, tmp, &pdr->lookups, node) {
 		list_del(&pds->node);
@@ -722,16 +729,9 @@ void pdr_handle_release(struct pdr_handle *pdr)
 	}
 	mutex_unlock(&pdr->list_lock);
 
-	cancel_work_sync(&pdr->locator_work);
-	cancel_work_sync(&pdr->notifier_work);
-	cancel_work_sync(&pdr->indack_work);
-
 	destroy_workqueue(pdr->notifier_wq);
 	destroy_workqueue(pdr->indack_wq);
 
-	qmi_handle_release(&pdr->locator_hdl);
-	qmi_handle_release(&pdr->notifier_hdl);
-
 	kfree(pdr);
 }
 EXPORT_SYMBOL_GPL(pdr_handle_release);
-- 
2.43.0
