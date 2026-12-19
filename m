Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797660004;
	b=u8JJNRdfC3XoZJ8wV59EAsnCwJyV4Ht4qJjJpgPkaRaJR6e4dRwIzg1UV0WJCU3IOUpE
	 fkmofzuXbhjgcZATpM0xDPTgTnRtE6kYU1DobFYXruxxYish9Le76bE8oY38UEY4zYoN/
	 5t8EA7THua3fPAgBRnqktXTd+VKbCkey53XPkJgdklXShzmLWbAwy3L323HoOKFidU5Zl
	 ToVq1loJOh8D2B3bg6aXKuiFIeBAJ6SR0ynsUFTPHDvu/VwUf/Pp6ZYhDbUg3oCZ566I3
	 cLKcxgNe4xvpFcvN8nRrMj4pQW0WTprFQy/+ZgOsgJeEAPsiUP4ONFpXAuvxk1bUYmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797660004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a3/9reCVCHl/puzbIdXraMQOC0RTlKS8GRAm9+NEi/s=;
	b=m8CsQNnQXBWDcfTpfgb7Zkd2SY10jynw3i6sh0ttMF6+RN5CBdn0Z8S2eOOguOA2FRNk
	 Z8PVto0Ljkz0eFAjQyGPwYbGJYIOC0W1ghyIrWh3JaiOVwC4qeZxY95I6/mmsFyNP8o0i
	 cXEendX8wooD+MlvTdMOrSr8hap401is10ZWqF8eKvcRWWoNxMTk/UvKh77BWeyG4e9+q
	 Q9y2bgoymY8KuOEqNjOxnmFhyJDQ/16hS3e8Op5wc4kV5eOtmsXOFJ1F6nnqeP1n1Ni/k
	 KuCMQqAsHdA0NnJNEQ44fTY0uHeWpapmzl9d3Dj4fC8PGTcQO4slmLaqMMfwFms0mRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="N/ovoqPi";
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F21D606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F21D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=N/ovoqPi
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55abbe80d3so429601566b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797660003; x=1798264803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a3/9reCVCHl/puzbIdXraMQOC0RTlKS8GRAm9+NEi/s=;
        b=N/ovoqPiwDqhJmcY5jqhqq/6xYnAg3SZyCRrXNRR65/EkOiQTyj7H/AbROhw4/3DXV
         BHuWu1Xuhfxe976j224vkmTABZz7adoayX8EnUtAga/104k4W1UgK6+yppESR7mgm3EP
         u6CusHXzK+AtVKApDci0v9qV73p982nalcnMixn64ccd3wzniDDTCQ/VYhlsV/w8y9mr
         Cb1SMxkFITW6hHVB/hrAsnVSxtff76lbJX/bcxeGU3tGsNWSlX0cY0wH0U0tu+0+Eo1G
         JUROf5vSqRWT09tJKKuZAhq7cl6r8D7CxSvJNI+uzHeoq0ZlQqoy82tObXddz0g8xqub
         jssg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797660003; x=1798264803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a3/9reCVCHl/puzbIdXraMQOC0RTlKS8GRAm9+NEi/s=;
        b=vaBPc46ChfqSDrB/Zdt2ORTU7fTB/bANfzisZn+YtuMBoj9GpRbtjgwaWZSAe1VbE6
         qqm4xucgTm7GIRo3GD8fYbfTmPOC1lkl9JRfD0ytXBt80W2rlETj+PZ8gMPnMS/Hr020
         7CGHxpEsg1eTXHu/YgMHHWBChyQjoZGdHVBebWEJZgJ8ryBE2NREBQVZLa2WU7WsmViL
         eHhhMfMWrRxUXAHqd+lK9Gn+FtjejijD+jb1BAgCoQLn1ReC0OyZZ18qpsTiFXSdmos+
         7vdUVWwq6RJoRKb5MVm/skEvtlxXufeHlYMUvyx+ckL5McdoPXiJtVV89KNditl6FeXw
         azYg==
X-Forwarded-Encrypted: i=1; AL+hErFH4dOZ2m9t2JL8+eg9V0xEMonkSE5Qd7QkR49+aWjxsVX9YImxsYWkgS3bI6vHUrYNg3d5Rtrc8fogtZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGoTmQh9DlJ9o/YdvoFiMdUTAVWQOlUOPoW40h9N57rLXd5NoX
	4Ae1idM+BhyM3kG4KTVHu/WlrcXmE7pKJezA2PrlIgGmDoexLaqChSo1v4cdKJFesA==
X-Gm-Gg: AZFdTZe4U4h32j6ypqERAgYDxUReYS+4KLyHOJfghZhU4PstmV3YQ8W9b0TBptBhKu6
	mpLIDorlind01PtC6umwOW/gbQZm4H4S4Y1tDfpOlhJ1s2iErBZ1g/4fyfv9EqkSr+ARD+X+vbo
	jbAgka2k3L0WqvvaVU4RPRCr+jDxxLhMwG4yItQUoOP/uRT6aEoQP2fjuwAyKy0jvR0ZDXdyVJ0
	/zmOuRfUfq5KXGKAtPj7sqyXrVPf77QcKZUXEEbfFyJORthjK7WVubhsZfrWxr8NWJSei0fo+kz
	hgMxrizfbhf60KrgEQ7fxju0Iwg8hGjCfB9mDSs4PjAs31pehVaNxA82NxNmgSFhQlUkopF1GVj
	TcDurxi0U3vs6o1+AMugY6XtZOWlaD4yVUZbBj8jJq4M+pWibjurBruLuUF6g6XOQd5Nu7aaQld
	3sfiSjpQbNfDElyphXjIvwITAZIHbB5nFTGrfgWjhM4X5C+uHcrL+ntY0rd6qFSfD6cJRzUAIrD
	KjZg+qKaIeJOaiRmjm0jzxGhrt10hTh1Gq7i01XV543aeR55zqnzcDvw+GiZiU6VXD6Gp63ZIJ3
	qfVsb5toS/m2YbecDszM3Gm3psKciVDQorZmEnRjSA0FZbAWpfDXL+QATiwcRB14fqHynYaPkUC
	cGjJjHw6b8dmwwZexCQHjaM0lRz4N/fG+huiSlkMey/XdntcxOUIDjeF727kreJNd0SQ4j+rFut
	mOvBtA8bHlEuhjBmMO1A0IHuKicvHisFvpGf7ZwkrAcg+AIJJrq8AfY9GF8QmWj9CC3yJp5junt
	vcVhA88haQBwpKRvZiz80V03fyGg+N1DtvfpZz1cWA8s8JFiBVM9NkynqhnE8U2HuYGGqWwG0ZW
	uxin+DQosxHrPwSFQGhdTnJiCOJHQSPmCQ==
X-Received: by 2002:a17:906:9fc8:b0:c55:45b4:e7b4 with SMTP id a640c23a62f3a-c599c739937mr32377466b.48.1797660002042;
        Fri, 18 Dec 2026 22:00:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f72dsm19033866b.6.2026.12.18.21.59.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:00:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	lkp@intel.com,
	Harshitha Prem <harshitha.prem@oss.qualcomm.com>,
	Harsh Kumar Bijlani <harsh.bijlani@oss.qualcomm.com>,
	Ripan Deuri <quic_rdeuri@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>
Subject: [PATCH ath-next v2 02/15] wifi: ath11k: disable the wake CE interrupt for a firmware recovery
Date: Sat, 19 Dec 2026 06:59:43 +0100
Message-ID: <20261219055956.3803827-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219055956.3803827-1-julius@bairaktaris.de>
References: <20261219055956.3803827-1-julius@bairaktaris.de>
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

ath11k_pci_disable_ce_irqs_except_wake_irq() leaves the interrupt of CE
ATH11K_PCI_CE_WAKE_IRQ enabled so that the firmware can wake a WoW
suspended host. WCN6750 uses it as its ce_irq_disable hif op, so
ath11k_core_reconfigure_on_crash() also leaves that interrupt enabled
when it tears down the CE pipes for a firmware recovery. The recovery
then starts the hif again, and ath11k_pcic_start() enables the interrupt
of every CE, which for the wake CE is an enable_irq() at depth 0:
"Unbalanced enable for IRQ" with a WARN on each recovery. Meanwhile the
wake CE interrupt stays enabled and its tasklet is not killed while
ath11k_ce_cleanup_pipes() and ath11k_hal_srng_clear() tear down the
rings its handler services.

Keeping the wake CE armed is what a WoW suspend needs, not what the
device needs on every CE disable. Give the WoW suspend and resume their
own hif ops, which fall back to ce_irq_enable/disable, and use the
except-wake functions only there for WCN6750. Its ce_irq_enable/disable
become ath11k_pcic_ce_irqs_enable() and
ath11k_pcic_ce_irq_disable_sync(), as for PCI devices, so the disable of
a recovery covers every CE and pairs with the enable in
ath11k_pcic_start().

Fixes: d455e805de70 ("wifi: ath11k: rearrange IRQ enable/disable in reset path")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: WoW suspend and resume use hif ops of their own instead of reading
    ATH11K_FLAG_CRASH_FLUSH, which is set asynchronously; Fixes now
    d455e805de70, which added the CE IRQ disable of a recovery (Sashiko).

 drivers/net/wireless/ath/ath11k/ahb.c |  6 ++++--
 drivers/net/wireless/ath/ath11k/hif.h | 19 +++++++++++++++++++
 drivers/net/wireless/ath/ath11k/wow.c |  4 ++--
 3 files changed, 25 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/ahb.c b/drivers/net/wireless/ath/ath11k/ahb.c
index 27d01411b6e9c..39505072072c4 100644
--- a/drivers/net/wireless/ath/ath11k/ahb.c
+++ b/drivers/net/wireless/ath/ath11k/ahb.c
@@ -828,8 +828,10 @@ static const struct ath11k_hif_ops ath11k_ahb_hif_ops_wcn6750 = {
 	.power_up = ath11k_ahb_power_up,
 	.suspend = ath11k_ahb_hif_suspend,
 	.resume = ath11k_ahb_hif_resume,
-	.ce_irq_enable = ath11k_pci_enable_ce_irqs_except_wake_irq,
-	.ce_irq_disable = ath11k_pci_disable_ce_irqs_except_wake_irq,
+	.ce_irq_enable = ath11k_pcic_ce_irqs_enable,
+	.ce_irq_disable = ath11k_pcic_ce_irq_disable_sync,
+	.wow_ce_irq_enable = ath11k_pci_enable_ce_irqs_except_wake_irq,
+	.wow_ce_irq_disable = ath11k_pci_disable_ce_irqs_except_wake_irq,
 };
 
 static int ath11k_core_get_rproc(struct ath11k_base *ab)
diff --git a/drivers/net/wireless/ath/ath11k/hif.h b/drivers/net/wireless/ath/ath11k/hif.h
index 017fed1b4bd15..77e6193bf1996 100644
--- a/drivers/net/wireless/ath/ath11k/hif.h
+++ b/drivers/net/wireless/ath/ath11k/hif.h
@@ -30,6 +30,8 @@ struct ath11k_hif_ops {
 				u32 *msi_addr_hi);
 	void (*ce_irq_enable)(struct ath11k_base *ab);
 	void (*ce_irq_disable)(struct ath11k_base *ab);
+	void (*wow_ce_irq_enable)(struct ath11k_base *ab);
+	void (*wow_ce_irq_disable)(struct ath11k_base *ab);
 	void (*get_ce_msi_idx)(struct ath11k_base *ab, u32 ce_id, u32 *msi_idx);
 	void (*coredump_download)(struct ath11k_base *ab);
 };
@@ -46,6 +48,23 @@ static inline void ath11k_hif_ce_irq_disable(struct ath11k_base *ab)
 		ab->hif.ops->ce_irq_disable(ab);
 }
 
+/* A WoW suspend keeps the CE that wakes the host armed on a bus that has one */
+static inline void ath11k_hif_wow_ce_irq_enable(struct ath11k_base *ab)
+{
+	if (ab->hif.ops->wow_ce_irq_enable)
+		ab->hif.ops->wow_ce_irq_enable(ab);
+	else
+		ath11k_hif_ce_irq_enable(ab);
+}
+
+static inline void ath11k_hif_wow_ce_irq_disable(struct ath11k_base *ab)
+{
+	if (ab->hif.ops->wow_ce_irq_disable)
+		ab->hif.ops->wow_ce_irq_disable(ab);
+	else
+		ath11k_hif_ce_irq_disable(ab);
+}
+
 static inline int ath11k_hif_start(struct ath11k_base *ab)
 {
 	return ab->hif.ops->start(ab);
diff --git a/drivers/net/wireless/ath/ath11k/wow.c b/drivers/net/wireless/ath/ath11k/wow.c
index d6c2725903cc3..04e7a1961fb8a 100644
--- a/drivers/net/wireless/ath/ath11k/wow.c
+++ b/drivers/net/wireless/ath/ath11k/wow.c
@@ -747,7 +747,7 @@ int ath11k_wow_op_suspend(struct ieee80211_hw *hw,
 	ath11k_dp_stop_shadow_timers(ar->ab);
 
 	ath11k_hif_irq_disable(ar->ab);
-	ath11k_hif_ce_irq_disable(ar->ab);
+	ath11k_hif_wow_ce_irq_disable(ar->ab);
 
 	ret = ath11k_hif_suspend(ar->ab);
 	if (ret) {
@@ -790,7 +790,7 @@ int ath11k_wow_op_resume(struct ieee80211_hw *hw)
 		goto exit;
 	}
 
-	ath11k_hif_ce_irq_enable(ar->ab);
+	ath11k_hif_wow_ce_irq_enable(ar->ab);
 	ath11k_hif_irq_enable(ar->ab);
 
 	ret = ath11k_dp_rx_pktlog_start(ar->ab);
-- 
2.53.0

