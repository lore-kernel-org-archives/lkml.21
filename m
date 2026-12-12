Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087328;
	b=IYPBZDOcRLVJ488hulEmjKlb9Jh1xUpgLpmxqxNop9+HipcsrpDw8RzzpaACWXKOBFYl
	 0XCcJfTFsGUVuPC5A/MItvmQTh05TlB6JvBHb+bt8f/eVZnuq7rKKRM4VtfyQ8KIb4gX5
	 bS2qNW4wk7na8+N6zPG1MKIO83FNySnIgCX+epQ3bKctoVK01yvI7iBsDVfc/tuFpZVj5
	 PQ/Xtivmk5G47X/+pjrqCK5uk7pNO3pQukaEBW/N/YQn52lMDNpV4w7Us9ZkZgj2D0r/i
	 2qTuCC52kl68eIhXOfc7a+lJC8DqqpDJeQRzaHgF55zbKwF94RGu5qMDvOVAqZUilpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087328;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZGq4uVI/dC6YO6BVF4P1Df+6hRh47cYgs9MB8BZQjRo=;
	b=V/BCnbMpps5o1BFGE5nhXYzlmzQa41skz9AP2GBarX6KYtKZ5h1nMpf5Ec1O4jYMsWut
	 Fj3+XdHebBHq6KVt9tfmnAKUgMZifLanh/B4kx8on2DcXTCyOYxh0zNqyWpKGeiMNoWTV
	 DHVDgpL7nZupW9kGk2ga6LX9pLE15Pi6vKskZZUW0g8Kq7d72L7VCJhE5UDNit96tDQVZ
	 PoGhtcsic1dRBYEpR+zZ5a8VIWinXsGE80CjDaMfjfeo5K2z0CwdiN1c+ivB43uQjWHvZ
	 QXzIE597WNZcArPTOEduJ8e0LP6FtPmtdJmAwn3tkSr37cfj/UPoL1wmJKSF78NWBKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDX6U1Fq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Czv2sOyj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11AF606A335
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A11AF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KDX6U1Fq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Czv2sOyj
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58XH51661815
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:55:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZGq4uVI/dC6YO6BVF4P1Df+6hRh47cYgs9MB8BZQjRo=; b=KDX6U1FqapcmjJm9
	8QQgMusDP4i5OnTX30+qXoSxyygekdmwQxmo7LEERwQQKssyatcxLWa7ZzafL2F9
	oyhISYZPaGSRvzvtBsjohj6QOxBmT9qM68OMmnUVaL5s/+Ynxny8JwdiOFS5lH/p
	4CKSQ3hUFqQ8Kb6gO9MKITezP/SSF2lwQPLXtlqaaz07fxJngVzZ29qHs/KzPvU+
	jSJWWUnLu0AAZWB7J6MS+ZniG1GjZul0lJbR09j15r8HWTnPE2v8EttU88T0cExU
	A/qxdWUoYGtr1YKfxD0omSI0+8Kq6ys11yQDYhG9Y52xSNot5o0K9GiTCCCtCdKv
	bww58w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt8ww2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:55:26 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so2547298a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:55:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797087325; x=1797692125; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZGq4uVI/dC6YO6BVF4P1Df+6hRh47cYgs9MB8BZQjRo=;
        b=Czv2sOyj/ofJ8aYdFBtKMrCwIvQEEyDyCfffuRkBDn9fK39q+3pGy9yopq84ecQIAc
         OVzzsOGED7X4NsatHzdq6aY8JfHIWmroM09TLZ41edVeER515ZeJymRCkTpw2ZrT0PdA
         bYJaoCw6wsV6exBiEtC956i/Wgs8JDtQJl+6wv0HfTv8wAUWahQiT9GVM3aGX8e3oSdG
         +4vzjyTqlAr3OzXXMp5w7eiqfOLi0XpHi6SlWLS5oMWuc9VCDfKYKB/FNGz2r5Aqqjsn
         H+nHi5Dry+WOszcuy1PyO2KY9x/INVH7HBNpss783sfR0MZH/bXlQzSp90CQ6EELSYqA
         nhsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087325; x=1797692125;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGq4uVI/dC6YO6BVF4P1Df+6hRh47cYgs9MB8BZQjRo=;
        b=QelM+3INLawOXoPEmQ8vhRtxBHRXD2L26sdf7aerw9S487K9SwQ+V2ns6QRqBxHlZh
         CvURTcLzG7UvvEqHZB+cJvi/W9xVRULkQwnx7JQUzrJB3k0l8SXFIAS7h5i/1csed0EU
         CSOl4610enAWspuJj6AJlIKQkvFHbl9k66/JYAotjaxwCssMXNH2czuumHivK5IiHygT
         vSKbAhB5wYQJBa+yZB/pKG/EsiIkE66d7SPrqLhFZ7W9xO1V/VKL/SYNiJ9QPfoavMOv
         48uNWPfPAmqRl9lbeTeXO/OQFSKHaf84qIw7fXPNx4Dx8b0ZXCHmgvK3Tl1CnIxbKO/P
         qDVg==
X-Forwarded-Encrypted: i=1; AL+hErEWPtdce4vh0GkhapYeVd9tr7QrtL59Dwus7GQKjPu189ctlyZ1lSVr1nYBvkWCKqSUS2Y7UWl3dete8GA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEG+V2QBUq3BRr863N8vw0fJgQKxc1Z7Vca+F8hPZzC5OXACi2L
	Zwpj/IhnYlTv6o0DjsijC1b562V+Q31nUkio89byaWrtdwIwVWqmEzVoRSF9VD/26tVecTKLdF2
	Qz91tqDJdtKXlWEGdAmv/A8wPdcnB8JB5EPTIHVOzKka5nAq6+nLSiUn2S8O1OX7trhU=
X-Gm-Gg: AZFdTZcXOZ91jtj0VYbaVVFX31qA9ZZqqyZnGLNOQVN0KtME97UVTmJ3fDoptmwyXmz
	Eiugo9X016p70GA2ND3gXiuDAISrwT3wRpdCeXK9kKVDPg6NJaLaT/D0LLvHcRcviPEmH9jgwF7
	uoqYIiGKxXQZS2wNVwGE03Hx5y8z7cvFaEX+vwyGGM0CE10HPljA75rbPR+yYSp591ey5yfxiC5
	q0HPujISBy38ojC2LRs5tbxtHWdFa+GbWDa/zf/YUvq8Av/ekR4dmmLR2VBWTbC4HIdglBs4XTm
	plgmk7A2rxC+BUuO5NVCsyb8XWOXFmekjBJeqEvfmL2ohc9NKh59oc44qpRDP9hmKMjtRNhwNHi
	AB3tOBWPO1qK6BHwS+cbcIxkAO4I5YRqwxqJ++n+CS19EL8JH5hmJpLmc6g9zXeB21rb2OJpZFj
	K3Ng==
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ea0305e5mr665291a91.64.1797087325325;
        Sat, 12 Dec 2026 06:55:25 -0800 (PST)
X-Received: by 2002:a17:90b:3b4b:b0:3b5:cf2c:be6 with SMTP id 98e67ed59e1d1-3b8ea0305e5mr665279a91.64.1797087324782;
        Sat, 12 Dec 2026 06:55:24 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm5167941a91.11.2026.12.12.06.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:55:24 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 20:25:06 +0530
Subject: [PATCH v3 3/3] soundwire: qcom: force runtime suspend across
 system sleep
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-qcom-swr-system-sleep-v3-3-b4d5d0237c39@oss.qualcomm.com>
References: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
In-Reply-To: <20261212-qcom-swr-system-sleep-v3-0-b4d5d0237c39@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797087311; l=4351;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=9S6WeKV3m/pBqpoBXzr+1cPpa5szR9LVXpsjbaD8qiY=;
 b=txRUZPDVQNlePZIJvQ8JTRJmtLL2xjcPVTE1b1DOdreBGUQqZ32y6F2AVNYMRzZFYLBD4NEZD
 NFbuJOLcBaqAVg0URRYMW0S6EZmXbpxfIpyl9qzasXFcc6ioJzNBGu/
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1d605e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=qZ3Yeo_zmW5oFMaGhMQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX8r/u2xR7T5xk
 ZHVIqGd1e51apkMy4PxYmYgOgg4CPrIqkY/lXQOj2RnU6Sb11MrSvW9kQxD2D77VpD6uGzMPVFs
 zyoY8eQsAE1uhRSPGn2VoQRkPv/1Wh/keBE7FAIAd21yrARValSy3+1gNYoUtSZufQvV/tCmOP9
 lJdaIFXxIbGn+Rm9iLE/4augR8ydJxxyVElHT0Pz1yAyGaADmdZDsk6eIwgkFu5MeOeCf6GyYXB
 NT9VA3+izE1FcTJ/pGrTQASZq8hxkpU5QQ2BE8gh/5sfl3mPIp9vptLZ1HOKhJY6ysdwmkl5rC6
 iX56zgUw6RY0kB/vDcxChqwadbIKP0s5Lmylaw1mwKkKaBo71CEFaGiOMSKbIYqmzBsITOpTrvI
 4FJumxp8fduE2A215iiKBTCNvy6YHsR9aHjMQrhkdknGfawQ/thr/OjGb+bW5Nei3uBYN6BlQ0/
 tdngwx3Gz8tAdWGz+Pw==
X-Proofpoint-ORIG-GUID: ztOfgR4qQjYOOd7r9GcwtICoVnIdBsdC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA1OSBTYWx0ZWRfX06kS/pnndWeJ
 3C+w4A8ccM+OulzDTDrtSn/AtMJQLiezsuPjGHccLlM8n3G9qg27rTvyJcJDerN/TYk/NpG8+8b
 DB0P+WzlALtCKsmaAbhwGVK5VFKD9QE=
X-Proofpoint-GUID: ztOfgR4qQjYOOd7r9GcwtICoVnIdBsdC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120059

The controller only implements runtime PM callbacks and relies on
runtime suspend to stop the bus clock, gate hclk and arm the wake IRQ.
That is not enough across system suspend: from the prepare phase until
the complete phase the PM core holds a runtime PM usage count on every
device, so a controller that is runtime active at that point stays
active until the system resumes. This happens when suspend is entered
within the 3 second autosuspend delay after bus activity, or when a
peripheral driver resumes its device from its own system suspend
callback, as the SDCA class function driver does to quiesce its
interrupts.

The bus clock then keeps running and hclk stays enabled for the whole
suspend. On Qualcomm platforms the LPASS clock votes behind it are held
as well, which keeps CX and DDR from collapsing in s2idle.

Add system sleep callbacks that force the controller into runtime
suspend and undo it on resume. Only do this when it is safe to run the
runtime suspend path with the peripherals still attached:

 - The bus supports clock stop. Without it, runtime resume resets the
   bus and only re-initializes the peripherals it saw detach, which
   peripherals that were never runtime suspended have not done.

 - No stream is set up on the bus. A set up stream stays prepared and
   enabled across system sleep, and nothing programs its ports again
   on resume. Forcing the suspend during playback left the speakers
   silent after resume on Glymur CRD.

A multi-master dependent has no bus of its own, as probe returns before
sdw_bus_master_add(), so these checks cannot be made for it. Its primary
keeps it runtime active through a device link and is suspended before
it, so only force the dependent into runtime suspend if its primary was
forced. System resume handles the dependent before its primary as well.

A controller that is already runtime suspended is left alone, so runtime
PM is not disabled for it any earlier than before.

If nothing on the bus was active when system suspend started,
pm_runtime_force_resume() leaves the controller runtime suspended, the
same as a controller that was runtime suspended before sleep, and
swrm_resume() unmasks its wake IRQ in the same way.

Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 41 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index fdea800f3a4e..7935d16b59d6 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -251,6 +251,7 @@ struct qcom_swrm_ctrl {
 	u32 slave_status;
 	u32 wr_fifo_depth;
 	bool clock_stop_not_supported;
+	bool sleep_forced;
 	/* Per-Slave SCP_ADDRPAGE1/2 shadow; -1 = unknown. */
 	s16 page1_cache[SDW_MAX_DEVICES + 1];
 	s16 page2_cache[SDW_MAX_DEVICES + 1];
@@ -2202,9 +2203,47 @@ static int swrm_runtime_suspend(struct device *dev)
 	return 0;
 }
 
+static int swrm_suspend(struct device *dev)
+{
+	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	bool stream_set_up;
+	int ret;
+
+	if (pm_runtime_status_suspended(dev))
+		return 0;
+
+	if (ctrl->mm_role == QCOM_SWRM_MM_DEPENDENT) {
+		/* no bus of its own; the primary is suspended first */
+		if (!ctrl->peer_ctrl || !ctrl->peer_ctrl->sleep_forced)
+			return 0;
+	} else {
+		scoped_guard(mutex, &ctrl->bus.bus_lock)
+			stream_set_up = !list_empty(&ctrl->bus.m_rt_list);
+
+		if (ctrl->clock_stop_not_supported || stream_set_up)
+			return 0;
+	}
+
+	ret = pm_runtime_force_suspend(dev);
+	if (ret)
+		return ret;
+
+	ctrl->sleep_forced = true;
+
+	return 0;
+}
+
 static int swrm_resume(struct device *dev)
 {
 	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+	int ret;
+
+	if (ctrl->sleep_forced) {
+		ctrl->sleep_forced = false;
+		ret = pm_runtime_force_resume(dev);
+		if (ret)
+			return ret;
+	}
 
 	if (ctrl->wake_irq > 0) {
 		synchronize_irq(ctrl->wake_irq);
@@ -2217,7 +2256,7 @@ static int swrm_resume(struct device *dev)
 }
 
 static const struct dev_pm_ops swrm_dev_pm_ops = {
-	SYSTEM_SLEEP_PM_OPS(NULL, swrm_resume)
+	SYSTEM_SLEEP_PM_OPS(swrm_suspend, swrm_resume)
 	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 

-- 
2.43.0

