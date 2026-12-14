Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221628;
	b=0G+qQmI6ihnCFYWefWlBGFRbTqKteXGHFxC0hGm+5JaKL1CO6NahQyf7g/P0aJPLnxld
	 vdzsWRSTWyHLrfatVIS5DN/SScyiPpR458qXh+JkI7L4iWPegrMR3EFPjkgBUeOHmQtY0
	 PiZor2XObF0JpZ36z8CzJuSmm66d2odov6YgGPrRf2ASd2XAl/E2cEo0fPo+FneAefZ7/
	 RqLCrHB1oph41WLD3BCPh+5QH98rclxZei4vrJCgc345sblMYZxOBefnaSLNFXdNTYk90
	 UoZ7HDRSgTE8sCl4Od4s9W2B++BeCWo62XaOpVPxuQNhZLrFR2FvqjzDIxj432BIOmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ANl/x++uK4KjRQMaDcubp2sv3wuyQzDUSeQ8wj1cYZQ=;
	b=h3GKKsHwytw/0sqYKfvdxQUVF0XyChpDJIgMUxXmpe/4OjrGf6YQp0YkLxPNW8BtrjR/
	 MiskuCNl35aCGI3R3ZDg1FNM+SLvbneAfqxYDoRuzLdbqPMEKMBd/Iy7bMu61PENAf/OJ
	 glSOywSGzrRZ83ZyNVWwpdTbGGac18zDuw8pZDH6IzmB3gSBlDkO1QfkdROn81/qGndbK
	 4h7laWzqttuPy18Qlxg5TDh7Gqw0MJtwwke2fois97uapn41h4KVVkYrr9Xipppzd6VQt
	 UFgiMO+ZN0In3FsF/NkseK85u6pRNBrFa+uCiTQ1Ve0jRIPPAcPPs+kI51ehEZunSlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lKgaHFL1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ggMfoKD7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42718606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42718606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lKgaHFL1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ggMfoKD7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3fBV02898588
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:13:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ANl/x++uK4KjRQMaDcubp2sv3wuyQzDUSeQ8wj1cYZQ=; b=lKgaHFL1nk+NKkW5
	DbEhP41oofvZibBIph1docMowWBvBRLDshaSYO1Cu0EiZ/YZzkW16+qYHbdeSkc4
	eQWGGPX7fzRBJzjgKoItx0w+9z4U3Omp3OBXXRxmb9Fk/6GunPIO+p5KR319Ilxj
	4BrFs5cXJkm7Qx8ZdZ/vvXtxA23WkoircKnZ53RyxCliUptQmYkeUeH+slzmhB8U
	x+7X0LIN9Se/MiQziv5q62o5GxEXQuS0fl5hpOeUObceuUlSTSXEF7F22kJf19Tc
	++8p9Qx1Ho/baKRNOfpMF4E244pV9/IYU35gXifretis1rCUSvYxSSYCt7HmHaMS
	xS6aJA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqv9m1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:13:47 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso4922725eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797221627; x=1797826427; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANl/x++uK4KjRQMaDcubp2sv3wuyQzDUSeQ8wj1cYZQ=;
        b=ggMfoKD7RwvQO4FcVMO9AusNZ2a2JFtbQPX3zsrRiIcyoqHKIIuJF1FMC6XNNuRQhC
         zX58UfLVRGM756IvXApOS0Ev2UdSPqS3JbkVPvcAPeZ138NGv0BrN+uQ/git9yRyLzIB
         8jbpbzxle12wnuSMEB2qcSLlqfF+lvVpVBZFHTH8WOhGqaIPvc83xt3KLZl1wp0p0t+p
         x5z69b8Y39QbWB9NL5CEg/ecmVmYgYn7C9FD2wCdHpXcnGfdgOSDgclXxiNXJmuMeIph
         lGzi0d1C8h8sijnPAhirvtzrWZGk9fri9rX6hQdnx9E99ze5wlrTNxHvwDCwTOH+U7tC
         WujQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221627; x=1797826427;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ANl/x++uK4KjRQMaDcubp2sv3wuyQzDUSeQ8wj1cYZQ=;
        b=agwLWcRST5UFgAGXyrxhCTL9s28tx540Tq6SVxdtS+9BHXY53zq31gdLCjPZKO1RoF
         s+HboCe68F47kSJsZ6+y897z4W1LK1s/2EpuuyqMU5ECjiq5/IqOPkE+Dz3h+ibdk/CG
         a7R9md0gpMwKX5YBlfc+DmROjD369dEU86BB7gKmXm9IXQ/jPQGnpkhrCUouZd21gOHx
         gWjAvt/ipR2VoPMikzPetVqi44XYOqHTw4rWaAOe67CUQo8IxU4G3osPPOradcnh92qR
         lqxxOjXOShsYxRhPQ1MQTXXHzdtLeqSblz4mAxofcdU3j5A017DA1fuqoR3rgAnv4Ims
         cvEA==
X-Forwarded-Encrypted: i=1; AL+hErEjuYorvHdE+Rg+c9dikFTIwiPY3CA4woZttKIk89ivvWbIY66eJ8pv83Uu6r5fWqOdozwYr4hRLmTK1Y4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EEUVqRdwxuHdG/TxxdRl+9rszLJ+RXz6YeDLp2LcQb2eh8aZ9
	y0hvsUie6HQ74xkIDBN49wOOR5zKpeNcIXSKN4Nnqn+4Bp3IfhRDuGLPuq1WF4mePUxEsjl689C
	gy02tf0YxF2hLQoosCFfkzIMjYIUvovxRTaAm3vvIpZ+QdGEKnrEzjoV0+59bb//SpG8=
X-Gm-Gg: AZFdTZfZ0h4enA+0WbrrjwCbmhWOamo4wIiW55nomUbRD2P5GjXhK8SHpnHaJPBGL02
	BZecWAhmUccII11BEGQyKKCwaWHJqR+5p7M3dEghub6Gh8KpSse/eo2/hzL5XJimDatBomUhgYE
	fAqAcQuaX+VTlDqAaM7f6mkfbjhlDG67zS0nfklU/43bCf+CNrs9lfvVTYtiw7vW11+5217pXKq
	tDEe8qWVNFx0wC8BOiYcgPWXLtBAzG2ztgICuqhrQkeivMRAbnU76LxawuhmjbbZ+zZwHmP5wwi
	XgBZAM8aFqzWuut+/zCc3G1Dm6hpPYBID5X+Gj7UZDYbjCd22OAuj7sWIO/PmMlS1pJG6b2hQuB
	1gwaWpZTE6e2aVRTIphWOCOMoL78XucF/m4IFm2BtAlO9EGkRDzUddq196gBcRYO0AB51+BrlGk
	5L2phG5febO212yoBF11kV37muOw==
X-Received: by 2002:a05:701b:2415:b0:184:992:c9ec with SMTP id a92af1059eb24-1b621bde548mr3927515c88.38.1797221626552;
        Sun, 13 Dec 2026 20:13:46 -0800 (PST)
X-Received: by 2002:a05:701b:2415:b0:184:992:c9ec with SMTP id a92af1059eb24-1b621bde548mr3927500c88.38.1797221625981;
        Sun, 13 Dec 2026 20:13:45 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622146e01sm19741811c88.9.2026.12.13.20.13.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:13:45 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 20:13:37 -0800
Subject: [PATCH v4 4/4] soc: qcom: pmic_glink_gio: Create RTC consumer once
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
Message-Id: <20261213-gio-framework-rtc-driver-2026-10-12-v4-4-0de36b8ff895@oss.qualcomm.com>
References: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
In-Reply-To: <20261213-gio-framework-rtc-driver-2026-10-12-v4-0-0de36b8ff895@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797221620; l=3991;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=r2mRfFnyf2Dif7zWqJ5XLODpPT5XsmC19eO8cysmhUc=;
 b=B+LuxepXo7aWPIcnsOWFkxf3Rgo00BZ2v7wZ97A9lpFsCkel5oJI7wvbTY69iZeZ3qlgioISP
 AtsChEqy7AxBLXrHEtntmFqERR5Y82S1S1bPp6GI4zaEVwdvSl7agUV
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-GUID: 7-Dbqlj_GRHtqth7Wv7PGKiHhMrwUyXU
X-Proofpoint-ORIG-GUID: 7-Dbqlj_GRHtqth7Wv7PGKiHhMrwUyXU
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1f6cfb cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=UtWU2CFeWAXV7vn0gRIA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAxNiBTYWx0ZWRfX3VVEek5xaOdS
 miGbW9DxhIwzsso3fTai9mmqCJAal/knbdVHvdLQT5LopvB09QF07VdPbdikKC3p8JMyR05qPtL
 Izk+XdqLy7FeNXj5Jq+ew3VPE/vV340=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAxNiBTYWx0ZWRfXwd49RlB821Xr
 ghyMjZStC/BbCFEQ8NS8zO4Mk5PLZlAgsgfwZm+55N/lhRyC0nOpKaLQ4j2ykCH0+Z0n2EhR5Pu
 WXSWOGrSW958ELGfOwqQ1+n0SOFB53kzjDMojYLWFMqpEmTNikFVSflXtjN+xqiIwu3Hr34xaxv
 EV5jP7U0jOlwSJvbzCTEl6h9+rSN/jK4XKXmSmClR5tHNSx0WyK7DFJhnRVljF274vK0WLtnEw9
 S/b93/SshHEUDh/ry2SkYULPu4DHyTv1LN0C5g1naj2nhJ8GIpow7RyS/wFcMLxGWuxrRjc8gUe
 nbdRm1LoT8j0xE8/W15RLCpRqrsSmnYptWMrii2My0Q+UXLMtZP98j8HeBOKgufHOR6TLLrPQTe
 Dnyojl51JL40A3WGdGiJeP9nhzw3zlkH/fJ8juD5597l/gatbDG9bpHIbMo9cDj6nwwEadrjJga
 v5mLQlC4gss0Cr5ewJA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140016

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
 drivers/soc/qcom/pmic_glink_gio.c | 43 ++++++++++++++++++++++++++++++---------
 1 file changed, 33 insertions(+), 10 deletions(-)

diff --git a/drivers/soc/qcom/pmic_glink_gio.c b/drivers/soc/qcom/pmic_glink_gio.c
index ccc0b9a54ca2..d6433af6e909 100644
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
@@ -310,12 +314,28 @@ static void pmic_glink_gio_init_work(struct work_struct *work)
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
@@ -457,6 +477,7 @@ static int pmic_glink_gio_probe(struct auxiliary_device *adev,
 		return -ENOMEM;
 
 	pgio->dev = dev;
+	mutex_init(&pgio->consumer_lock);
 	spin_lock_init(&pgio->lock);
 	init_completion(&pgio->ack);
 	INIT_WORK(&pgio->init_work, pmic_glink_gio_init_work);
@@ -490,14 +511,16 @@ static void pmic_glink_gio_remove(struct auxiliary_device *adev)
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

