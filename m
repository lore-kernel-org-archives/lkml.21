Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906031;
	b=Lw4bl/nw1voDZYEjEgIt+YzVS8mdhyCk09+mAhE5yQGK9CoGdvuOT5L30Y+uoBCk/WYy
	 owWmQLGByxnBiHUYNLq5lDdH/M3R5gTDMQkRiv80gIHPJw2QT35uVZkXbxvQEPl5cK+82
	 OaP6drBFxml2EfxXKAgOdlRB0qZrdapZ2y8NyW1BQTW6QaQ672P81BeuIvau9jm9xLlpp
	 EM1PTc3QsKyAGxJwQZBVAaNSXBy3nIY1UMXj+KbOCRrnz23KpVzLqGTyOfCPNEjFVeUqt
	 7bgi8RAMwb5YwJMnfQt8Hdphgb+5TSZfBykgPHDq9S7kmKN08bXu/OBe3tdv9Aj4Edg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
	b=5JixoQIJawc4t+yvT/KQFk1wPbjHFPS2sNPZJfNdDlCwqqJWE2vFWDb1aecm7SDq7KTw
	 RexFnJJP7J02+qG7qto7N9PRublT02V5K1l0SxJk4lTdlhgVqwDGNNwipauFckg594Ylf
	 Vq39BqH7keiOsaerGGEmTDp/ArdnGSQAsNX+Gu9JP5YrzHgDoGVfPKNhQA2D0b6pODqt4
	 m24uXcSRLVcNuHNZUG1jSaz+TBVDKG5Es48eRaBK4zAsfFXnhyTP9cVCRvO0d0mTOXebz
	 ukZ2Boxi6HxgS3N3FkZ56R64hIlrsHMAKQXlAhOPI6PyvVmjnxMP8GsnNLyZ01S21qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NI/X1rbk";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzCtPTKq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7AE606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD7AE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NI/X1rbk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzCtPTKq
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9oIV83562717
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=; b=NI/X1rbk2apWdChh
	eKXudKq7Sucie9F8wm9gwF52bveGVGUbBBSK/aKuE6s+LGSAb74CpjzpUDlrWn4Y
	L5jJso7l2SvdBAsup+EH0zQytaHhijdtmYBHuWb2oBaGYpxwVQkWRjjVbYP02cPN
	fouSVl9fyaXULF6m/XYTBuf3Ew25s1SC6LyKyBMtNmCeRncmg1SVHwDrGtyghpJy
	+0DwwI2l08Z0lXkTuGJdSOvE6TB7PpVJYfhHrjofowSXtTvGGQDHOL1Rt8aA+PfP
	iaitRVK192KgYh/bkM1w9OJ/afAT92YD6ax7RCuYBxvvt5xjiVKbD/9Kwz2Kuq00
	xsyCvA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpub4m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:50 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99089f9591aso429910241.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:33:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906029; x=1797510829; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
        b=hzCtPTKqlRavlQeGf54O0tgVqb3KGEtMXztmeDe9Tu1cm7UBbf3cN9hmd51NJ8rQAy
         KoJMlH+zXnA39UDTSEaYyKeqQrkRvu8NF3BF97NppmpXloFDKC8EUA+LqHjC/GbRP2C9
         zEsSComQwgPxqmyxWR4MeGtmnuw6HnAVIWl9gjBZR5MOwF2VrnspX0ak1yB2JY4Ayzxm
         lMNRjp7JYfRXKPOQrTA3XbC5WTQtbDvzh8Ny5Nypj/Wqrn4e5Gj6k4YRsSpKdRL0OhMi
         ixW7VDJarAP1n74F7ZVbEGWLCHK3AOBpYLdJDvZi92MP/J8q0FgnFKtj7l4DB0R6tSRf
         XpWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906029; x=1797510829;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PNE7UeFD3CZT2HYsECuluNDjft8DjsFlTkIlEltoOEg=;
        b=NxEl9HXIClJBEFbvppsp+RiLfCSaYxtPPTwLNRWqo+MlprX/vUHaKbXfiD4587ssgP
         gQLeV+4KBuJVr6DhNknSp+LfX5MJA1onwowMk7DkCQyL22crO4rqCIJNgNMe+LEZhd1Q
         oQkzE3ssJw1PVmoFJMkmnXw7YoIrRDWlnOrHW/+yoeftmtC6rIP2pOyMqMvK1/bMc6xu
         M1vptU3IMQCQ/d+C2utIMan/i1ZNMd1jDjWzSFItudd3IXSTDFG9gmLUpDibKPt51DX9
         67NNfk/r2y71H3Zo0Oh3AvnCOYRSsYaxYvVGNqMGBXUpIpvD7dRr0ROd5HoWxqTyd/Aq
         qR8w==
X-Forwarded-Encrypted: i=1; AL+hErGA7jR4j6+BFWSUzjN+ICwzinTk6K6I1myhaHps20Aw/mEHb9jUrOaJwrK6EWTSdCbfONuD6lU+RmX1UWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNhgkEYdPc4s7YTmJeJUsmN1iR5ZiN/bJLRIwC6TXIsE/+amvS
	DCOALgvuLvcL6fntKKST2ELPYbRLZSaKb3wiJ+nPdPp9HHqw+qXy26RxBxq3PVbagRATiwo0iDw
	Pztnc9tT2gYOltOlEIy7LoyYCnH8gAJoGvmkx6Y96o+JzEoecHraQl39TJNhfGeoXGMs=
X-Gm-Gg: AZFdTZf23PUdOFh+WM4bJTGCkfGDcnm0hKe+ZH6SlhCjRCUFwItAbzVP4oIgBtbf+3s
	xeLLRT1u36p6PLsQan9YXYOhMEpDbYDnkylE+r1m0OOz7NHUjuxvclL23SoOja4wR969B7IFuZn
	ZUEiSunHGP5zcnbzKwjcG7xveTQQBRI0qugTUOh8loAChcQHph5KOq79ve8/BAFlrwjXkpzwKp1
	XAV9tm37xY/As4a5ks0Kya/VXWoiOecqFX6p8xg5ROklPQQhzCqcy81P2eYoGluBw+6DQ2c521k
	nsc5M1utCOxwhbyMOws0CoRg47nL5D1EikhiMmQihsRsfKMxltYdLHGDnvLwblWNV6ZrCEnnOC+
	CpuP96sInLHxkXCjbnYlR+zyd4OzMEAbAfCpqigne1ck3EueQCoyixE5v/fVvzN8Dpu8S+mW8gk
	hDeeA27frQW6O/ESJSbICPdDmNbIoQBtmW2HajQc1orSnkdS5uoN+U+H71DAmDvtpF5y1CfWtHO
	zp3DxcMcVjw4pUOZBbLCR5a2o7R
X-Received: by 2002:a05:6102:1610:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7db48f2b86fmr3080016137.16.1796906029010;
        Thu, 10 Dec 2026 04:33:49 -0800 (PST)
X-Received: by 2002:a05:6102:1610:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7db48f2b86fmr3079985137.16.1796906028457;
        Thu, 10 Dec 2026 04:33:48 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:47 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:43 +0100
Subject: [PATCH v9 3/7] i2c: qcom-cci: Handle and report queue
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
Message-Id: <20261210-cci-imp-v9-3-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXzoGFX166Tbwa
 zzOMG8ozA3CeTYB6kOZK4c/VK/0uz6CQAL3v4jJhPKB4I8G7gcHu/NyNlbsPWwJZSxvcTU7Pa92
 cGsyjrCvJ/t+6mtgtKK23arSvc2oY1g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXzghC0zcpg9zx
 3MJ6TLwOTRCGjp4ThjRrii66Otlg/aZ7wBWIBfnSOcRV871GbfVDLDRi1yR5nvnVHCUDfsLq8QF
 018WoNYgmByr3fLo0GZhJ6y//0Wg482az/YxAassUiT1qm9e10730uV3IZS8VjO90irdEQEFNrO
 F3/9wT+WtQI1W2+FSsl+Zr95XAnZWnRhnv35nmFMzidrSDdrJqY+EXtD+B5MToCCXQAB89zi/1O
 k0RwiYBIHz5DysGa7cXhfS02NOQDLuShUfD40oKEdcZHg6+8zWeRtGNPbxXXrmGIyhdOBQcuUtu
 klHv8/3Qovy4S56KbxrCvetRiJE8ueoJPFtip50rN4jVzJ+b7fPepjwfIKUBiLQK+EERslyPSd6
 1zopBUbae2ciP1VOH74K/kFWwtGYJr5pVcxVoWfXbmdM6y5IuIYjwY92YzRnKaYFUZuxCu4GYPU
 r+BzQ1iCTkSQ/jv/4QA==
X-Proofpoint-ORIG-GUID: 5j3SDeXmGec3-tIPg8PgeU3EG59ImNpd
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a9c2e cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=evMMxQzpuMoYWPS4nqgA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: 5j3SDeXmGec3-tIPg8PgeU3EG59ImNpd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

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

