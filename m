Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565711;
	b=X9X6Mq+PnXWvt4w1aVSDpDWcjNhYUZqpMdAOYRzohzWaUE8JBCCJ3EzgkoipgR7jb02L
	 lLpJOm25fW+oEGwZpFnyqRF+iQQkeAnL7uNbVDi9Ybgf+KkEqMNaVssjGMulQmlfXJxa8
	 u/6U0BnTr+HQYEPefd0Qr5ZD5TsVwAphozYsE9AzTeuCkwhFBSMg0u/VQrig+aXZYEvWQ
	 SPNqk8EUm/lDwka5ou1cRTmxf2ndBqoN9c7Ou+BlRzXMMUErtwPMelw787L1ZXPxWesqe
	 hHQehGD3y1sZbtHS/r8hAj7/dj1Dm6EB6PxMMug3Wb5tCHoHkyi1Zv4XotEb9OTFM3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565711;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BNAR52hsV9lYYaUQPnCBOOGpZWYQU6+HCMGW4sztsFc=;
	b=ejsgdBCSwKo57iZzIkskzmVB30IHLPpPULJDH6/GwUK8gFMoPKK7mHyg+8ITuh5oCa7p
	 KtFom2FletEJ+0gUPZFNfCr/II7F3P4X/vTcJmp/KFKrmyB07a1IEhF//Q5upCy+mJ84I
	 bUCjgZ8eFBAvsSBW1Mm/eC/4QaYlG4MQ53jCuQMT4QvxkkNg95bHoVaWOqiNRh1u06tDP
	 cgC/43wKDozpzvXSeVxYlJX4bP0nqd4TOULV+pJn9aY1bm/8+WRH7u+H+XRPBCCrv2yN0
	 ADxgQPiz0JgoFJmNmHn6BZ/eRvI/AXZ9Rp7JpgBWwdG9YicVJhpvVPNk1kpHTWXEsGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VUUONuXs;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C66606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01C66606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VUUONuXs
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797565707; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=BNAR52hsV9lYYaUQPnCBOOGpZWYQU6+HCMGW4sztsFc=;
	b=VUUONuXs3L2kBnpgb29zqIH/N6KPVF0PgKDUatGwbkYf+AuCmXaLBfjQeVtHDEzlrG7+vMZDPSpkdwDtOs87wigz6bgVQAuyX1NpUvFbkPvAug2lMKZKJ1b4fu5u0MjQkFERHGRNsnodhKrG+dUqB7e6ONXRKEnZx4o7gHeQXDw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033045144198;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHdCWbw_1797565696;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHdCWbw_1797565696 cluster:ay36)
          by smtp.aliyun-inc.com;
          Fri, 18 Dec 2026 11:48:26 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>
Cc: Reinette Chatre <reinette.chatre@intel.com>,
	Fenghua Yu <fenghuay@nvidia.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] arm_mpam: Clean up monitor after CSU NRDY probe
Date: Fri, 18 Dec 2026 11:48:14 +0800
Message-ID: <20261218034814.71152-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

mpam_ris_hw_probe_csu_nrdy() selects monitor 0, changes its filter and
enables it to test whether NRDY is hardware managed.  The monitor is left
enabled with the probe filter after a successful probe, and MMIO errors
after the enable write can also return without cleanup.

A later real read can otherwise encounter the leftover configuration and
NRDY state instead of starting from a clean monitor configuration.

Clear the filter and disable the monitor on every exit after the enable
write.  Preserve the original MMIO error or the hardware-managed result.
Also clarify that only hardware-managed NRDY requires the firmware timeout.

Qoder, an AI coding assistant, helped identify and validate the probe
cleanup.  The source-derived checks are not runtime or hardware validation.
Cleanup is best-effort and preserves any original MMIO error.

Fixes: ccad6001be5c38426ccf45790c411467ad3c03c6 ("arm_mpam: Improve check for whether or not NRDY is hardware managed")
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/resctrl/mpam_devices.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index 27abf60f4d67..61f2e853c55e 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -928,29 +928,35 @@ static int mpam_ris_hw_probe_csu_nrdy(struct mpam_msc_ris *ris)
 		return ret;
 	ret = mpam_write_monsel_reg(msc, CFG_CSU_CTL, ctl_val);
 	if (ret)
-		return ret;
+		goto out_cleanup;
 
 	ret = _mpam_write_monsel_reg(msc, MSMON_CSU, MSMON___NRDY);
 	if (ret)
-		return ret;
+		goto out_cleanup;
 	ret = _mpam_read_monsel_reg(msc, MSMON_CSU, &now);
 	if (ret)
-		return ret;
+		goto out_cleanup;
 	can_set = now & MSMON___NRDY;
 
 	ret = _mpam_write_monsel_reg(msc, MSMON_CSU, 0);
 	if (ret)
-		return ret;
+		goto out_cleanup;
 	/* Configuration change to try and coax hardware into setting nrdy */
 	ret = mpam_write_monsel_reg(msc, CFG_CSU_FLT, 0x1);
 	if (ret)
-		return ret;
+		goto out_cleanup;
 	ret = _mpam_read_monsel_reg(msc, MSMON_CSU, &now);
 	if (ret)
-		return ret;
+		goto out_cleanup;
 	can_clear = !(now & MSMON___NRDY);
+	ret = (!can_set || !can_clear);
+
+out_cleanup:
+	/* Do not leave the probe monitor enabled with a stale filter. */
+	mpam_write_monsel_reg(msc, CFG_CSU_FLT, 0);
+	mpam_write_monsel_reg(msc, CFG_CSU_CTL, 0);
 
-	return (!can_set || !can_clear);
+	return ret;
 }
 
 static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
@@ -1096,8 +1102,8 @@ static int mpam_ris_hw_probe(struct mpam_msc_ris *ris)
 				hw_managed = err;
 
 				/*
-				 * Accept the missing firmware property if NRDY appears
-				 * un-implemented.
+				 * A missing NRDY timeout is an error only when
+				 * NRDY is hardware managed.
 				 */
 				if (fw_has_nrdy_err && hw_managed)
 					dev_err_once(dev, "Counters are not usable because not-ready timeout was not provided by firmware.");
-- 
2.47.3

