Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191767;
	b=xFgNLn8GWtXxHpMeYIZlyy1RwxCE3brOL2jDNOEDXx+U9bKmE7rjbOdwoMYBlD/6n0Xl
	 C46qVNt/KdxTPHPt5MC/QPbQq6cFlxTUDWRCtxPk961T1simyniJ57MM26efC5PFhjmNN
	 exKpELoGTfIwAsQUGlmawYiFfqONLNW3qFQnIZMSiAj+AJtvW4g5+Hhan/aI25iFFQvf4
	 zK2yLyGBySKRLC0jULM1o8pQyonKcIzCAa8XVF01NROS8X7PDllqxcvCNBA1+nhmhz6LL
	 +yF7fmT9dZ4nDbNUZIvHxxr56h2b/O3F0gB5znMcqlq4WK23cq2qHfvuAgBDPCLknpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191767;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jgElazGdonkyNXYhBd02LaNAsoICmC7WqPnARIz4dOM=;
	b=zM/2yiO1QOClaXoIHggjCBEytBxioEIozJtA9sSN+NuiqJe6110JiKXVIWc3Q2+iT3om
	 hE2KpSCcE8eVDhaLhIxyXzE5TA/Kh1PJi03yMLpwZxj4oUvud9oDeUKn2fm5yqB7Vo7dV
	 UGQJKS+jjGKnKEGi7hAs+dTq1TKmaJ0V2pybk42sTBOo4hgQAlgxHZKYGBhWJLf1IxpUA
	 pawPMdzZzj2vwpZ9oh7FfTnyDUG4xpc3HPiZ4N7TZ6Ep/wfs8TXgfB3XOWSgAW+n7/sh+
	 wKpYUmD6u55VFeStmos9VudjWqL3q5S2inGd/8OzCv55VPyteeeCzE+0YzZ/yDP1wbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TroBQSid;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxXx1v9l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323EE606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 323EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TroBQSid;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fxXx1v9l
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B22u4Zx327172
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 06:09:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jgElazGdonkyNXYhBd02LaNAsoICmC7WqPnARIz4dOM=; b=TroBQSidEd2kROO0
	F8al93lQ4kImIyrRDj28nHNVqLkGTujLlU3v0EhaIWvZw+nfvL3sJXJsgTatEBDV
	IiPMmPTRM+CKmt7bO8KppDuB5hktzcGDiaVXjh2ulQ3Lh51MAT4eRxUAuDQZJ2tE
	2DM4B5y9n9HgBWiLKPBtNc8xH3bIm0owSH82OdwKz/ixnWHBNzs2xdKdYevF7zJJ
	FtGvu/v0NmgUihE3SiUawiUS71Sbs2FsRx9/7rpYkt+MNopvehNji5TS+Su+Zjuz
	h55A6QUWCca3YS674BLIWTUqthDVFpmIanHMUGLngRi4JJi/VGOjlbg6U+Xhdnvs
	8ifqfw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kya2m0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:09:26 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso14801859eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796191766; x=1796796566; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jgElazGdonkyNXYhBd02LaNAsoICmC7WqPnARIz4dOM=;
        b=fxXx1v9lTTSc4hmiXj3xBYRlHdPFbbe4Uvv3E2fTG1RMQfA9DJPh1NzBpCRCKAWW80
         9BKK3IUUbIhoqsDkrhgsajb/rtGWsop8SgUXNHdlXfPMQNKFQ+nzZwuWqdwaRUIKl7q+
         m8mXSE68yWIKRLdASf1v8QWx1BdbzDcL8axufSp9Z7hpmpdSF58vdZRZmu2L/fT7A0rY
         0F/BWWHRojthRRUNnwCMm/oX2vuEKRQAuFj4iuNuPP5cbCDoBNWw4953i56+xgGeYcSf
         KLZYxvn0L3lAZpj1b7OxqnRRcYGwkQVbdid0YTpOUxpv1lj6qpDM8Y5CbN0SInNoc3Hw
         wnkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796191766; x=1796796566;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jgElazGdonkyNXYhBd02LaNAsoICmC7WqPnARIz4dOM=;
        b=YQd6IMBr8JEsFRpmwAqKnDYozT8lCXpK/ziMoaBfl61AEP6UvFG6XTazBoFt3JemuM
         hrbHf8pdEijC0GCZGJS+5MalH5qLLHLMO/vwVCfHPpPbZ5rVGnfW7INfDmVxLAaQDgkf
         ZJT3BRTdDzsQOqtR8ztdsVahFlnwO0FK5jACR3WlDiynDWDt3UhtPO6vyQjd6ItlYsHP
         WVxrXF4wd1t7XeAPrB4OQKa/1D2fLZOnMJJ+B4vBx27KvpWRNgxmfG/a+W+4NkoXm+fA
         uHOpjY97WwuZS65tNqFJAhzJL8pntEVnQsia5P988iSYYu4r10PMZVMpkYiFablACjdL
         BidA==
X-Forwarded-Encrypted: i=1; AL+hErGwKDRRI9ZV/DdoCwl3Bjqe3NUaxR9jshi+zmET5WNt4LwrMccQr+RjM1BPqrRFSFN/yyYj/Liv23yEULA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CzqBTxBO8JEXQ8rT2nkPfp44v1c2+9nm1v8jhUq5N09+25b1Q
	qfeedSHkDU/pFaAt/KVZ4CG60aT/8MHsDng9b8CG4C3QgtGXJzQ70LrAiBqCu8ZCcimrc9nFXIT
	UNKrePGUJMI5guihjZh7AgW3Tndn9/hNoG9XI3etMLohBcQEgE6Llfo6Jus77z7wt6fvHVHeY98
	aZZg==
X-Gm-Gg: AZFdTZe7K1bdj6bXNveBEO4ka3ghRh2DlezKkpCIvuIp1hxQoUDJsP79e11JqQMVSgq
	HJVF7SNSLdafu3/N/Lk9J6l639sjzCzCouTVAbNSSK20PouLaRNoWSsl6rwHpOPriqlEM6yu8fc
	dZ+H2rAwJN18CW2Rj7H1k4KvOYlPH5VrMfS/bBHMANz8vmWeI97z0VsE2ND1RoesljRDDeBmom2
	BRCKxBfeLkCgp0nC0tyluJRiBttO4Rihm/U8x8hoSI5KdxAQOYgczD7DJHYKsGcAe8j+vAlnDjU
	xNBWiK7buxnlD3Rw+7TzmzxSEcxhsry48znLxHrg6F0PKxLEoQHQ10VoQG+n9e7oKr8TppWMDY/
	x5UXDF2hoZNCRF6ft5X5lmCcRv/dAQEaKQxhDUq4xXyMmTS6P0KGgq0C3vWriJuPsEJLTHe63Lo
	7vIC5PjDd7FAh6gyXp/H+2UiX2
X-Received: by 2002:a05:7301:6188:10b0:386:9ba8:2864 with SMTP id 5a478bee46e88-3869ba82acfmr31883337eec.0.1796191765312;
        Tue, 01 Dec 2026 22:09:25 -0800 (PST)
X-Received: by 2002:a05:7301:6188:10b0:386:9ba8:2864 with SMTP id 5a478bee46e88-3869ba82acfmr31883309eec.0.1796191764709;
        Tue, 01 Dec 2026 22:09:24 -0800 (PST)
Received: from hu-kangyang-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm145065345eec.11.2026.12.01.22.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 22:09:24 -0800 (PST)
From: Kang Yang <kang.yang@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:09:10 -0800
Subject: [PATCH ath-next v5 01/12] wifi: ath10k: fix SDIO aux workqueue
 starvation in recovery detection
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
Message-Id: <20261201-recovery-v4-v5-1-f980968eec16@oss.qualcomm.com>
References: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
In-Reply-To: <20261201-recovery-v4-v5-0-f980968eec16@oss.qualcomm.com>
To: Jeff Johnson <jjohnson@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Cc: Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
        linux-wireless@vger.kernel.org, ath10k@lists.infradead.org,
        linux-kernel@vger.kernel.org, Kang Yang <kang.yang@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796191762; l=8263;
 i=kang.yang@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=Uqq4lKNLTpbnKoMbWpSqx/w//V7MCIBKw9lvUK4hsC8=;
 b=wR/9X+++K5IBYHM1b/2QR4tGK6wP+z5RKdYbBnUTgAxr5r8vPr7ZFysSzAfGa0I8d6wsY4sDj
 upUFztMu3xvBg7u6+lTy1ja12yvfHp11G05A7pnSZaNe6ByvmAp5QYd
X-Developer-Key: i=kang.yang@oss.qualcomm.com; a=ed25519;
 pk=qz684ZqyU2kfjPKl3UVYeUcHg1oCLfFIhi0n3vK+MFk=
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fb616 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=R-HyCTxOwtzRwdezAWwA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX93H8Jpp0+kA+
 ZczgHIFDeJfPj8FD/IbznfDZXOr++XH1X7BkkwGpL2Wjc+XkBLjNf7Yazp1TsCVNXM6l2OYefTD
 3ja0rsVWWQr3hyMkQXrZTqkVwND7QaI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyNCBTYWx0ZWRfX87+CUiWIEQn3
 NVOA17k0BF5EyGPri+/Uw2oyPeN51oXpqzC24lm8WMsFPTIh/k7xBsWbNoGXKlIqzAw21r2Gk2S
 XotPTEFgsvTLJ+vpc08mLxHxj6R1Kd6AfV+rx7fdBNmkop03aqaon1RTL6JA9O6s+qoxvRHzKD1
 rwfUZw8qQWxpIUdG07WfTxd5KeGnC+V9FAvh9DTWlf3dngw/Q8fsL5fieq3egNA+LM0Gekce111
 xnUr/jPTosRIwZn8GwoqAZZiDPiTfQDjpZqyIfzelSisEwQQ6vgSoNrP7Wuu+JevXx07c/wyLRQ
 wkLYzQ6ulMJGTJ+pa8TwEm3g9qBq/mMWEIkax0oKSq19tWN8DWHRe657f89sFagMEoW/1T5jMtR
 AqPjIRRAkx++WrlJeXbga7uA2WbX4hLc0+sncWc9N/tz/Uy2ug/65QCp0GdcmRlFfT5L7r83+AY
 0MyOnAzDLNKPgpJsAhw==
X-Proofpoint-ORIG-GUID: VntOvPa5l5dTEHBg938dsHDrlcH0yGnT
X-Proofpoint-GUID: VntOvPa5l5dTEHBg938dsHDrlcH0yGnT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_01,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020024

Recovery monitoring runs on workqueue_aux, which is also
used by SDIO RX dispatch and WMI SERVICE_READY handling.

A single firmware crash may generate multiple recovery
triggers. Recovery detection currently handles each one by
waiting for recovery completion on workqueue_aux. On SDIO,
this blocks the same workqueue needed to deliver recovery
traffic, preventing recovery from completing.

As a result, otherwise recoverable firmware crashes fail
with:
  ctl_resp never came in (-110)

Treat duplicate triggers as part of the same recovery attempt. Use an
atomic compare-and-exchange on pending_recovery so only the first
trigger starts restart_work.

Convert the recovery monitor to self-rearming delayed work. While
recovery remains pending, the monitor periodically checks its state
without blocking workqueue_aux. Cancel the monitor when recovery
succeeds or the device is stopped.

The monitor is armed for every trigger, so ath10k_core_restart() must
also disarm it when the device is in ATH10K_STATE_OFF and there is
nothing to restart, for example because ath10k_start() failed after the
firmware crashed while booting. Otherwise the stale pending_recovery
blocks the next real recovery and the monitor eventually marks the
device WEDGED even though it is only not started. Clear it there, and
arm the monitor before queueing restart_work so the cancel cannot run
before the monitor is armed. This case was found by code inspection and
has not been reproduced.

Tested-on: QCA6174 hw3.2 PCI WLAN.RM.4.4.1-00288-QCARMSWPZ-1
Tested-on: QCA6174 hw3.2 SDIO WLAN.RMH.4.4.1-00189

Fixes: f35a07a4842a ("wifi: ath10k: move recovery check logic into a new work")
Signed-off-by: Kang Yang <kang.yang@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath10k/core.c | 71 +++++++++++++++++++---------------
 drivers/net/wireless/ath/ath10k/core.h |  2 +-
 drivers/net/wireless/ath/ath10k/mac.c  |  9 ++++-
 3 files changed, 49 insertions(+), 33 deletions(-)

diff --git a/drivers/net/wireless/ath/ath10k/core.c b/drivers/net/wireless/ath/ath10k/core.c
index 2aa18adb31cc..ab461aaf5c01 100644
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@ -2535,48 +2535,51 @@ static int ath10k_init_hw_params(struct ath10k *ar)
 
 static void ath10k_core_recovery_check_work(struct work_struct *work)
 {
-	struct ath10k *ar = container_of(work, struct ath10k, recovery_check_work);
-	long time_left;
+	struct ath10k *ar = container_of(work, struct ath10k,
+					 recovery_check_work.work);
+	int fail_count;
 
-	/* Sometimes the recovery will fail and then the next all recovery fail,
-	 * so avoid infinite recovery.
-	 */
-	if (atomic_read(&ar->fail_cont_count) >= ATH10K_RECOVERY_MAX_FAIL_COUNT) {
-		ath10k_err(ar, "consecutive fail %d times, will shutdown driver!",
-			   atomic_read(&ar->fail_cont_count));
-		ar->state = ATH10K_STATE_WEDGED;
+	if (ar->state == ATH10K_STATE_WEDGED)
 		return;
-	}
 
-	ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d", ++ar->recovery_count);
-
-	if (atomic_read(&ar->pending_recovery)) {
-		/* Sometimes it happened another recovery work before the previous one
-		 * completed, then the second recovery work will destroy the previous
-		 * one, thus below is to avoid that.
-		 */
-		time_left = wait_for_completion_timeout(&ar->driver_recovery,
-							ATH10K_RECOVERY_TIMEOUT_HZ);
-		if (time_left) {
-			ath10k_warn(ar, "previous recovery succeeded, skip this!\n");
-			return;
-		}
+	/*
+	 * Pure monitor: only ath10k_core_start_recovery() starts a fresh
+	 * cycle. Bail if there is nothing in flight.
+	 */
+	if (!atomic_read(&ar->pending_recovery))
+		return;
 
-		/* Record the continuous recovery fail count when recovery failed. */
-		atomic_inc(&ar->fail_cont_count);
+	/* Record the continuous recovery fail count when recovery is late. */
+	fail_count = atomic_inc_return(&ar->fail_cont_count);
 
-		/* Avoid having multiple recoveries at the same time. */
+	if (fail_count >= ATH10K_RECOVERY_MAX_FAIL_COUNT) {
+		ath10k_err(ar, "consecutive fail %d times, will shutdown driver!",
+			   fail_count);
+		ar->state = ATH10K_STATE_WEDGED;
 		return;
 	}
 
-	atomic_inc(&ar->pending_recovery);
-	queue_work(ar->workqueue, &ar->restart_work);
+	/* Recovery still in flight; check again later. */
+	queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
+			   ATH10K_RECOVERY_TIMEOUT_HZ);
 }
 
 void ath10k_core_start_recovery(struct ath10k *ar)
 {
-	/* Use workqueue_aux to avoid blocking recovery tracking */
-	queue_work(ar->workqueue_aux, &ar->recovery_check_work);
+	if (ar->state == ATH10K_STATE_WEDGED)
+		return;
+
+	/* SDIO raises several triggers per crash; only the first one wins. */
+	if (atomic_cmpxchg(&ar->pending_recovery, 0, 1) != 0)
+		return;
+	ath10k_dbg(ar, ATH10K_DBG_BOOT, "total recovery count: %d",
+		   ++ar->recovery_count);
+	/* Start a fresh failure budget; the last cycle may not have completed. */
+	atomic_set(&ar->fail_cont_count, 0);
+	/* Arm the monitor first; restart_work may cancel it. */
+	queue_delayed_work(ar->workqueue_aux, &ar->recovery_check_work,
+			   ATH10K_RECOVERY_TIMEOUT_HZ);
+	queue_work(ar->workqueue, &ar->restart_work);
 }
 EXPORT_SYMBOL(ath10k_core_start_recovery);
 
@@ -2655,6 +2658,9 @@ static void ath10k_core_restart(struct work_struct *work)
 		 * or if the crash happens during FW probing
 		 */
 		ath10k_warn(ar, "cannot restart a device that hasn't been started\n");
+		/* Nothing to restart; drop the stale pending_recovery. */
+		cancel_delayed_work(&ar->recovery_check_work);
+		atomic_set(&ar->pending_recovery, 0);
 		break;
 	case ATH10K_STATE_RESTARTING:
 		/* hw restart might be requested from multiple places */
@@ -3769,7 +3775,7 @@ struct ath10k *ath10k_core_create(size_t priv_size, struct device *dev,
 
 	INIT_WORK(&ar->register_work, ath10k_core_register_work);
 	INIT_WORK(&ar->restart_work, ath10k_core_restart);
-	INIT_WORK(&ar->recovery_check_work, ath10k_core_recovery_check_work);
+	INIT_DELAYED_WORK(&ar->recovery_check_work, ath10k_core_recovery_check_work);
 	INIT_WORK(&ar->set_coverage_class_work,
 		  ath10k_core_set_coverage_class_work);
 
@@ -3806,6 +3812,9 @@ EXPORT_SYMBOL(ath10k_core_create);
 
 void ath10k_core_destroy(struct ath10k *ar)
 {
+	cancel_work_sync(&ar->restart_work);
+	cancel_delayed_work_sync(&ar->recovery_check_work);
+
 	destroy_workqueue(ar->workqueue);
 
 	destroy_workqueue(ar->workqueue_aux);
diff --git a/drivers/net/wireless/ath/ath10k/core.h b/drivers/net/wireless/ath/ath10k/core.h
index dfee432615eb..e8fcbef38ca6 100644
--- a/drivers/net/wireless/ath/ath10k/core.h
+++ b/drivers/net/wireless/ath/ath10k/core.h
@@ -1207,7 +1207,7 @@ struct ath10k {
 
 	struct work_struct register_work;
 	struct work_struct restart_work;
-	struct work_struct recovery_check_work;
+	struct delayed_work recovery_check_work;
 	struct work_struct bundle_tx_work;
 	struct work_struct tx_complete_work;
 
diff --git a/drivers/net/wireless/ath/ath10k/mac.c b/drivers/net/wireless/ath/ath10k/mac.c
index 8e604697d6c2..c224d3db10f6 100644
--- a/drivers/net/wireless/ath/ath10k/mac.c
+++ b/drivers/net/wireless/ath/ath10k/mac.c
@@ -5427,7 +5427,11 @@ static void ath10k_stop(struct ieee80211_hw *hw, bool suspend)
 	cancel_work_sync(&ar->set_coverage_class_work);
 	cancel_delayed_work_sync(&ar->scan.timeout);
 	cancel_work_sync(&ar->restart_work);
-	cancel_work_sync(&ar->recovery_check_work);
+	cancel_delayed_work_sync(&ar->recovery_check_work);
+
+	/* Works are cancelled; clear stale recovery state for next start. */
+	atomic_set(&ar->fail_cont_count, 0);
+	atomic_set(&ar->pending_recovery, 0);
 }
 
 static int ath10k_config_ps(struct ath10k *ar)
@@ -8170,6 +8174,9 @@ static void ath10k_reconfig_complete(struct ieee80211_hw *hw,
 		ar->state = ATH10K_STATE_ON;
 		ieee80211_wake_queues(ar->hw);
 
+		/* Cancel the monitor first so it cannot bump the count after reset. */
+		cancel_delayed_work_sync(&ar->recovery_check_work);
+
 		/* Clear recovery state. */
 		complete(&ar->driver_recovery);
 		atomic_set(&ar->fail_cont_count, 0);

-- 
2.34.1

