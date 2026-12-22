Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908023;
	b=o+6XOtOi1TSkF1SWbOedWRhtHxYO0s1IVM7Wx0vfy0CSUrwqCVDOv/uD2Bd8nIe2fDWK
	 c4uTxJqtbXQyibATyvXnsRUe1fi6zVecbvVdTMQODbIFvbdlyTYEJV+YzjNg6yQHgux8X
	 5ths7nVtldTZDMOuMnC5r1xzQIIgXxRMM5pHlbfvfAvKQn7vRJSi91O44HF2p8MrJa+PB
	 stSXDIsclFXr5ztjrlYR26wcJqsDmBDcwwyBi2ztGViiyIkE0CC7X4d7yqdaB82hsxVrv
	 fEBCDAWnxReRUA6504f834UGGSlUd/cUEfPJ/3pDzOW4WRW6D0br+FK4CWHJ4E7gyAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908023;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=tvQFKXOzbydT11vrkzW/2JrqyPrx7XM9RXvYg4Q/JwY=;
	b=CMyR//VxBvChc2571LR81vpe9M/AToNXwogmY3aOJYGI+smfmYzUHLx51m7EEsRShu9/
	 Oc8bkobZYY2FU+KKTeo9f2b1kZ1x4MU4jMTRYG7sCALE7Y00dYctaCxW2ZRhk72o768Gp
	 BhX1uEdgkYEykD9LmTdxRUW6Ke+liHQ3M2QGvzOihEjXeBUcLITZGiiaKnKDaGLGG22JZ
	 4uwfU6WorjyjwasJfpLhDdV8irU0ak7h1Tfc3C6Y9gAqWKawNW44+Gz0OP9yA61jbRLSq
	 PVyNw0fKgnLAr1Utru3kgzln+J1MlF2M6rFh2JS24SdK8uZQjTrDOD0Z9WJPyeQamtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b="eYJQJ/j7";
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E85E606A31A;
	Tue, 22 Dec 2026 02:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E85E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=eYJQJ/j7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=tvQFKXOzbydT11vrkzW/2JrqyPrx7XM9RXvYg4Q/JwY=;
	b=eYJQJ/j77rJemcFglNSBTGa/GfAaydG+gktAhBVA02hqmA3UCz/IiUtHCLorDH
	rfTYIQrWyXgaBMsuEtoomofcG1cabtQaXDZL/vMbBonKjP/pc8jKa4cAU9oEZJei
	+4/EcNCE4z3dRDgm6o14MnZflKJcQPXDNbM4Jr5D74FUQ=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgCXRBwu5ilrHcq_AA--.37854S2;
	Tue, 22 Dec 2026 10:53:34 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wDn7l4n5ilrnhMdAQ--.3340S2;
	Tue, 22 Dec 2026 10:53:29 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Richard Cochran <richardcochran@gmail.com>
Cc: MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH] net: ti: icss-iep: avoid deadlock when cancelling cap_cmp work
Date: Tue, 22 Dec 2026 10:53:28 +0800
Message-ID: <179790800856.243262.15888685908242976674@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgCXRBwu5ilrHcq_AA--.37854S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxCFW7Jw1UArykAFWUJw15CFg_yoW7Jr43pa
	y3Z345t3yxtrW0gwsxJa12vr15C3ykKa4UG3y8Gan5uw1avFyjqF40g3W5GF1j9rWDJr4a
	qw4q9ws8Jr1rZF7anT9S1TB71UUUUjJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBSb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUTfHjUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUJCGspRzUT0QAAs0

icss_iep_pps_enable(iep, 0) holds iep->ptp_clk_mutex while calling
cancel_work_sync(&iep->work). Meanwhile, icss_iep_cap_cmp_work()
acquires iep->ptp_clk_mutex, deadlocking when PPS is disabled while
the work item is pending or running.

Add iep->enable_lock (ordered before iep->ptp_clk_mutex) to serialize
icss_iep_pps_enable() and icss_iep_perout_enable(), drop
iep->ptp_clk_mutex before calling synchronize_irq(iep->cap_cmp_irq) and
cancel_work_sync(&iep->work) when disabling PPS or perout so in-flight
IRQs cannot re-arm the work item, and skip hardware/PTP updates in
icss_iep_cap_cmp_work() if neither PPS nor perout is enabled or
iep->ptp_clock is NULL.

Fixes: f18ad402cd8b ("net: ti: icss-iep: Enable compare events")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/net/ethernet/ti/icssg/icss_iep.c | 29 +++++++++++++++++++++---
 drivers/net/ethernet/ti/icssg/icss_iep.h |  1 +
 2 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/ti/icssg/icss_iep.c b/drivers/net/ethernet/ti/icssg/icss_iep.c
index 8b05db259933..dc799f6e58d9 100644
--- a/drivers/net/ethernet/ti/icssg/icss_iep.c
+++ b/drivers/net/ethernet/ti/icssg/icss_iep.c
@@ -488,6 +488,7 @@ static int icss_iep_perout_enable(struct icss_iep *iep,
 				  struct ptp_perout_request *req, int on)
 {
 	int ret = 0;
+	bool cancel = false;
 
 	if (!on)
 		goto disable;
@@ -504,6 +505,7 @@ static int icss_iep_perout_enable(struct icss_iep *iep,
 	}
 
 disable:
+	mutex_lock(&iep->enable_lock);
 	mutex_lock(&iep->ptp_clk_mutex);
 
 	if (iep->pps_enabled) {
@@ -515,11 +517,18 @@ static int icss_iep_perout_enable(struct icss_iep *iep,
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
+	mutex_unlock(&iep->enable_lock);
 
 	return ret;
 }
@@ -534,6 +543,9 @@ static void icss_iep_cap_cmp_work(struct work_struct *work)
 
 	mutex_lock(&iep->ptp_clk_mutex);
 
+	if ((!iep->pps_enabled && !iep->perout_enabled) || !iep->ptp_clock)
+		goto exit;
+
 	ns = readl(iep->base + reg_offs[ICSS_IEP_CMP1_REG0]);
 	if (iep->plat_data->flags & ICSS_IEP_64BIT_COUNTER_SUPPORT) {
 		val = readl(iep->base + reg_offs[ICSS_IEP_CMP1_REG1]);
@@ -553,6 +565,7 @@ static void icss_iep_cap_cmp_work(struct work_struct *work)
 	ptp_clock_event(iep->ptp_clock, &pevent);
 	dev_dbg(iep->dev, "IEP:pps ts: %llu next:%llu:\n", ns, ns_next);
 
+exit:
 	mutex_unlock(&iep->ptp_clk_mutex);
 }
 
@@ -579,9 +592,11 @@ static int icss_iep_pps_enable(struct icss_iep *iep, int on)
 {
 	struct ptp_clock_request rq;
 	struct timespec64 ts;
+	bool cancel = false;
 	int ret = 0;
 	u64 ns;
 
+	mutex_lock(&iep->enable_lock);
 	mutex_lock(&iep->ptp_clk_mutex);
 
 	if (iep->perout_enabled) {
@@ -606,15 +621,20 @@ static int icss_iep_pps_enable(struct icss_iep *iep, int on)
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
+	mutex_unlock(&iep->enable_lock);
 
 	return ret;
 }
@@ -895,6 +915,7 @@ static int icss_iep_probe(struct platform_device *pdev)
 
 	iep->ptp_info = icss_iep_ptp_info;
 	mutex_init(&iep->ptp_clk_mutex);
+	mutex_init(&iep->enable_lock);
 	dev_set_drvdata(dev, iep);
 	icss_iep_disable(iep);
 
diff --git a/drivers/net/ethernet/ti/icssg/icss_iep.h b/drivers/net/ethernet/ti/icssg/icss_iep.h
index 0bdca0155abd..a75cda85845d 100644
--- a/drivers/net/ethernet/ti/icssg/icss_iep.h
+++ b/drivers/net/ethernet/ti/icssg/icss_iep.h
@@ -70,6 +70,7 @@ struct icss_iep {
 	struct ptp_clock_info ptp_info;
 	struct ptp_clock *ptp_clock;
 	struct mutex ptp_clk_mutex;	/* PHC access serializer */
+	struct mutex enable_lock;	/* Serializes perout/pps enable and work sync */
 	u32 def_inc;
 	s16 slow_cmp_inc;
 	u32 slow_cmp_count;

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

