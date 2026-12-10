Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796925841;
	b=yswiRSjO6+6GTEQTfR47mTB+0mwrZmRn+Km9ezfwyIG+TuV/Z0qxeZX+H1+sYXod9Ijw
	 IA4hlRsj8je2q4ZdcqKw163767dAenIEhjUFBPgqaK5R3+enBb9mkfg/Q+ClNvqiUt108
	 KbwpR9/ierYX4eznFaTa7sThajXKlbVfDaUYQSzAhxqRDw6jgafaM47zc9+aW5PeBZezY
	 2QJMGCL7m+qVuDgGznSF/sODdBvsvcT2VIXGA/9Zz7bU1xgqV0QNBJi5wGRGJkvXrlhyJ
	 GH21RH+gcJ5crSLwnqhyjOi71ZmgT6IGCd3ud2fvyeFw5cwEbgP9dQtQxpfcYXA1MGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925841;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=9IoghA6EgSXrzD0QzsyJm8Yf3RkIDb5fzBHHrOG5Hfk=;
	b=nCs6+9svjtfNtJovBooQW/HR4nFLH+7qxyZYJAB+0VWIhA5qNANyP7YKRQTdSv5tQkPd
	 PbawqiTzLwgcmZQLRr1xzwJCLwZ3lLI4Wh0HaFIjE2xWw5GCS217lu3WtlgoaLTVUuQXC
	 MkGLYRyGJ4RQjDm+fDJNg5Lt4pVzsS3LR155f1AlwcQfKuEx3r396io/nVF1cBxHpdQ6c
	 kPaL5OjWdwTf/app6Er76HcGSRkm0OWBGT9XenXmZZKrky6/ixTPrAwB/VAiXvLrybGdK
	 CnV4xHm5KWzuEZGVOHW4onQcKy/qVAhwlXGz3RS0wH0JqU6jr6MRCKFnQc/S/RJdx/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0oan+F6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A82606A31A;
	Thu, 10 Dec 2026 18:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D0oan+F6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796925841;
	b=WDrEKNDMHlzk3BzVkVmq2AFzgCDLrD3gCRGz/9u6+dUbRbXXXIttRAvCXr9mbZh55RkI
	 ix4oCRyUg1ue5C3tyRs/M1IgEP79OlN3d6BHB6jbu9FnjAsrt5chzJpufalK5ib1CzvLG
	 peEcMbM23fNvfyo6cvcnhRPS2WWFL70rVLghbaxyiNPetldP479qQeFx35qy2IemREFZd
	 moMQko8C7xzcsFQLptE8/z4d/a5ikeAVNcty9tVqHlJaG4TXvwE4uZ56caQuqgr/wpW+J
	 wDNher3jwjAjevIlDYpZpgjcODjZSqRIiklkKkXJB6XWYcdrLTzcu1SBzE2vLurOo4A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796925841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=9IoghA6EgSXrzD0QzsyJm8Yf3RkIDb5fzBHHrOG5Hfk=;
	b=Fm4j8o/PojhfMNumymzHp5AFk9T1Tz902Bp53/IMi1Mot8dAL5g5TCQsggRpR4ukhcV2
	 eLRHhba1rCy10LYbhVeIxW/ujtieZfPJFS+nMYjZW+AuS0AKx58meEQMR3MBiDbuXxZP0
	 v8kcLtNadH49g6vFGS17PiMHpotomghll6JtmahXvF58irdWcLkh303d2Cma09ogWihBq
	 KXkJqogG4i3d1ACcISNELHcWqIGYxWQgQqZer2p7/2advwjVoj9Xpqh8Akafty7FL/WK3
	 lFZmS6C5gLAHyasYGyhonx0Yf8bQODWmgYt4tOcR1oktAkRRO6AjZyH0BGGCWVHlvww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D2B3F1F0092B;
	Thu, 10 Dec 2026 18:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925841;
	bh=9IoghA6EgSXrzD0QzsyJm8Yf3RkIDb5fzBHHrOG5Hfk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=D0oan+F64NJ9rAqEyo15KDI5mNQ7jscfq1Yj9zE5+wrPa7eUSjGnxZL1ZFLF09ta5
	 DOEWsFyrgXTCqLaQKiIURVcjwAnUTidOqBSfwF+E1Ktgmxvf8kdzHzHdLLuTLePG1V
	 n15NWuM8UXvT/5doBy+K4nT4hrDy4KbbljT62TLSpPBX8eZgGJoaWlSVfnAJVh3FKj
	 zqhp+b+CTdl4FDftIES93VqP6d8vBEsFNTVMkZBInHrFNTgOmu0/lyiyFVdPC8oLYA
	 mAYzwNXIgNyFNVayk8xOCkBiw66wWy/Mngc1ZWu2l8FHBiAYyPvERsczzYj/xWnMKD
	 Zj+4mB1u3cqOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6207D52221;
	Thu, 10 Dec 2026 18:04:00 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 12:04:00 -0600
Subject: [PATCH RESEND] wifi: ath11k: serialize updates of the AHB CE
 interrupt enable registers
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-ath11k-ahb-ce-ie-lock-v1-1-d396306c4fdb@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Jeff Johnson <jeff.johnson@oss.qualcomm.com>, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796925840; l=5002;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=uKK6uMr30HMHTIJt7JZ0aSEzejquo/Vgy1KxPk7u9lQ=;
 b=yUH8tVsNyhVlE5eifYyFTFiDuY1xvQegQnMhlxmzAFUYSI+T61wR4WW9gKUSTdBY2DCVkvbD3
 ihqjwXEOuy/CrznCleonm6cY++naMyVRih2qsMz/p0YpDGkfA94jirP
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
Reply-To: christophergriffin05@gmail.com
Content-Transfer-Encoding: 7bit

From: Christopher Griffin <christophergriffin05@gmail.com>

ath11k_ahb_ce_irq_enable() and ath11k_ahb_ce_irq_disable() set or clear
a CE's bits in the CE interrupt enable registers with a read-modify-
write. All CEs share these registers, and the updates run without a
lock from each CE's interrupt handler (disable) and tasklet (enable).

While all CE interrupts are handled on one CPU, this does no harm: a
handler that runs in the middle of a tasklet's update only clears a
bit, and the tasklet's write can at worst enable that CE again early.
Once the CE interrupts are spread over CPUs, by irqbalance or by hand,
two CPUs can update a register at the same time and one CE's enable
bit is lost. That CE never interrupts again.

On an IPQ8074 AP, moving the CE1 interrupt to another CPU under load
made WMI commands time out 14 seconds later ("failed to request fw
stats: -110"). The firmware then asserted in hif_ce.c, and after each
recovery the same happened again; the third recovery ended in a kernel
oops.

Take a spinlock around the updates.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

The change, this message and the test were written with Claude, an AI
coding assistant.

Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
Found on an Arista C-360 (IPQ8074) while spreading interrupts over the
CPUs for a throughput test. With the change, the same CE1 interrupt
move ran under two-radio load for several minutes (78k CE1 interrupts
on CPU3) without a WMI timeout; without it the firmware asserted within
a minute. irqbalance would hit the same race.
---
 drivers/net/wireless/ath/ath11k/ahb.c | 9 +++++++++
 drivers/net/wireless/ath/ath11k/ahb.h | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c..6d600c787596a 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -271,15 +271,18 @@ static void ath11k_ahb_clearbit32(struct ath11k_base *ab, u8 bit, u32 offset)
 
 static void ath11k_ahb_ce_irq_enable(struct ath11k_base *ab, u16 ce_id)
 {
+	struct ath11k_ahb *ab_ahb = ath11k_ahb_priv(ab);
 	const struct ce_attr *ce_attr;
 	const struct ce_ie_addr *ce_ie_addr = ab->hw_params.ce_ie_addr;
 	u32 ie1_reg_addr, ie2_reg_addr, ie3_reg_addr;
+	unsigned long flags;
 
 	ie1_reg_addr = ce_ie_addr->ie1_reg_addr + ATH11K_CE_OFFSET(ab);
 	ie2_reg_addr = ce_ie_addr->ie2_reg_addr + ATH11K_CE_OFFSET(ab);
 	ie3_reg_addr = ce_ie_addr->ie3_reg_addr + ATH11K_CE_OFFSET(ab);
 
 	ce_attr = &ab->hw_params.host_ce_config[ce_id];
+	spin_lock_irqsave(&ab_ahb->ce_ie_lock, flags);
 	if (ce_attr->src_nentries)
 		ath11k_ahb_setbit32(ab, ce_id, ie1_reg_addr);
 
@@ -288,19 +291,23 @@ static void ath11k_ahb_ce_irq_enable(struct ath11k_base *ab, u16 ce_id)
 		ath11k_ahb_setbit32(ab, ce_id + CE_HOST_IE_3_SHIFT,
 				    ie3_reg_addr);
 	}
+	spin_unlock_irqrestore(&ab_ahb->ce_ie_lock, flags);
 }
 
 static void ath11k_ahb_ce_irq_disable(struct ath11k_base *ab, u16 ce_id)
 {
+	struct ath11k_ahb *ab_ahb = ath11k_ahb_priv(ab);
 	const struct ce_attr *ce_attr;
 	const struct ce_ie_addr *ce_ie_addr = ab->hw_params.ce_ie_addr;
 	u32 ie1_reg_addr, ie2_reg_addr, ie3_reg_addr;
+	unsigned long flags;
 
 	ie1_reg_addr = ce_ie_addr->ie1_reg_addr + ATH11K_CE_OFFSET(ab);
 	ie2_reg_addr = ce_ie_addr->ie2_reg_addr + ATH11K_CE_OFFSET(ab);
 	ie3_reg_addr = ce_ie_addr->ie3_reg_addr + ATH11K_CE_OFFSET(ab);
 
 	ce_attr = &ab->hw_params.host_ce_config[ce_id];
+	spin_lock_irqsave(&ab_ahb->ce_ie_lock, flags);
 	if (ce_attr->src_nentries)
 		ath11k_ahb_clearbit32(ab, ce_id, ie1_reg_addr);
 
@@ -309,6 +316,7 @@ static void ath11k_ahb_ce_irq_disable(struct ath11k_base *ab, u16 ce_id)
 		ath11k_ahb_clearbit32(ab, ce_id + CE_HOST_IE_3_SHIFT,
 				      ie3_reg_addr);
 	}
+	spin_unlock_irqrestore(&ab_ahb->ce_ie_lock, flags);
 }
 
 static void ath11k_ahb_sync_ce_irqs(struct ath11k_base *ab)
@@ -1183,6 +1191,7 @@ static int ath11k_ahb_probe(struct platform_device *pdev)
 	}
 
 	ab->hif.ops = hif_ops;
+	spin_lock_init(&ath11k_ahb_priv(ab)->ce_ie_lock);
 	ab->pdev = pdev;
 	ab->hw_rev = hw_rev;
 	ab->fw_mode = ATH11K_FIRMWARE_MODE_NORMAL;
diff --git a/drivers/net/wireless/ath/ath11k/ahb.h b/drivers/net/wireless/ath/ath11k/ahb.h
index 8c1eb1e8e6b13..91bd097ccb900 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.h
+++ b/drivers/net/wireless/ath/ath11k/ahb.h
@@ -23,6 +23,8 @@ struct ath11k_base;
 
 struct ath11k_ahb {
 	struct rproc *tgt_rproc;
+	/* protects the CE interrupt enable registers, shared by all CEs */
+	spinlock_t ce_ie_lock;
 	struct {
 		struct device *dev;
 		struct iommu_domain *iommu_domain;

---
base-commit: ad6bdd5f9030dbcf29a67f40ccdb3fa57afecff5
change-id: 20261107-ath11k-ahb-ce-ie-lock-a3fba6270a34

Best regards,
--
Christopher Griffin <christophergriffin05@gmail.com>
-- 
Christopher Griffin <christophergriffin05@gmail.com>


