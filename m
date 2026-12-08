Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728080;
	b=HWGnAplF/Niht9NLDUybSgBf8VIrVz9o8Yfm2RTWdhwWRphC/y9GAUjO3DDYV71xIIlh
	 BXerbUt+BeIaT7QjI4ZAR74E+5+j/o7RDK/hPwpVqBFDmlyspnuaB+/wGW1Z3sLAdf4W7
	 5QqqisaPu+TvDtRrOUUySzUbuui+yTxpIpxiaD0vLP2yo+o2ID9PC7jpRxZxQWInh9NWe
	 UazcNjC3V6YKcWwE6dJzby3whTXQtYrVOrq64z3a74MrO1L5QekuYjvsTS6tz6U0NZqgk
	 oLM619Zl2SKvjr9tH8ap1g9jurZga5eFdrt4E0S5OuqkAUyXadOTKKfT1GDI0OJKNTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=;
	b=qE8JnkXiSyRPsB4u8jWJy7JLyVzv/n+qSzggHqL0JPCBtdxibD4TN4cH0DKB9IhzgAXF
	 TSp15qPwdPHuO7GXoyM42QWXZJKZiHiGJDqaS/0DS2hIIkkNoefscL7V5HWLkEF6JDJGJ
	 CmPjSVR9o9FL/HRQIbLwbHmQKj4nOXbtKXcTkTyJpmuuBdleHN1EyTpsy3sJQn1uxgCwj
	 nZ62Dtveq5PYk2abnP0brt1hE4yg9dxgBTErsN2C04L2OzVVX2AdZgN4Xk8TD+3pEYMyf
	 RN4hHhCgENkfV3DxY3jD/SzoF5N+QYH5Zkbw3Yva0G716zOqBSE2VDalAVO3MEKcyCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdRa1jxZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hC3X2VC3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F769606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F769606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mdRa1jxZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hC3X2VC3
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B867HwQ958704
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:07:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=; b=mdRa1jxZKUf3F0wl
	raJ5707Sfbhg6pNcZOZoE7QA3LpKttBE1uy29ROQjVjTZ6tWNbuDGid8JK+pl+eQ
	tPEglyz+bfHKrDSgR2D4xyrRVW/wkyg8/sVeByEd/+CQscrhGTMB6CbM/M+QaiKL
	HXH0DsUTEMDjwtcgUNRXOoUzG88luwizGzaJZFsWen/5xDpGYqEpa2z460WiqxF/
	EWGA6dAoTmqyMDNptqV8wusDz2R/OU//2pSaHZ4XBBE7AyzVIB3KFhlYZt6Xhsi6
	VyM54VQ2DSosNugnuAENCmjD/mL4eeCm5SZk0SM3U6/eRqCb61zMtiUoc4lNOZLe
	jNgWHA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctt3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:59 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949dc497896so477467585a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728079; x=1797332879; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=;
        b=hC3X2VC3ZEzhUBYAPii4WMbb93JQKNX2WIgU+2vV6kHg7NQYWtLBeUukAaaZXZ8QTL
         ssgZJzRe7uwL523vb9UFD0f2DDln2khN5Nz3R3gkd18FOc+vkq47h3nEhmxG7QvsJTEO
         ofo1gDviJ0LHhJOVRMs+LLSVJx+3G8ZkItwFql/oO8d16KHG0tDH1RpZEjJkM3qusvnk
         Q5uC2Dr62h0mbM9T2uB8ZVQMd2I05UtzjB+Lqehzl9nM7sMKJ02gLkHi8iK907jeGzDA
         Gmw2r7pthSv81EyQOdj/aEWwZll7FllxS046TddEoH4AJZ2nu+n6Sp///vONDyxUO2k/
         MGRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728079; x=1797332879;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZnyY8lBCij+hd5icaz+QXlJSaNzgPF/czIq7aK80th0=;
        b=TBCVRrNiYZyHaW0K8/79CAtS/GlAHEaNi/8guYiF4R5TrciyUM1YgdBewTWlmAwUk/
         Prkx9HW2vVKWBAPhKbVbylnSLaC9CMfcDqEqjp0nRzp0H1gAxeHGw4VbaoO+yzxwh2ao
         F727Kpkb3t/Qbf+/55mUO4uY1np+ZVnKUz9xBo4Apb29JQe82umm8F/5/meMRRnjDFP5
         nAXavsdQFj4UFz8oxOD2Ok2UkfuD0OM64nLuaO7NmpofcgohvJkomEnsIoVEoZ//QXxO
         HXoHf/ZuWF/BI6e9VApZEbC/k4iM7EXo1XOuZNVvzhEihyyGyp/veEnU665OyPrHRxlp
         aNhg==
X-Forwarded-Encrypted: i=1; AL+hErEXOc9KeSQf9uZAS+rF852JGeWfAHlWumzuZVRePHkBBF9fiyi3fBnZsSUTz4v27o1CdylXBb5eE+3E+Bg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/n/g6PRt4a+trBdVMDSk4GHOxs2UMb7d9fGV7mZynf+8BGShw3
	K1h5gUhsAnK6qRsXUwFSa1uasMGQRNuywSac/QcLzXXi6j1wrX2AYk2AmoJFhkmp9zzRtb2eHhQ
	fCRw66ZCJJXJJrPNuhmEqWRJ3ELQG7hDY75fZwEGYC6nlqv8qgxYM3kuiL0nuPQP9KLwhiKanaO
	I=
X-Gm-Gg: AZFdTZcuDb4WA11uUun76Kb+9gzGbOJ340PdNOZQF3D2+3JEblkRs193sVeeP9qEMvp
	0aA5TesZxq40GpyfAV6tbgEWY83uetDpzAZ0i7Zq9fE08vYMdxO/HAuvWd4zUE9KNfBdE0Rdsja
	prW6J3kTgiPx4wVhfxjCxrkIxKxIZaY46LiHmvNrbTuN2T7WQHXUNoQfW7jYoL+PGQ/AJbMkYab
	jMmQCm2kkt0C7nVWSZ1t5XRDn6C+IDozZEoqpLn90rKFLNNkd+oZvScld9eSF77cxtgaS1qtjDM
	14blDSs5PXz0z8xZ9YGvbed4pGTr050gaUak2SJZaYFKPx5krhFnOB9Xyp6HoT/F4HY4n3zJeGt
	7cS4A+P2WK2N3UoTxpAQYGDdTcGnu4xRUukXyuV0+UaTSgFk+T1zaKzAf3YI6XEa3wrjvxfemG5
	T+J6B+alfzwyr2/VpDxoW9l+R7tXJg51KxipbR
X-Received: by 2002:a05:620a:46a0:b0:93f:232f:658c with SMTP id af79cd13be357-94a82dfe63fmr2121566585a.71.1796728078391;
        Tue, 08 Dec 2026 03:07:58 -0800 (PST)
X-Received: by 2002:a05:620a:46a0:b0:93f:232f:658c with SMTP id af79cd13be357-94a82dfe63fmr2121560685a.71.1796728077724;
        Tue, 08 Dec 2026 03:07:57 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:57 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:50 +0800
Subject: [PATCH v10 26/31] drm/msm/dp: wake threaded handler for HPD IRQs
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
Message-Id: <20261208-msm-dp-mst-v10-26-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=3017;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=sLCxGoYqZb34RUEawl6jSxw21azMQB54W5uuYkrgzk4=;
 b=sUhmBRDObFvEjACoFgajG52i9BiYFyWPUXfow7gkSQQn5x3pnJgUlXxIoAIfJeetyQF12aw3K
 b64el71YE4hAtbzefB2zusByeJ9wiy7wGplJ8CpyOjJS4kBmHy+oTq5
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17e50f cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=rr3H4PImTD0NAioKu5AA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: C_01zywtCf_83GeYpWjyMeIo82J1n57t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXy5ugLBS9i90F
 jZifMXUP4rcyivSBG3NtjThL+gksmMUF2dLNTh6RQlsOXDJYG0fQ0CEM/RUICtrsX64JR1pevv+
 Okoz/zs6Zzr8sjhlNrS/CJXk46M6SM6yc6fZtMyiy5Qq2X7f8Xmj7N17NWiBPjae/hf9MLKG6rt
 hy3F9wtUthbIQwn+7lbuYg4BhNeORFzFMKFW+BDefBUSYr/HOyUsghH4zn6humqZY5CQ7W7Brpm
 vzEuW6yHIQq/8cHQYJGFXUZ9avZH8is6CTDFKHH9eSDms8qqdSaksyBL+qw4XdgULxKYac9vuJU
 H2LDOvdwW10tz5kFFlj3VwFOCzeoxk3n0ZK9KLkXkkbYvVrrNThvB0mgLAZH0WZSQw+RQDUlhgY
 N05d6+0mz/RnG0FOhjPB2K6ilertEB2o/QGn9Yf205xz32wmBEGCJOZ9kYMwtl8lmn6bBH/iUaT
 X0zLrOmXztzyoMQt8fg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX6szYtyc69Gux
 qZol2L0TvsV1bdRUSwKjDNYhrvp8yyv4oi5n0QcbVanJrMgI3x+qo/VIrCJR9xGDbVZvLZEDNhE
 NbOPuXOxISPxWohMuMwX1z6GfPc97UA=
X-Proofpoint-GUID: C_01zywtCf_83GeYpWjyMeIo82J1n57t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

The primary IRQ handler latches HPD status for the threaded handler
before servicing DP controller interrupts.

When an HPD interrupt was pending, the handler set its return value to
IRQ_WAKE_THREAD and then ORed it with msm_dp_ctrl_isr()'s return value.
If the controller ISR returned IRQ_HANDLED, the primary handler returned
IRQ_HANDLED | IRQ_WAKE_THREAD instead.

The IRQ core wakes an action's thread only when its primary handler
returns IRQ_WAKE_THREAD exactly. In that case, the HPD status was latched
for the threaded handler, but the handler itself was not woken.

Return IRQ_WAKE_THREAD directly whenever an unmasked HPD interrupt is
pending, after servicing controller interrupts in hardirq context, while
retaining the existing IRQ_HANDLED fallback for non-HPD interrupts.

Also report STATUS2 interrupts as handled. msm_dp_ctrl_get_interrupt()
acknowledges every pending STATUS2 source, including sources that need no
additional action, so they must not be reported as IRQ_NONE.

Fixes: 5043357e75ba ("drm/msm/dp: rework HPD handling")
Cc: stable@vger.kernel.org # v7.2+
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 3 +++
 drivers/gpu/drm/msm/dp/dp_display.c | 7 ++++---
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index e301e54e86c4..1989000592e1 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -3021,6 +3021,9 @@ irqreturn_t msm_dp_ctrl_isr(struct msm_dp_ctrl *msm_dp_ctrl,
 	}
 
 	isr = msm_dp_ctrl_get_interrupt(ctrl);
+	/* All status2 sources are ACKed by msm_dp_ctrl_get_interrupt(). */
+	if (isr & DP_INTERRUPT_STATUS2)
+		ret = IRQ_HANDLED;
 
 	if (isr & DP_CTRL_INTR_READY_FOR_VIDEO) {
 		drm_dbg_dp(ctrl->drm_dev, "dp_video_ready\n");
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index cb37ad968435..ab6f4ed239c8 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1095,23 +1095,24 @@ static irqreturn_t msm_dp_display_irq_handler(int irq, void *dev_id)
 	u32 hpd_isr_status;
 	unsigned long flags;
 	irqreturn_t ret = IRQ_HANDLED;
+	bool hpd_irq_pending;
 
 	hpd_isr_status = msm_dp_aux_get_hpd_intr_status(dp->aux);
+	hpd_irq_pending = hpd_isr_status & DP_DP_HPD_INT_MASK;
 
-	if (hpd_isr_status & 0x0F) {
+	if (hpd_irq_pending) {
 		drm_dbg_dp(dp->drm_dev, "type=%d isr=0x%x\n",
 			dp->msm_dp_display.connector_type, hpd_isr_status);
 
 		spin_lock_irqsave(&dp->irq_thread_lock, flags);
 		dp->hpd_isr_status |= hpd_isr_status;
-		ret = IRQ_WAKE_THREAD;
 		spin_unlock_irqrestore(&dp->irq_thread_lock, flags);
 	}
 
 	/* DP controller isr */
 	ret |= msm_dp_ctrl_isr(dp->ctrl, dp->panel);
 
-	return ret;
+	return hpd_irq_pending ? IRQ_WAKE_THREAD : ret;
 }
 
 static irqreturn_t msm_dp_display_irq_thread(int irq, void *dev_id)

-- 
2.43.0

