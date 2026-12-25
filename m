Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191128;
	b=NUOYLb854MzAMClLKuW9r69aTQYWEyHqRG38s9iL1I2RNA9rXK2oZkV17EBwBOmkKDey
	 LOk94EBiMR0DlZz0YEIv/cer0hyunfKldGbIkViYRXlGvF55A6oQgRepoSgkQYlb3kvS2
	 SwCCmRkfPmuUjZQ08woX+OyLoE5lcKaEXfeM8G3amFTcGOS+wLIu8eorTS9RbjXmJRc7m
	 IUdIrxPMG5QOR176IF0dn16vCPxZHl3d3WnACxGUOkgPZ++55JWzFhmS2b5lax6eR3tjQ
	 zPcQPan7I3A9Uj4agWEj2RE85e2/194ME5gj1JBGWl2hg/tAeYv8WFTCLzmkEkp3anQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191128;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=V1SEzy6h/iQJsxkBBVqIuayCp2hDVEAkTBiAGSB9I8k=;
	b=G7TQi1ATRpV/RDhvHg2Ma65glCmQurJ9CcBmYDAqN3E5QVPlaXXhSTltm8NWh4qW6/3b
	 pH//f2cb4wHDVOsZkp0Pk3LFWEbPg9V644vJH++StZ0C21O1kiTPPYRW3j8L32TqLEjNN
	 3dKmM73Azix65l1WRyxaHrGP/nSwktWAaAcRRuHcNeilEKwTeJ6oqAYiyr8ZahB5NUeji
	 tTwHoAC9k1JanUcZ0Z4rNRg+DFhsoGYdL2a8cdofAbsnexKVc9M0bNvqzm4RxFYnDzb36
	 eDHlGyh5kDjUZGj9nbvQJpRp8mexk4JYh3OlSDwtiq+4JdNl3jZ2vwQxl0ksuaYPV2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MvvDbpm+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jxplADGq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59889606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59889606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MvvDbpm+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jxplADGq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP860UB2903913
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:32:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	V1SEzy6h/iQJsxkBBVqIuayCp2hDVEAkTBiAGSB9I8k=; b=MvvDbpm+KxBf2JxQ
	TMFWhJz76JYhNvl3Kyf8xACwG90jpDsTCHYtqU6uspnlJXX3RdvTtRrj1UHGYnkZ
	I/9InxJsjVto8iKeHDCAmo2xxL0TV3cUZGTfdHi+nToeoyJRyjVVJ7mGHxXXqCnU
	3YidZVnrUtH4DvbGPu4g+rQ8N3PWLEViyiBGRsyUhXogvA8qK8p1k5sEbpwAZLTg
	1wrKfjZh1q6zovuGUy2WulsnvL5FXNv3XgL5jAnWpHWqYcVYB67hDpK3hdqjMwJo
	br2aYfm2upR4C3Luc/zv9D3HhOhAqnOHUOC0T9iY0FSunBMZNbbeWk+iYnOq640z
	wb3VPA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46rdn2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:32:05 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so1365433eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798191125; x=1798795925; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1SEzy6h/iQJsxkBBVqIuayCp2hDVEAkTBiAGSB9I8k=;
        b=jxplADGqeJeGLwRI6IusJOWCpv/ck/TfbIXI+d5HbuKRzg8iqjwlPKdP4D6GCnBUDb
         oaOrB3BgG8/EicemAH0ttIjfUzG2OCtc/bW0+b+OOWCZRqoxNt2mIXf2XtXWHrHEvIE5
         wtDQmVCG2OyIO79pTXWuad/tER5J1ipHp8Ev8nrzzgCZ/KXFowkqPofYxhAM0aEN/J14
         L0F9uniuQW0YDPLRcZN9pPaNV9u7+oFxAzQunrUVLTHUDUoolds+DoQnQb80PJqMHnVv
         k9hKu7Xnz6FLjGyTo5hZ+c7s0iqOvApjo6WxJntqquPLMIQYB9CT5YGYANjHoTz8cq2t
         QcbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798191125; x=1798795925;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V1SEzy6h/iQJsxkBBVqIuayCp2hDVEAkTBiAGSB9I8k=;
        b=sNmm6lbtqYpCMPR5IOkVtBGaWkfde3EQBg8Z3Ha49kqhPypZry4sa19PZ4pwlLv8XP
         QXMekBnz+NViyvWPF5UeGe7Qk+rxQPM5MSQZ3K7hUfN2oydw2YSlelvREW7g4utBv6oc
         fCR+a8OBOVIJjMEmIrPxZ//T+NJKAI/XpJStQ1pDGeQpM//M+3j24JN4mir1QxZFbJHS
         2UGa3iBTVCkm0uH0cW9hVgqH2+9iugvJ9qWSZXqk3jos7E3OXKc2NojxY7Keb08GRVnC
         ibXLCzF6TEdZ9hkUUVJDJFrIc0cvRT2ScqhD8mWc1YAs0t/wriJwSPrqdvVVmeV2qyxR
         PGMQ==
X-Forwarded-Encrypted: i=1; AL+hErF3VQDj22ZQWObEiJQ6H3Ba0dikQR8A5Y8RDU0W+DYPqgY3ygwvtbt7piEPwDBdXbMkcbDc/wgzkr21dbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe3R+/qmWhxEbLT6rKdzbuaaS9pj3gKTHPHGMzvZZ0DOCcNYWs
	So1mSNXV+/n7DMtVlzff9bpL6bHOdWFJupdZk6NaRwTOtIrNP16HCiA33U6X98p4ytB7JQ98MPR
	n+23y/Wkx3+ukHh7/oEwtJ5PdHRUy6urZ42Ggg6A5P9+xSZ5x6D1teDCxcsyTGv7FB04=
X-Gm-Gg: AZFdTZeWJE/iNmIRyWjnI2yirAZY4jFnoktjodThhqD8uadVzXJ8vmZ/uBZ0aG9PD7+
	EgveJZq5/fkybEXlR86mXR+AWI0nr8uZkje6p5SbHUJI8s6UjxAPJj2MTtTRbhkYUwgAsvrcxG7
	qa8kYemhSQP+jHD9FxGKF98Cocly6J+T82FBmbPTy+rrNQXYzllfjZm2zD+AWYpHym4S06//Rte
	4iG32vPDkxN7JHvz5z5xRJn1GNE++dmDClqo6er7JYIQuyMk/DQMYo56JTzcx0Wf7ZnGYPVSSUB
	aQu/KnZAmCAtVTjfpjHNff8YxxdUE0UnV1MOYroDHcsUmaYlPhNIbtLNtdb42g0ho7GRYDyai/F
	fBXQS0KnpSgUwAAa7+i866r9gAhtgHRw/AT9PAWlCXDVIo/C+KfhnNDNUMzbfQMNb8lJKcdZ7j0
	NiHFzix5BYZazFUm1WWmwUb/fFelO2rxiE8uMY
X-Received: by 2002:a05:693c:2297:b0:38d:a31:3ab6 with SMTP id 5a478bee46e88-38d0a314168mr11869825eec.18.1798191124636;
        Fri, 25 Dec 2026 01:32:04 -0800 (PST)
X-Received: by 2002:a05:693c:2297:b0:38d:a31:3ab6 with SMTP id 5a478bee46e88-38d0a314168mr11869805eec.18.1798191124113;
        Fri, 25 Dec 2026 01:32:04 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm56020039eec.4.2026.12.25.01.32.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:32:03 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:32:01 -0800
Subject: [PATCH v7 4/4] soc: qcom: pmic_glink_gio: Create RTC consumer once
 the service is up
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
Message-Id: <20261225-gio-framework-rtc-driver-2026-10-12-v7-4-732b31944ba9@oss.qualcomm.com>
References: <20261225-gio-framework-rtc-driver-2026-10-12-v7-0-732b31944ba9@oss.qualcomm.com>
In-Reply-To: <20261225-gio-framework-rtc-driver-2026-10-12-v7-0-732b31944ba9@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Fenglin Wu <fenglin.wu@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798191118; l=6106;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=swCTJJL51QY1TOhXyJcPlWKJhoP9lRrPQPgsDz2f5jo=;
 b=TuaScQTTuqot2ULe86eSxLYZbrxqAX24a3c6kUeqPo2xWkh1kq+JKKlgscYtDkXp6VwjxJRNa
 QLO0zhA9mCdAVWGz3m66ZSuyuw158SoG79AH9x8zXlb5gvvdEqiwQJS
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfX1S8D64vX+QH6
 81EkKIO0M/jtRk1KnJN6tEYY8XT+ReG570XAd19s14b2TOIOrW1S3EK1Vh73JRqoLJ+Phd/Gh/V
 fq8xkNKxbNR9ta4l27bpMwLgZ8xpn5E=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e3815 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=sslTmYhAndsoWj1fHIYA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: deiwVObf4X1pivGTs4E-sSDg9DAqK5AS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNyBTYWx0ZWRfX7/44+x2lZX4T
 gbLCal1ADTErdfckufXnXWvfPmUu9+t8RhPWIPV8GNjBXIwto3PX1u1HecVNoPhyncR1LtYBc4U
 kMfAuD1rbcFjYbz7SSeJ2BPBBcNOG/6B1UIkspi62EW+ys5zUUkCgKiYELTILmAxV0h9xuDZ0XS
 2f0HcyqchokzccKmgH6lQ+PsERKcU2pI80vi3bfUqcGKtHjSunt2UhduNWicUbHf+jBSD7LYS5Z
 V227qi3vwaP487SH743QX6tzWARyluY2UAIHxMDyX1rXctli7GRiGJD6thOH372gmVuhIg03jyY
 Db7Wnu3iG8LpZR5vzm5g8I/nbvusay1a5ZtTlIUS2ln86Kg2brxyRLXUdqYbcLnJxQ1JFRAEqUx
 Z/lmAZS+cTULlIOwJUH6rf0BndLYU6QDfpDxXPTRTE3PEMaUtCvDy9Hcc5D9wBEOW1KC87Z7SoL
 M+kJ7C6By/Q8xZ+ZtRg==
X-Proofpoint-ORIG-GUID: deiwVObf4X1pivGTs4E-sSDg9DAqK5AS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250037

The GIO RTC is exposed as the "pmic_gio.rtc" auxiliary consumer device
of the GIO framework device. Create it from the init work after the
PDR service comes up, so the transport is ready before the consumer
driver probes and accesses the GIO regmap.

Since the consumer creation may sleep and runs outside pgio->lock,
serialize it against pmic_glink_gio_remove() with a mutex that remove()
holds while setting @removing, and re-check @removing under it.
Otherwise the init work could pass its first check, let remove() bring
the GIO state down, and then still create and probe the consumer while
the parent is being removed and the transport is already down.

Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/soc/qcom/pmic_glink_gio.c | 81 ++++++++++++++++++++++++++++++++++-----
 1 file changed, 71 insertions(+), 10 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_glink_gio.c
index 542d0edbac81..ae931e10c76d 100644
--- a/drivers/soc/qcom/pmic_glink_gio.c
+++ b/drivers/soc/qcom/pmic_glink_gio.c
@@ -11,6 +11,7 @@
 #include <linux/completion.h>
 #include <linux/device.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/pdr.h>
@@ -103,6 +104,7 @@ struct pmic_glink_gio {
 	struct completion ack;
 	atomic_t alert_pending;
 
+	struct mutex consumer_lock;	/* serializes consumer creation against removal */
 	spinlock_t lock;	/* protects the transaction state and flags */
 	bool pending;
 	u16 pending_opcode;
@@ -113,6 +115,8 @@ struct pmic_glink_gio {
 	bool service_up;
 
 	struct gio_write_req write_req;
+
+	struct auxiliary_device *rtc_aux;
 };
 
 /* Must be called with pgio->lock held. */
@@ -328,13 +332,67 @@ static void pmic_glink_gio_pdr_notify(void *priv, int state)
 static void pmic_glink_gio_init_work(struct work_struct *work)
 {
 	struct pmic_glink_gio *pgio = container_of(work, struct pmic_glink_gio, init_work);
+	struct auxiliary_device *aux;
 
-	guard(spinlock_irqsave)(&pgio->lock);
+	scoped_guard(spinlock_irqsave, &pgio->lock) {
+		if (pgio->removing || !pgio->service_up)
+			return;
+
+		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	}
 
-	if (pgio->removing || !pgio->service_up)
+	/*
+	 * Create GIO consumers after PDR to ensure the transport
+	 * is up before consumers use the GIO regmap device. Hold
+	 * consumer_lock and re-check @removing, which remove() sets
+	 * under the same lock, so no consumer is created once the
+	 * transport has been torn down.
+	 *
+	 * Known limitations:
+	 *
+	 * - remove() takes consumer_lock before it sets @removing and aborts
+	 *   the pending transaction, so it waits for a consumer probe already
+	 *   in progress, and that probe cannot be aborted in the meantime. If
+	 *   the transport is removed without a PDR down notification while
+	 *   the probe has a GIO access outstanding, the firmware never
+	 *   answers and the access only fails after PMIC_GLINK_SEND_TIMEOUT,
+	 *   which delays remove() by the same amount (more if the probe makes
+	 *   several accesses). Nothing else is affected, the removal just
+	 *   stalls.
+	 *
+	 *   This could be avoided by setting @removing and aborting the
+	 *   transaction under pgio->lock before taking consumer_lock. That
+	 *   would, however, allow a consumer probe that already passed the
+	 *   @removing check to run while remove() marks the transport DOWN,
+	 *   so the consumer could be created with the transport down. The
+	 *   stall is accepted instead, as it needs remove() to race with the
+	 *   consumer creation, which is rare, and it is harmless, whereas
+	 *   creating a consumer after teardown has started is not.
+	 *
+	 * - A PDR down is not serialized against the consumer creation, as
+	 *   pdr_notify() runs in atomic context and cannot wait for a probe.
+	 *   This only matters when the service goes UP, which queues this
+	 *   work, and goes DOWN again before the consumer probe is done, for
+	 *   example when the remote processor crashes right after it came up.
+	 *   The consumer is then probed with the transport down and its
+	 *   initial GIO accesses fail with -ENETRESET (the pending one) or
+	 *   -ENOTCONN. The consumer is kept, as @rtc_aux is already set, and
+	 *   works once the service is back up. The race is considered rare
+	 *   enough to accept. Consumers must handle the transport going down
+	 *   at any time anyway, through the GIO state notifier.
+	 */
+	guard(mutex)(&pgio->consumer_lock);
+
+	if (pgio->removing || pgio->rtc_aux)
 		return;
 
-	pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	aux = devm_pmic_gio_add_consumer(pgio->gio, "rtc");
+	if (IS_ERR(aux)) {
+		dev_err(pgio->dev, "failed to add RTC consumer: %pe\n", aux);
+		return;
+	}
+
+	pgio->rtc_aux = aux;
 }
 
 static void pmic_glink_gio_alert_work(struct work_struct *work)
@@ -469,6 +527,7 @@ static int pmic_glink_gio_probe(struct auxiliary_device *adev,
 		return -ENOMEM;
 
 	pgio->dev = dev;
+	mutex_init(&pgio->consumer_lock);
 	spin_lock_init(&pgio->lock);
 	init_completion(&pgio->ack);
 	INIT_WORK(&pgio->init_work, pmic_glink_gio_init_work);
@@ -498,14 +557,16 @@ static void pmic_glink_gio_remove(struct auxiliary_device *adev)
 {
 	struct pmic_glink_gio *pgio = dev_get_drvdata(&adev->dev);
 
-	scoped_guard(spinlock_irqsave, &pgio->lock) {
-		pgio->removing = true;
-		pgio->service_up = false;
-		if (pgio->pending) {
-			pgio->ack_error = -ENODEV;
-			pmic_glink_gio_complete_transaction(pgio);
+	scoped_guard(mutex, &pgio->consumer_lock) {
+		scoped_guard(spinlock_irqsave, &pgio->lock) {
+			pgio->removing = true;
+			pgio->service_up = false;
+			if (pgio->pending) {
+				pgio->ack_error = -ENODEV;
+				pmic_glink_gio_complete_transaction(pgio);
+			}
+			pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
 		}
-		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_DOWN);
 	}
 
 	cancel_work_sync(&pgio->init_work);

-- 
2.43.0

