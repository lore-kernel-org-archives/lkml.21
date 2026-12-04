Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379589;
	b=oGqnZ2/ZEvroqvYlhTssfMEZLh1tJn27hP7m2d/WbRfa2/tg3shAOne0QAjnVvoxybzf
	 yG3dDbdv66UooPCzv6fI6NbzQcd7srMfLpMC7ZLvRmA/wlUPbZmkgAg2qLFQxxIqB7IOS
	 NZhu3gwX7Mzlp5VzRAhYDgeoojwPJ6dhMWm5zI3wSsa1BUvhF4uc/+nOLkAon2QWYWh0b
	 xf+pp8NZvXXp3q6W2zeNpnCIREs2W63z87hOtDRWqTkUsAKx9SsM99p6IrY+RTBdde0MA
	 saE91ObAsVLJouXg1zqdBCqucntVs60G5aZgwS8URIBVj1HIvLyjUP33bPD3j7WC6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=o/4lqmwuGDYpoikrNpuj96kUDxw4rAsGw5KyfbM1Oss=;
	b=pl5un9npg4wrayabYZAaxF1ZeX4A1RuT1zAjUAVW/gEeA1hXDk7EDSdjCBfZgRaWOK5P
	 i3gswJ1SP4nlbiAffQLt/FQ7j3PYFUr00GVCXHSXRFMNE84V0D3UEigQzQq1wFL7D88kL
	 liBz/v6ymRSsU6lhjTMSh6+oStgXIRRPqlRSw+TXakIqGT8QhGiGvS2Qf4dYMUH02mlro
	 0bquoAsUdcpDkzulhLdKRSznl+xn0WRVjhvE4d7vpGOeG7lRHeMCRvpzIorR+TsTfrKJM
	 w3I+3iGYOwicK2T8XG0mte38JaeOrTEMOjn350MzPF0I4Uvnk2pe7f4zHbLKthdg+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mmBMZpF+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0HCzCK1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D8D606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D8D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mmBMZpF+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0HCzCK1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45K3Fn1546918
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 10:19:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o/4lqmwuGDYpoikrNpuj96kUDxw4rAsGw5KyfbM1Oss=; b=mmBMZpF+0GFKkOpI
	7gM6szMjw7PkG1yUfSQE6dYehhckV26S4LYXZJ2UiA9JxQL5Yrjai5341lfPwAPZ
	TYM8leMmcywnmotLKUxV6F3ZOSytOEN7gKgIxrzBKXAlX31J/CFc7o15vHHljXPd
	7Ay4H5AUKlLl4arf3vO3Lm1qYzvYZhQkDgV4IZ215O3VGvHcwASzJ3J0QVs280Dq
	ttlvEt8fv9nOk7S71/i2OUSFce7gdZnL7mw0ngypXXo7IU4m3g9RcUHKsSVszme1
	RqPWjW4/4lG20HosPYVh5h5Qm+LuuWoklmd4BEroho8tYspcwVZnC9JVjIfmBA1p
	yMt3Vw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ngwbm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:19:46 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so140436485a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796379586; x=1796984386; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o/4lqmwuGDYpoikrNpuj96kUDxw4rAsGw5KyfbM1Oss=;
        b=d0HCzCK1LorMrf/knSEXZzH1YJHhU+7ezA9khMSO1Tszq93vlp6mmNhZYDI1/hQV57
         9cF5m43al1V1UrEZUPxqLNpZbTGWZj/TGi16GCUGqY/PsXCtzfYDodceukD9Xz1w5Nj3
         gbZyDSlYJjXangc0ut4lxf5tLc6iL+NsZcQpO2q+r908yxOSPx+CfChH952CKP7ZJv5U
         MVGmIBIT/DlsT05DTU8VrvQiKRsLN0Ud5poAuu0lply1b3FQ6vvbjQ1kLJXzvfXd3qph
         fry9/XYAkDjq767oiPgN14R2MYA5aRqaZvffc7ItZaOq4k1o5yuu53RaxoIaR/JtAmt2
         R71A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379586; x=1796984386;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/4lqmwuGDYpoikrNpuj96kUDxw4rAsGw5KyfbM1Oss=;
        b=OdQDIeFbScXNM3CjDW0mHc884T6jWSvx7ZtXa2PXj4UCke6m3Bt6hBtqT9PWxijDeb
         ZZj5VuZkH0CLAPA7zAFpHyXZAvpnFUAFo4tC3Taer/0I/orUik/Ci4efXVsOhClYHetV
         yNw5C+F7eCTe3lPQ6hrXOVBmVs1CkbVm5QSkAffBIE8Pt+/DyiyG8w21X4iPgpyt0/Zn
         EbXP2Xl29EXe+eYaNBfE6WRDdDhUdTwCGeXAH8wbSlYq06zrl1ro9V51R0dh4z2qH8kP
         GJO1rtC4fJ/06R0q+1ksvygwW+quv1fMoVxMd8Dq/AafiMw5h6+ENqYr3EjDtFe+c86z
         NGYw==
X-Forwarded-Encrypted: i=1; AL+hErE8inmhOWasRR7FI/s3KlxrBHGMFpIai4rqoChg/NhTD3b/TRuU/0gmqxyIkMcMz+6jqPZQECdtVQxg3to=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TJ3/VkYVmdCf/3eklT/QGRWPqHd2Zw+XRzMVQeQnmc9BL63OW
	mVVAktEYCy+SiBRRJzs7rCd6mbdD6g70gLYE5bKNuLRlzALIa0X7Yn83DfXHyQb82iLEBSDEr/O
	nXWI/X/kWSrcN+rS+6ssOIDOUDRjjTosFMOj+pTOlmpQk9NRyyNizkQB0Bo3U9T8TPcg=
X-Gm-Gg: AZFdTZePWergYgO30OmMZifVvuhOo8DcbDCG5VeZEfSk0RtWr+sMrQAPxJGCs3+Aolx
	t71wJaDNBkciRte/1+pNm0fWc41krZHJ/X5dsU9E5FJMDn9pr80kK9K3vpHAxjxosT6KgjWBz/P
	7ziUrCUQsasynEzDbE1YiYUamPKpO02H0ePx7LTVwrGpH8Fbclb5m1+fDZdiu6nVfXKfnq8bQOa
	Cpch49nsgjoRkByNjwfcw+hRgkY3G5sb6E3lLShqcpaqNjLj9lcSoEFJJWTpRr3T/xJbbBKjCSz
	q8DGsRtFMwzOSanROr5E/d6VX9T7ljWALPIP81s0ZXplia689yZpks4fuyyPqPPpA2hbA4aZo+I
	EYie5AWdCtX7bp9EmATXlBukS0ZOgJbO6l7ZzQPZqLb+7gvuUCA7kKMFo/ANsQTrOLkV2IWAPCU
	89ZLm6oir69YLnz3MqM0uRNRX3TlhFCDJ5WLVtXMiOnspLO5Wi0t+KyeFVlL/OncEQiPxCxAaWx
	N5dWalo8nhiGbaV7Nq/LNvBPZdC
X-Received: by 2002:a05:620a:1721:b0:949:6f45:8244 with SMTP id af79cd13be357-94a72353fbbmr761869285a.40.1796379586307;
        Fri, 04 Dec 2026 02:19:46 -0800 (PST)
X-Received: by 2002:a05:620a:1721:b0:949:6f45:8244 with SMTP id af79cd13be357-94a72353fbbmr761868185a.40.1796379585851;
        Fri, 04 Dec 2026 02:19:45 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm48049005e9.8.2026.12.04.02.19.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:19:45 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:19:41 +0100
Subject: [PATCH v6 2/7] i2c: qcom-cci: Handle and report queue
 overflow/underflow interrupts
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
Message-Id: <20261204-cci-imp-v6-2-bed67559c66a@oss.qualcomm.com>
References: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
In-Reply-To: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: EnadSW3ZZL_ygaX9XuSV1NpbZIcuGoxT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX4yANm5IICXHg
 1HNFHs4sH7TpnQYjM7cgHOKeB7R1ICUxzJCNxc9P/IaW6klwTp+mb9o7uJRG25nDR5iIiNFSsi5
 r/mf1ZbNeb4NVJxbGeFcm5b6nanbePc=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b1293c2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=L19FZshse16xndK5FkAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX1JCEaR0zLhU0
 8hmpVyQbjnEbIOPpEBpVv5jGtb4/4UuckzjOcI8k1DGg1YNa6UkFiMj8Uj+tzgu864bQuW7P7Ts
 u4nmGkGLWAYs/9OYA1TGce1Ib9yMYitv94txf2knmQmb0IZOgDX1Ab1hGXtOql6lwjUcpPnjYVh
 fXQooi516MdukUzgOcVSZ63dCiuBNb3x9Z2E2PK5Hdqp0LRlK8yUtMf6GAFHLRFCfzCyhPazbqA
 qMMwN6nvZuwb7ItnkLhMeJ0dVsWZCdLW6DRuTi0/BBqzM1hGmpNsPyXBLdvTlnNDhGQjy5ouB4Z
 ZZ/JnFuIA8l83vrXeQfJ19rZRWH/p7faOwiqenNFinU026LZNqmO8kSoz8hjBSFw8nPZliH/hIU
 eOLTsVUuz9Vme5+OEiC5j4+uKcb3nCNQmblyeizAYL7Jg6EQQE+xrkA4vOV7EzDNiWFZ2tomVkl
 fD+KTYdPQoh9kOsXB3Q==
X-Proofpoint-GUID: EnadSW3ZZL_ygaX9XuSV1NpbZIcuGoxT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040040

CCI_IRQ_STATUS_0_I2C_Mx_ERROR aggregates the per-queue overflow and
underflow bits together with NACK_ERR, and all of them were
handled the same way: report -EIO and halt the queue. There was no
way to tell a NACK apart from a FIFO overflow/underflow in the logs.

Decode the individual overflow/underflow bits for each queue and
report them with dev_warn_ratelimited() as such errors are not
expected in normal operation.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 991744ab5ae766f8a311979c2dee07698c3f6451..f138ddb91e4d9e8f863865e7ad551e8e3c45d1b0 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -55,10 +55,18 @@
 #define CCI_IRQ_STATUS_0			0xc0c
 #define CCI_IRQ_STATUS_0_I2C_M0_RD_DONE		BIT(0)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT	BIT(4)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW	BIT(5)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW	BIT(6)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_REPORT	BIT(8)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW	BIT(9)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW	BIT(10)
 #define CCI_IRQ_STATUS_0_I2C_M1_RD_DONE		BIT(12)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT	BIT(16)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW	BIT(17)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW	BIT(18)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q1_REPORT	BIT(20)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW	BIT(21)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW	BIT(22)
 #define CCI_IRQ_STATUS_0_RST_DONE_ACK		BIT(24)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0Q1_HALT_ACK	BIT(25)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0Q1_HALT_ACK	BIT(26)
@@ -190,22 +198,40 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		writel(reset, cci->base + CCI_RESET_CMD);
 
 	if (unlikely(val & CCI_IRQ_STATUS_0_I2C_M0_ERROR)) {
+		cci->master[0].status = -EIO;
+
 		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_NACK_ERR ||
 			val & CCI_IRQ_STATUS_0_I2C_M0_Q1_NACK_ERR)
 			cci->master[0].status = -ENXIO;
-		else
-			cci->master[0].status = -EIO;
+
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}
 
 	if (unlikely(val & CCI_IRQ_STATUS_0_I2C_M1_ERROR)) {
+		cci->master[1].status = -EIO;
+
 		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_NACK_ERR ||
 			val & CCI_IRQ_STATUS_0_I2C_M1_Q1_NACK_ERR)
 			cci->master[1].status = -ENXIO;
-		else
-			cci->master[1].status = -EIO;
+
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;

-- 
2.34.1

