Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022846;
	b=xS1mjBemHsZFSIleeW7ve2O46YoPrViOFZbtxvDFNlqX/R7DnNsn22zropiKBkj1IKjC
	 yZ7lOACebdWQ4XDJtchWrDXDG2sTs2Zmell1IGHqcYzYWM0EJa6JsLiiiqZiK3aAEWq84
	 g1JTkXtBiiakjtSXXKFSPEiQ1EUDbhW4nFfOqPC9g2aEjrFbV042en9FFQhJcWNtTBDVN
	 aaRBxoNVG2XnloaNMQ6DxT1q4ZG9umDzqe2rABaydUnuFAzO75Oijcp64vZaF4TRQu9nN
	 sTzKIyPlSwsLfElo12qRRBOqzgjEa/lwV6OVrADGDWFpU8h39H0uMlfLV76jMJlJ2MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZUOnL/bVwFvD5uoxdAyOINCpn6NMtzj4PdyszKy2j6w=;
	b=XRzLoS+ZIlVTY2H0JyxPe2dhrhhJs05/81r6dsi5PMgwv3P+NvtzBkG5jI5+1KIsJY1M
	 qLO2/S7ylGenzpjS8tsa5ATecruahfpwxAvsm8jmdu03UyY4W1QQzSigXKc/LXOgctb+h
	 a9w/CFtXq9m5Hs4q0+5LcP5Ik6Fn3armUbbIw8Ydd7uyPwJP1agXK/djhsSQ1IrNaHbqZ
	 6ThLEFkXB1LYQ7W/AOO4sOPy+TIl/edT+0r4pVTMGJk87gNtGV+SERvg3vda/LrMZ3pAA
	 /gK1aauVGA0e0jsevVqUb1WmJb01XRcRDVFuuOLf9h5neP0XgXQhiJuoBtpOtRTKbwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJT8MvL+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LQarJHjm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27111606A333
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27111606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJT8MvL+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LQarJHjm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5HMbt3367656
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:14:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZUOnL/bVwFvD5uoxdAyOINCpn6NMtzj4PdyszKy2j6w=; b=jJT8MvL+hgupQ9Bt
	xhb9pOUbIUBAglVsoky54YuMHtsEyVSO58Cwi5ANUrqL5tN+EDa/rcJGRFRU+0Eo
	1B3YCBT9ygSNtvbKrAvL9hkjcUZD/TzzXRtH1Lkv2jkiKbcP3K8jCwYLaFRh2Qjp
	Su+EvFviHux4xHvBLtouLV8+3oWHs8ceHzg4HzUqPA3gqf4Oao9t28dMNBdivpW2
	nytTn/9M7oWWUx7DrtcGzTUk+DPdPeM7tTvex5bVTHsUWcuOQfFyeiF2Us4XYrY/
	+4z9ORI9X5kUvkIme4Kt0WTodqsbcvp7spUX11wxiUc6wC7XT0EQpnu65pzYWx2V
	RwfAxg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyhj3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:14:04 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b7614e9762so7203221b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796022844; x=1796627644; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZUOnL/bVwFvD5uoxdAyOINCpn6NMtzj4PdyszKy2j6w=;
        b=LQarJHjm7zKjU0Lyj9y10S/S3RLmgMeoaWzBgOtFmLWkc2h252iJhvOgpHq0Jf9H5v
         ljVO+HBqI/q1ZXx0B5qm+c/7F5+6l7dQFIonEbFBVhPR57qW6gWWhb/dblMnxU1PfShD
         TUPqD3LFBTCiFE4LpztLCj+92JKmZdDXzjPd5RrIvaCT97DqpuQ5/K6gTuDz4bLKpsFD
         Em0ToXUaghiQR2slXlKRgpSA64sFbHogAqOhPi0ZeHhrTWl+BWE7EKusXpzCBBCtrtFy
         y/6euqZYaV0OGETX9tTk7K5K5qJ3DuR6PjedaCiMsGrQbYDw2SN3swwgYW9DKZ7ao0yA
         qm5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796022844; x=1796627644;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZUOnL/bVwFvD5uoxdAyOINCpn6NMtzj4PdyszKy2j6w=;
        b=QZ6lDnlgmzf8pKj7w15wGNRcfHullBTMEhqqM1/g8bLLvuVR1DOJ34msFRyeCgR70Y
         3k4y/K/ApwZ4e67JeQJ80YCohylyoJXIkcXiRvXaTzKo69b3ep4TIsKM2XkB0cQa7VIu
         qo9/kpCuCfKiI2PgBW6bNVbfAz3kKP1YeM3zZxY9uErRYaRLUn7++NaxBt4fsNUZaPuQ
         jftfAMzXVj3K6qHbHDAzwe8PoETt3aiPeJob2W6BmUSybbF3SkCi0biNvuN8SzkdHL4+
         NkB3eEULegnnDXMQxsA1FT5D2iyDEBE3+lAXGvP39hLmehz+iw4FznwWmzAY6nCqau3s
         qr9w==
X-Forwarded-Encrypted: i=1; AL+hErGPsHUlF56a/hU/ocYYsKHilRPOUGm9p8tuulqio+Jby7m8R7OfkVb7Ql0Kf4OEIX8LHnDcObJEJpA3DE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9a6hz4NljN3AQYiUJkTvew8MTqGvKZ0hWuXrT/GE6Tw2wuNX1Q
	O8gHmEyAHPwBbVjm3LRkiy93QAOTjESR38MZwM7SnF+V2MJqXBvLqpbbaSqjltaVc9KjIhByq0n
	xJC7g7197D3J1mFFv0f4QH3TbFPnblZJn2/tZ/1pisXoja90+EvnSOQiVAB64ZVBzDnY=
X-Gm-Gg: AZFdTZc6+paIAiMa87m0DLiFcMqKk2zWvHebY/+6rVa5rJk9Zc8jEnlv1PWQB28GgYu
	dZ+13/lyhkurchqe4R2yqM6vF2Nx4aHErCnDkZ20omYGbgmLd/udSjz5o0NafPhpmGhBFg3A6SX
	dnrO319/znwIDDMCEth1bn82MgemXMnsJxskHtln9jHWAkag8cTUOl5zHNK5As2I7MAb53OUnis
	up5QcZ1HwWeCk2pHFug0/UvymHBsOvfr1INpnspQoMWzg15SaBwJfL4LSh+CKzV4pj7eMFM7Iuv
	Hpk+mmEPbTkC93tkNnglx6EAc9ZQF7ugjS0RDPgQxhnfekim8nTv2hSeVnXhQ2uEXQvhp/oVbke
	o4yrnJWyuPq/6FqCeuDfTWU+gjBP7VDTMBoLfo1YI0Et2WzRsIxsQex/w5eJh1BkgDd4sKV3Ik9
	KRVQ==
X-Received: by 2002:a05:6a00:218d:b0:89e:7bfa:f884 with SMTP id d2e1a72fcca58-8c87bac508cmr30370165b3a.18.1796022843799;
        Sun, 29 Nov 2026 23:14:03 -0800 (PST)
X-Received: by 2002:a05:6a00:218d:b0:89e:7bfa:f884 with SMTP id d2e1a72fcca58-8c87bac508cmr30370146b3a.18.1796022843333;
        Sun, 29 Nov 2026 23:14:03 -0800 (PST)
Received: from hyd-e160-a52-3.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17660310b3a.4.2026.11.29.23.14.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:14:03 -0800 (PST)
From: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:40:45 +0530
Subject: [PATCH v2 2/2] soundwire: qcom: force runtime suspend across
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
Message-Id: <20261130-qcom-swr-system-sleep-v2-2-4f65a868813d@oss.qualcomm.com>
References: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
In-Reply-To: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796022834; l=3298;
 i=gopi.kanala@oss.qualcomm.com; s=default; h=from:subject:message-id;
 bh=5ipUGDjj6VNPi4kai8JNLXVlNLlho2HbVK1dqWeQpo8=;
 b=MPakApUh+IGz17z0MeM2Bfou6mUShqp8l6JV7CKqGSPiGWDT46OtIE0W/ZBKjxWXyArqXyudL
 Krq2qFwT0R/BMkIymbcqmYMxVFYBu0WG5Fk/6Frk6770ZRb+8UoOl+R
X-Developer-Key: i=gopi.kanala@oss.qualcomm.com; a=ed25519;
 pk=4bCmbkbT6dfZt13k29qAL6yx8zUQ6p+yOdkRBH8lzXQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfXyYdxTgrp3nqv
 IAHwwc70GVfj/CdIHtqxhw7ihNJwVV58XrKPxsX4UezOWOLha7mlwfBuTjQkAkYwiQpd0+8QS5d
 9pp1LQeZNt1E17EXzDdo6AKmHbEfB9Mji9H8BQs4JlXfCXyBkVbDm2AmTwuK9LfQGnbbbhg79Iu
 AVoSTaGRllnTzt83WIE8ECU4O0o0S6qtA4BnGcZPyT3WaV3BuWiMManVqWo6cNLQHHQX7AobDnj
 WUcGLepLuki7rLljBYgmwuJtBttNOID2zK7GxxOr9oDD1+YbkVrcW3ASydFR9tWhXXrXMQMcpV5
 naW3zBK5VXNcKBW8xN7eaMdgJ2frUdvswG19cN6qW5nrU6Rp/EYQhNNWeK8AedxfNFN/BFXBpxQ
 qSIehTG007iEN+mwf0tsEzP3VHzyAKkuFY7oFUErpIsFcJ7OyuAxFWG4Ul4oTViHG5IW+FILdSk
 wVff+sjpgJIDSjEPJKA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyOCBTYWx0ZWRfX3KkPW5Uu72vl
 akTgKe7p9ytxI2ryaxuSfWsYYeQtG76RMbv1f5CBZWLGDHwouXORTv9MMRFmLw1In+lsDEnI9kv
 t1RXjsloAWXOU7mrh2gyvuO0WWMunds=
X-Proofpoint-ORIG-GUID: ba-Nr8_o3BeN9QpgOg8cg6hMwQCf5mik
X-Proofpoint-GUID: ba-Nr8_o3BeN9QpgOg8cg6hMwQCf5mik
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d223c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=ilT1X4kAlRgrX1zPB04A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300028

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

A controller that is already runtime suspended is left alone, so runtime
PM is not disabled for it any earlier than before.

Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
---
 drivers/soundwire/qcom.c | 38 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index 4cd9093c303d..954acb499328 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -225,6 +225,7 @@ struct qcom_swrm_ctrl {
 	u32 slave_status;
 	u32 wr_fifo_depth;
 	bool clock_stop_not_supported;
+	bool sleep_forced;
 	/* Per-Slave SCP_ADDRPAGE1/2 shadow; -1 = unknown. */
 	s16 page1_cache[SDW_MAX_DEVICES + 1];
 	s16 page2_cache[SDW_MAX_DEVICES + 1];
@@ -1901,7 +1902,44 @@ static int swrm_runtime_suspend(struct device *dev)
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
+	scoped_guard(mutex, &ctrl->bus.bus_lock)
+		stream_set_up = !list_empty(&ctrl->bus.m_rt_list);
+
+	if (ctrl->clock_stop_not_supported || stream_set_up)
+		return 0;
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
+static int swrm_resume(struct device *dev)
+{
+	struct qcom_swrm_ctrl *ctrl = dev_get_drvdata(dev);
+
+	if (!ctrl->sleep_forced)
+		return 0;
+
+	ctrl->sleep_forced = false;
+
+	return pm_runtime_force_resume(dev);
+}
+
 static const struct dev_pm_ops swrm_dev_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(swrm_suspend, swrm_resume)
 	RUNTIME_PM_OPS(swrm_runtime_suspend, swrm_runtime_resume, NULL)
 };
 

-- 
2.43.0

