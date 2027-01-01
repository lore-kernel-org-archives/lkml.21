Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794804;
	b=ixRes3wk5IqEFJeuMMcJ70k7/Ba8gRzo7OkfO79H/+kZI9aCAbK3H4zauguXVZUCyPS5
	 r3vOvPhMCBfehGvyRixIh7EHrjPaw0Rn8ROEWrklUS97/PQ91ytaj5s21EMv7tD8hHSDf
	 jYGEdewH2+MJeMZYGPVUCaKD1EGDTA/wg5+c41uh8/NHHRf5lEilqFLtGMU6EG/wpWoN+
	 AmITiVcAaOjdfsI5NaBSuh27JDUQ+FTlmYXQQgGsB6hbDVqRb2JC10ui5NyyOCgxFerpL
	 GkISGvY5cya/vs4AcUaVY3I/B8/z5g2RpWIbveP+0tyiUCYKeow8azPyPmflee6ieZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794804;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6fKqAOnnOrmTIPZLVfyUtHpyHwUbiPZytxEtC8t43r8=;
	b=mV9JHwGjNlqwCuRIxszYd0PM/NglE61ohhu1VDy5ihGh1hrbYlPaF/n2ad2G1DRqbLW4
	 lnB4KQQKa/3j21bFMxD8bnIxK5iDkEvDzRpEHMgNAouyPo0FBX4baNDAWyXjJi/O7IaHd
	 eZKnejzfVDArzSv6Gf++Z/MJk0PgS0TeB0EoTvBecVtknIROdpW0WQgDjvFCjc/JogPYt
	 ISMsNAgvKlUaozxhzvSOXOhSWBtyfqw1x1ynpOv7V5bp049em/ty0tQ67s+VCkfeEfSV8
	 PPtmBnCUP4LWx6byghdZe1tYXO/tMjzdWsoQKPqZOoFQiX/hV4PJAFGzxpfxRmLyPJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=H8Mee9Pt;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C72A3606A31F;
	Fri,  1 Jan 2027 09:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C72A3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=H8Mee9Pt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=6fKqAOnnOrmTIPZLVfyUtHpyHwUbiPZytxEtC8t43r8=;
	b=H8Mee9PtNxEX1fkEhAUqw2473NaboGNgKAfRmpcQrVlIvvPpq74xk72qD0d2Xo
	f5ie3QaakMM8BTVeUXrHC5FMqG+2QXnxkB945AdDS8Bmf7rwUxbSmPrGftP85qEY
	VyR0mHI42dBtjVvNkLRktew2rlZUFeIdGVpJF+QsUrYC4=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgDnlh4objdrOorLAA--.5102S2;
	Fri, 01 Jan 2027 17:13:12 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.199])
	by mtasvr (Coremail) with SMTP id _____wCXn18lbjdrkH8uAQ--.9702S2;
	Fri, 01 Jan 2027 17:13:10 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH net v2] net: ti: icss-iep: avoid deadlock when cancelling cap_cmp work
Date: Fri, 01 Jan 2027 17:13:04 +0800
Message-ID: <179879478467.8468.10726831305038035773@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bg4BCgDnlh4objdrOorLAA--.5102S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxCFWrZr18Cr1fWw4fuF1kuFg_yoWrGw48pa
	yfZr98X3yxtFWkKwsxJa1jvF15CrWkta4UG3y8Kw4ruw1avFyjqF40g3W5KF1j9r4DWF4a
	vw4qvw4UCr15ZF7anT9S1TB71UUUUbUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUB0b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv6xkF7I0E14v26rxl6s0DM2kKe7AKxVWUAV
	WUtwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AI
	YIkI8VC2zVCFFI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r1q6r43MxkIecxE
	wVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4xMxC20s026xCaFVCjc4
	AY6r1j6r4UMxCIbckI1I0E14v26r126r1DMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCj
	r7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6x
	IIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8JwCI42IY6xAI
	w20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z280aVCY1x
	0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUTfHjUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcTCGs2djYSvAAAst

icss_iep_pps_enable(iep, 0) holds iep->ptp_clk_mutex while calling
cancel_work_sync(&iep->work).  Meanwhile, icss_iep_cap_cmp_work()
acquires iep->ptp_clk_mutex, deadlocking when PPS is disabled while the
work item is pending or running.

Release iep->ptp_clk_mutex before calling
synchronize_irq(iep->cap_cmp_irq) and cancel_work_sync(&iep->work) when
disabling PPS or perout so in-flight IRQs cannot re-arm the work item,
and skip hardware/PTP updates in icss_iep_cap_cmp_work() if neither PPS
nor perout is enabled or iep->ptp_clock is NULL.

Outer serialization across icss_iep_pps_enable() and
icss_iep_perout_enable() is already provided by the PTP core via
ptp->pincfg_mux, and the only other caller, icss_iep_exit(), invokes
them after ptp_clock_unregister().

Found by code inspection and compile-tested only (no TI ICSSG hardware
available).

Fixes: f18ad402cd8b ("net: ti: icss-iep: Enable compare events")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Changes in v2:
- Drop the unnecessary iep->enable_lock mutex and document the PTP core
  ptp->pincfg_mux serialization contract in the commit message (per
  Willem de Bruijn).
- Add the 'net' target tree prefix and compile-testing note.
- Link to v1: https://lore.kernel.org/r/179790800856.243262.15888685908242976674@whu.edu.cn

 drivers/net/ethernet/ti/icssg/icss_iep.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icss_iep.c b/drivers/net/ethernet/ti/icssg/icss_iep.c
index 8b05db259..65024afdc 100644
--- a/drivers/net/ethernet/ti/icssg/icss_iep.c
+++ b/drivers/net/ethernet/ti/icssg/icss_iep.c
@@ -487,6 +487,7 @@ static int icss_iep_perout_enable_hw(struct icss_iep *iep,
 static int icss_iep_perout_enable(struct icss_iep *iep,
 				  struct ptp_perout_request *req, int on)
 {
+	bool cancel = false;
 	int ret = 0;
 
 	if (!on)
@@ -515,11 +516,17 @@ static int icss_iep_perout_enable(struct icss_iep *iep,
 		goto exit;
 
 	ret = icss_iep_perout_enable_hw(iep, req, on);
-	if (!ret)
+	if (!ret) {
 		iep->perout_enabled = !!on;
+		cancel = !on && iep->cap_cmp_irq;
+	}
 
 exit:
 	mutex_unlock(&iep->ptp_clk_mutex);
+	if (cancel) {
+		synchronize_irq(iep->cap_cmp_irq);
+		cancel_work_sync(&iep->work);
+	}
 
 	return ret;
 }
@@ -534,6 +541,9 @@ static void icss_iep_cap_cmp_work(struct work_struct *work)
 
 	mutex_lock(&iep->ptp_clk_mutex);
 
+	if ((!iep->pps_enabled && !iep->perout_enabled) || !iep->ptp_clock)
+		goto exit;
+
 	ns = readl(iep->base + reg_offs[ICSS_IEP_CMP1_REG0]);
 	if (iep->plat_data->flags & ICSS_IEP_64BIT_COUNTER_SUPPORT) {
 		val = readl(iep->base + reg_offs[ICSS_IEP_CMP1_REG1]);
@@ -553,6 +563,7 @@ static void icss_iep_cap_cmp_work(struct work_struct *work)
 	ptp_clock_event(iep->ptp_clock, &pevent);
 	dev_dbg(iep->dev, "IEP:pps ts: %llu next:%llu:\n", ns, ns_next);
 
+exit:
 	mutex_unlock(&iep->ptp_clk_mutex);
 }
 
@@ -579,6 +590,7 @@ static int icss_iep_pps_enable(struct icss_iep *iep, int on)
 {
 	struct ptp_clock_request rq;
 	struct timespec64 ts;
+	bool cancel = false;
 	int ret = 0;
 	u64 ns;
 
@@ -606,15 +618,19 @@ static int icss_iep_pps_enable(struct icss_iep *iep, int on)
 		ret = icss_iep_perout_enable_hw(iep, &rq.perout, on);
 	} else {
 		ret = icss_iep_perout_enable_hw(iep, &rq.perout, on);
-		if (iep->cap_cmp_irq)
-			cancel_work_sync(&iep->work);
 	}
 
-	if (!ret)
+	if (!ret) {
 		iep->pps_enabled = !!on;
+		cancel = !on && iep->cap_cmp_irq;
+	}
 
 exit:
 	mutex_unlock(&iep->ptp_clk_mutex);
+	if (cancel) {
+		synchronize_irq(iep->cap_cmp_irq);
+		cancel_work_sync(&iep->work);
+	}
 
 	return ret;
 }

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

