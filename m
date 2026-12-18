Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567323;
	b=5ijqSL16z7HSpIeCHbpRQ8fAvqqNAC/KXGl61PqrrC5kWYjWrL5F1voEcS8ZNRZ90i4F
	 +dMW4vlKlESpSAR0gBoGc5lzKHFEtxMw50Y5ofEhAk0pEzb/BZ2LPoXVdRbtec08y4Puk
	 wsPlf8bTkARS9d2h+owRd+T8WCCuxPvXQmTBZqg6hZlEvVd+oKhIVcD8VXrUheaxZYTDT
	 Up8VGCHQ9pl+ijMO1VdluQVLZAcweSkdXtzRQ8k5XCFXcQ+Y8Gt0BvIKgRwF9QwexlZlE
	 Ztoos+6u/+de7E5rdRL2/DMAQYBik28oKxG44Zh3TL2AcA4Y4WZZa0OCBhNUFzIfHGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mPzg3/9xRl32/3a7EMxGqiDB0Wqmog4r0TypD7LcrA4=;
	b=aKDE8fXic3mPx+unfPO1Fjc6C0L1jDVAst/yK7S+Q+pe5nVSbEvyQxgRRjrfnqhXaGDE
	 6M+KxU/yft3E/yuW20jtd5gxw0L546wwX2hzFnL7dpYDWSaoC2uBnn4bv9PIs3LS/WhBO
	 EFyNv2IDWkdwoJyU7ZX0/JQWw+J4fA+8u6k0AU7Ox6ZaURVeq268CBuNU89BjXgiTtKSs
	 /5tRaQcabmdaDZYL6yuraQTO7TnPPYaWOx5Apjlp23EWdOdHwVXMpB+OCJnLb0lPMoMRU
	 Rr+PTYDNFxfnQfj5ezl6Pf8OK5V0E7xHLftt0qFxvVLjN6L+CYwrAct13sNzBPlTeYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g1iPWQTE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="f6u/kdFs";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8FC606A689
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C8FC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g1iPWQTE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f6u/kdFs
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3dqbW2327863
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:15:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mPzg3/9xRl32/3a7EMxGqiDB0Wqmog4r0TypD7LcrA4=; b=g1iPWQTEbnuMP3xK
	bwLCb/m1nomscMVpgd31UxB6FImx1QgZ9QK/Ft7343rnx/G+kwSy/nSnYdmGPIW4
	Qzsu00WtddGdNAlGrX+WiK1/5KJFz1IcMUW4Tr8flvIVqxHgRKF8nTlEffs1JPG7
	4qxH2wyewVFFr7WAKUHaI2os8KbbKPtbr0gVKgiSvvfNL2Wtg0abHe5gxvB6VgPc
	5Fk/V1rCx6D4TWfHKYj2KQwpQKSn1phgB2qGBOsodQ0g9hCYrWx0SKbAWjkJClyh
	s6LG08j3Gtf6YJUCpv8GBPYLBETRjCaePaYSQ9Qt7NKRMlCNz9p4g3g/CRm8bU/K
	09l6RQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s3y3b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:15:22 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5fdc87a66so3580480c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797567321; x=1798172121; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mPzg3/9xRl32/3a7EMxGqiDB0Wqmog4r0TypD7LcrA4=;
        b=f6u/kdFsA2yd8KjwuoRVcv7JCUYDJOLhbASzR+9xr36xWGUEJn4ZkrpPtc81P7oh9D
         XQ2HdE8+iOA3HaZC/zbp+0nW7T4+MeLGXPUZO5I/4YK3Uy3pSAK8KZr26fnEwm9AnxRF
         8NFt5yIlRMTJ+BMlnwzAak3QfIY0Fzu2lDyhCYY2FN7/DnBYI3mETwCDse+mZhuswH/B
         lehFD25+R+5fE7jzuJzEXKiZ8r/PZ3tH5cLqH3k0MHQUG7kSJLQHqzFBRyV80JncWvQi
         n7xyxxh/JzXj3rmDOVdJ6Im/tO+jXQkU2englTQm6hZz0nV+z2hh0Pu0GvzE9Hml5vkT
         jmBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567321; x=1798172121;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPzg3/9xRl32/3a7EMxGqiDB0Wqmog4r0TypD7LcrA4=;
        b=d7YXk7TkwtmDDkBXef+04a1Lvfftt6QspuNiKn8GrHuZt0GehNlxHdt0yTBIWDOawH
         h3b987aWSWm35jaLrDAWsmxyJ1jzVGIAgMsi1xxYXXN57fhwcbd/GKKx03HZEGwCN9Q9
         nKnNj4t4QfkB+L6ffuVqvoSiPRq8BqnyECsfn0CePYuPprS2t+499EtPKCJTzr3QfLZ2
         rCX6GpyC260mRU+kij5z9Y0nRtRzjTSXGVUc1DsRGi9WrOur0H9GGaUMXfkE81phgrM5
         sqsNSf98DAgEYySPemz1wuXRiZ4nZezh/mLgQET8a5wq8NkiAaRIYZQdC8voQDSD/e/F
         NqwQ==
X-Forwarded-Encrypted: i=1; AL+hErExgtB6d9UwlOyq+6lwnkW4N3UE5TYbubxIgp0D/xwIoRyLyiSCRWEGqzJCWr2Ohyp7gM3qsyhEEXAz/eo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSEyq17jkcIi1oTYOPOvDP7Oyer5euNgYAwqAgAJ9lckANph2L
	Nz2n9csPzpQ8NfyLJ7/lU97RPwXh2W2JgqO1Gzght/8sYoPbWdBMheqx8rXACuoLvNuWe0QrjKx
	ZHAuOl74d7xyrk7immnxB146haiDJDF8yiRHRzm2TjoZ+kBysTfd/8oFbu5sGQw31LnQ=
X-Gm-Gg: AZFdTZfKAnHKm2AAe2izsoFgSw1bHs7128Nfp2FgMd7sbyBUGpMrjoEA80M49h3vkr9
	FK1p7GfNMBIhFtxFJTtwTSjxwh6w5aQSz8o8KQ3aMNrDcxVS5AyJCNRpwlar/Ine2ygiz7cApHh
	cPt9CtCnoZkZiZ9TQfK2s8ieNZaioBrCgzHruo3MpjobFgnxRqdBl7m9WBqq73YX4PAiXKsWSy+
	x+RNKmbff0nwJRH4lpgzc2ifxvqOEeaVSBN7nKP4/OCWzs+66xmkVcD9Kd2n5jX7CDB6wvW0DRy
	MvDCsWvNM9++H3oODYAJF7Pa67phFCCPr2QX+zyAS4dZ5oyXAPyrrjRO8usaUTS5UmGRiNQHKtp
	zpWzktVoq+X/epKhnhiEVnnZGyt7x7VchBW3EMO0xVvcCDAF6fGHoy3sw5l76el7ISK4tb3dXgy
	jYhwEB6b8PS7nw9vK6vNzM799fwzhc6e0Zbfhp
X-Received: by 2002:a05:701a:cc1a:10b0:1b7:7a35:50b1 with SMTP id a92af1059eb24-1bc0c202c2cmr3803640c88.29.1797567321045;
        Thu, 17 Dec 2026 20:15:21 -0800 (PST)
X-Received: by 2002:a05:701a:cc1a:10b0:1b7:7a35:50b1 with SMTP id a92af1059eb24-1bc0c202c2cmr3803606c88.29.1797567320311;
        Thu, 17 Dec 2026 20:15:20 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1bf3f4d4bf2sm138587c88.13.2026.12.17.20.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:15:20 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 20:15:14 -0800
Subject: [PATCH v5 4/4] soc: qcom: pmic_glink_gio: Create RTC consumer once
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
Message-Id: <20261217-gio-framework-rtc-driver-2026-10-12-v5-4-28d08690b655@oss.qualcomm.com>
References: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
In-Reply-To: <20261217-gio-framework-rtc-driver-2026-10-12-v5-0-28d08690b655@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797567313; l=5967;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=SGk2oEPBTpKyeHxXJ2Wd1k95+oyi4vyPhEEIKGx+jaE=;
 b=t6FWOF36pDDlheF6wxccAYGWYAQaM8qmNXzoKUe0KrFpqvttqhh5w6UCcnkOtty1vRWjCWWb6
 yzQEgFUN8PWBVKwvXlGWWbE0odlP3H0IHBE+23DEgYEyLDve77B+n+d
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-ORIG-GUID: a-F53jFXQzbWBdi42-HT4XpwvK8rGena
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b24b35a cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=sslTmYhAndsoWj1fHIYA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: a-F53jFXQzbWBdi42-HT4XpwvK8rGena
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfX2afFJ85ndCE3
 /hTlavtngm9SMg0EhMY7NL42iFnHwovYJ/TBajTx3zc3v960UKTss3vPRPM0w3v8YaE5b4odlMD
 qtXYe5TEdiK+oqHQ6XxNo7T3evYi6aus36Q0oYr6xGUwr2LUm90f5n3zgf+Xs/XztLzPSABu+r+
 PyTtVJro/28ED6y7ZjIcYT5nSLTz4/1UuE6wnmgIBUbTt10cuhp+krI71YrbAUox8afh5HZQSiQ
 10d8Mpa79GEoGW6eIJ2dXuBCN8FNuRMlbjrKmCWjh3WHb/bTkWfmTybnyLK+XpTLdxuzX+JH8Xu
 Nglx6pOCWBxd89bFFVlZ7Do7d+V5DhjdRqmEyyZaDj3kx5TVBYOiwdSRV5vTAZ+piKfbLID+1C6
 gUB+wMDjFTLU3IzVdxCqsUXvL8KYvF9sGS/pVIo9dIKGdZ3JY+jPWqZTMFCFoDOrGIyG9EZCex/
 FfCYe5SCszxho28I5OQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNiBTYWx0ZWRfXwFQ+7nyz7Mh8
 SdULPySe1x8iJaHNAWu3WobxLID3jTeXrNw7biS1OFH3SeljOMlht0pKTtHohnyXSHl/Oag1QJC
 O7fiRsnSLwTSPbLXSDd2OIijqtm3Dvg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180016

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
 drivers/soc/qcom/pmic_glink_gio.c | 76 +++++++++++++++++++++++++++++++++------
 1 file changed, 66 insertions(+), 10 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_glink_gio.c
index 50aaf87c0087..0dcc8ec20062 100644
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
@@ -316,12 +320,61 @@ static void pmic_glink_gio_init_work(struct work_struct *work)
 {
 	struct pmic_glink_gio *pgio = container_of(work, struct pmic_glink_gio, init_work);
 
-	guard(spinlock_irqsave)(&pgio->lock);
+	scoped_guard(spinlock_irqsave, &pgio->lock) {
+		if (pgio->removing || !pgio->service_up)
+			return;
+
+		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	}
+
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
 
-	if (pgio->removing || !pgio->service_up)
+	if (pgio->removing || pgio->rtc_aux)
 		return;
 
-	pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
+	pgio->rtc_aux = devm_pmic_gio_add_consumer(pgio->gio, "rtc");
+	if (!pgio->rtc_aux)
+		dev_err(pgio->dev, "failed to add RTC consumer\n");
 }
 
 static void pmic_glink_gio_alert_work(struct work_struct *work)
@@ -464,6 +517,7 @@ static int pmic_glink_gio_probe(struct auxiliary_device *adev,
 		return -ENOMEM;
 
 	pgio->dev = dev;
+	mutex_init(&pgio->consumer_lock);
 	spin_lock_init(&pgio->lock);
 	init_completion(&pgio->ack);
 	INIT_WORK(&pgio->init_work, pmic_glink_gio_init_work);
@@ -497,14 +551,16 @@ static void pmic_glink_gio_remove(struct auxiliary_device *adev)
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

