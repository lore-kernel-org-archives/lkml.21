Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828006;
	b=115KDQB28AVFgkijyOYTHtmY79pJMV161GeuGqLuMR8oQbn3KrhoNpmpNHt5XrCxe/Ef
	 ppxXVvC5JWU6te/HWkb94VDEvLS6JBNHDee6vLjuHcFWTBVAa2KyD1+wTkyHbcSABFIdD
	 pcas8Nvxia+f1jUKsdGa/N8cyyGFr4R9AlPcuImHc5BEpdWC2c3rAdO/yWVCTpPPoybrH
	 AczaiYKE0MVdYzuW0PTOR6TTBfk3Z9256XTdfEDvkQ7pqZZxxVg8Y2AarGy4PBd26pkIU
	 ARBYMRS9iSic2sl48nV/zfTKqBoHq+LLb7eGLnxd+X8ET3t1Wtm6fQpUivWDCzQ73Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828006;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
	b=BVdNBxd7Z9uymXQvSOgZEgXSu+iN5v6YAIZY4m2erH0lccHjIf/SYWz8L3cQbhKVI/jv
	 G121cJMYG1mxAvYomqWKckL1fdPNZUM+Xi0ya1XbvHAlvhg91xS8xr6SgRczeRwVZ8FCM
	 SSrjWsL5Tp02/r9FRfJAowIZuLUaphqOK5Ph/kUPff7CjL/QGyhiOS99QaJsnow0zYxQC
	 s9WEB/C3ll6LFfxuGCa36n9ZI2bwO9ptPHbvOkuVsjNI+28AS4hRwLqaRCnSqj+Su5tlq
	 wua3AqFu9sOtQMrywssRze0RWPHWlHtgILm+w7uInnEdAk48D0riPxjneAA83Oppi0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR8aTmNC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vpp7II3n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2658F606C3BB
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2658F606C3BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR8aTmNC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vpp7II3n
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGwp2019486
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:53:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=; b=gR8aTmNCgg2+iiPc
	IpvStBp7olvFwXcA0b/l1P6wFMLX2ROxUdwyN2EvPYFEegmhLYZOE1sizjSUpeSd
	kyS+GlVOsZpl9CvjK2LrMQJRaA8FliZGEZ1v8zHdEZnRqh+c9eNwKD1l/bbhplPe
	kwEOyYXlfidN083mQ9ZTgLtWDJqQJUC8SONpbnBJU/vZtw1F3iMGD8C2vc3mbXmH
	+Zt39oWCCxrpffvyI89CTDmyTx0Spm+jkSnodjS688b/BPfbimkv67cSH2UN/2QK
	/HHGPMMcy0FUKV+OA3NeSuvc5hYPORpvj+Lu8i6M/clj8U2CPnatekm+FWRy4X2E
	ZDFTuA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn84us-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:53:25 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5364f562140so20569611cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828004; x=1797432804; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
        b=Vpp7II3ntpJMqKINfBB+OZuboumKVyjgMKU9T8A/xwVtiApIwq/0P6mIxWZ6MnWa5g
         KqpyqPhNLhUQh3gOeIN4PiN7ylYlScbtjXhdxyBdXua4BZE66RzibbSW7E1Ff3SBpNZD
         DxHoA+WSn6+pTlufnMdwO81tKhNnC0MoEvKgHKA3XCIKdz5H8s2Z8gsXz8qPwxyW7ABG
         vXMR6RDERbhm0Jyb4MORA8erQepbnwCXLGdVDNw2h+sLRpPqYGMcaGE/JpO+lHHdE1xW
         9BXVD15aOGGDo5Ai02syFlCwBIS0O0RbpnseM3ENZW7urSIyWyrvxc4mo2sqo/vo3cvI
         b9Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828004; x=1797432804;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
        b=RyT2n+D0DAFxcxXP5MZVqf2E0SQJxPzLKFfOC8yGN3EwArSOWWmIUrpffsKT4Pj9UR
         TgEWZwjK2egEJlrdjWe97pOGOVVmqeOk39gKPSHV3M/IYTRyHncKJKfW0tqsRJI9ENYj
         iKkCzlKgqBf88FVK4AgSW1U8S1nLMvuv5Wp8lJZ0eTW6E5oQ3nc6uYbFPW0W74VQEGQ5
         DsXuhp90TPRV/sYyaxzt2nq40bxDr2gIepI7m+O+7yrsta7P76kfemNADTQXeC/0Zopw
         ejaOxbySLMKHfUm0dETfTrCX6twpdJik/Xc0sicA8TQO1qARs73nX5DAkSlNG/3pucl4
         SZxA==
X-Forwarded-Encrypted: i=1; AL+hErGn5MiUqvNwsSpimgAucTUWYl1Hkds8DiXLxrGxid7ILn2yIuJXVYcqoUHuYeA1v3FtDAt7psPg3HqFZo4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tW9gMB8onW1l401vGTRYniz1jKw4NP9mIO1CN5SJjp8GUQMLx
	iMU5VUXcWg8HornJg0S9N5O6c2A5pbWNy5v7H7gvhw1ZjxguhOatmTdNn+2wX2Mrm5LYbhwMNte
	NPJZC6hgojfu3o1J4XMgQI/bele00W8lITvVYhLYEMrE9gHZeSfcuyuk/88BxmDNvlJA=
X-Gm-Gg: AZFdTZfgwUFRz+zkOSVQFp5JDmTFA0oAPg/TQf1CK8v0Qcp58qZQDQcNbd6uSm4QUup
	V/F38kjH2qghngKAaMZpp6RwXq0kIrs9BQBiumZRpKdIYp4tj0PcNbnkn89xyGd6fQp0OWx61+a
	51Tjpds7miBn4lClX75BlAyPgptq2TG4uBTVxEtw8BHR/gMVxdrZylbRiVM7FGklg21NPA+HDq9
	nXhCv2uyrOF+oL9arh66tJ2MwXiUd770WFTr9e04TjzRQJEvE8iwI3HIlRICrxjHX/1aAKnnVln
	Gkaf8UVYAnSTsFG4T92X8H/S9H4Zp/TM95evyB9ECl84OyhAvFmrAG645jvJQ/GBEJPENEmbqGx
	4vZdOzqpJg2/rn9rnI7STWN4ntCtWVJvJgESKP/ich40d4LEV80sAmjL8UWI17ZkLN3jbXqwlgk
	GeNxRtXKvbTSNy5KYuTZAvHgJI/AfJeFlWJz1FfBaJxOKP7T3ad+cfexWzq9msUoQlRwSbQLL7R
	9UwpMlBbYO7fqLbw5gIVBJEYwhu
X-Received: by 2002:a05:622b:190:b0:55e:6ee6:d0b8 with SMTP id d75a77b69052e-55e6ee6da5bmr50845881cf.25.1796828004397;
        Wed, 09 Dec 2026 06:53:24 -0800 (PST)
X-Received: by 2002:a05:622b:190:b0:55e:6ee6:d0b8 with SMTP id d75a77b69052e-55e6ee6da5bmr50845391cf.25.1796828003799;
        Wed, 09 Dec 2026 06:53:23 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:22 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:17 +0100
Subject: [PATCH v8 3/8] i2c: qcom-cci: Handle and report queue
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
Message-Id: <20261209-cci-imp-v8-3-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: IxBvZP6vhQn0EySVTEN7W7PS56jUndhB
X-Proofpoint-ORIG-GUID: IxBvZP6vhQn0EySVTEN7W7PS56jUndhB
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b196b65 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=evMMxQzpuMoYWPS4nqgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfXyxakEY+rAB7k
 LBxXH2UscxGwAhMAj3RWadsCxR+CL+BoHmHZm9nr28biV51yDRsK4RyoCGjrC+xsU5ZEd0pMzaE
 skL/GLat6yiqrHoBhNVc6JlHZ+DVmjE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX3YqDIM7f/xcb
 CnD+dv91BGJaHqUs+1N0NpYEVlGc9cowV53iSac9EY1sz8w9USSmEwG+pRByyoMqjA3XWU29Hw+
 zvB61gizxO/t0zj2op2XquvdmAG7g+3wnxEq5pgUCH0ka3sS08nwtflOoEI+elSiq2Juf2yGJdc
 AH3wCnA6yP4yf/bN3x3I6psfGn0P9gfo68KEZSJwxwkFNKvyeTYlLzqH5mMuibBAeVkByYoZ4Uf
 RtjI8SKPS1sKwnmeFvUqRyV5nI1pvOtib5bjsySPSFqyfNl5AhKBNxOca+LjMfFZpZrmZln6lTc
 vPljNi/cMg1IKVfbH6LxMUwqr2knwOiCieqYVgnFwO2WmYyTpQFjPdAFRovadeLMToSPh1PtJYM
 8WYRY5ok6OlkoIZ5wJg5cIFmqbs55ET6gUgcnllHZWn80ILhh5TGYF8346mJ96qETdzcM0K0sNV
 dCy3d8vpjFvB5QOvg2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

CCI_IRQ_STATUS_0_I2C_Mx_ERROR aggregates the per-queue overflow and
underflow bits together with NACK_ERR. Only NACK_ERR was decoded, the
remaining bits were reported as a generic -EIO and halted the queue,
with no way to tell a FIFO overflow from an underflow in the logs.

Decode the individual overflow/underflow bits for each queue and
report them with dev_warn_ratelimited() as such errors are not
expected in normal operation.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index fa328143459f1b80678001e06f6b6d6239877581..75d8c0dc2f4136127a32a9cb73bda8cdf7dc9cc5 100644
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
@@ -196,6 +204,15 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		else
 			cci->master[0].status = -EIO;
 
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
+
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}
@@ -207,6 +224,15 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		else
 			cci->master[1].status = -EIO;
 
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
+
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}

-- 
2.34.1

