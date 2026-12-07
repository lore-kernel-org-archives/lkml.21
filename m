Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657531;
	b=dH83jQptpXZbwoEIN2mTOHVHQfl20ryM8dISidYfi8UiSlnubqWc2JhgNJOq52lXTaKI
	 +XleijO+JcOnMR5Bdx7E7rseb99vVY2RVvD8AcaNnxts0WEvfiVIN+dPG3THpsQQe1jm1
	 7ivjFPovZbXcca7mjUpBr4tHXF3vgpPnuGsl6LoQf9b3RWIxedSUO7gN4z8PuDgcPS8GI
	 SB8UxSmB/GdB6sjpU2kVN1Q8kxVfuXgKOqB4GQway9Lfkrc6/kZwEssEcZmH1sHkbXk+y
	 QduYEIUJITkVorrhhTB1c63jqPBAc7Tj+QWcV3Xjw7g9I9cAJjHXg1OWOXLvr0Q60sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657531;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9/XA+MNautfJuai2Ns2ysVADIKlGhPRfAcr5sUnJ8T4=;
	b=QaKlA0Ea+ppkwyjoQetDOPrySQabrwQxZI/yxcO+6NGdV5ixEJwfO4xGOu+8xFXRn0Cf
	 iL8v62UEk2H4/uBPEB4VvFmW7HIwWM1OVWTwmJ7XgAr8gqJyzTGAmhigmy4tPvLo9yVzI
	 VSlqAFI5J0DuF9z+VmI7HAeJMINxpUAWvNNGRPxijs6LPQfaLUxnl1X3BkD3a5pB4LcTK
	 K9yvc1wTOoJtbSRQXgEqSwJqemiqra8YmAWqfJ9SRTlVWnYaygLH1YSj7dqVh3JKcUIbf
	 DDQqHSrzbp81/2mHrXQM7sDbh53inVhUTzlt4WrX8eHB51E3DeRdCdodF+HtTiaYV3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1LbzWud;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EUi4P/Kp";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC065606A684
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC065606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1LbzWud;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EUi4P/Kp
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVTqU2202885
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 15:32:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/XA+MNautfJuai2Ns2ysVADIKlGhPRfAcr5sUnJ8T4=; b=H1LbzWud3RcCVKOT
	Tw+vzyN6qAzGV8oX8ud8RGNitI5/Ney7akku9nP5IFZT0F6e49ydHrvNGwLEuC/b
	dpg6osOxMmYflIc00cp7dHpeo9BDLhh1NDbP01bvLNGM7IrySO0VjSpcDWbyvxAj
	fHTAeQCzDHJREs684g5SaLOGBj1HNQQjSfYP/PZaMaS1G3jwTlfZN8R5zsbx1D/9
	pE9XpKfrJZw8IoS6KGTUo2g3q/s1aGD53joUU6LfFrFMGvBaqRdp+tjDyvg7E8J4
	q6fPwu1Aa5L9R2FXTK6kL1guvuTZOl/4NKW42RHt62lhqoISDXfgRcmBAtQKFRcd
	ss3bLg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsh7uq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:32:10 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94960131b4eso660877385a.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657529; x=1797262329; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/XA+MNautfJuai2Ns2ysVADIKlGhPRfAcr5sUnJ8T4=;
        b=EUi4P/Kp1xUTIm5mtd3JsjwkZlxQud+ueOO7Qs0Bng5ANWXHmUr+eFivaiK34juZIk
         X2cHiFowr317LhjndhZNxJSApZFDXDI94Zx8aK8owMz5PeV8FfCE2O6+xEiYZlSFPgq6
         eq+cgM/uM/f1VlBp3CZYuxUWtVWJZSAI+Irpk22UW4r5tO3o0micGvHiOkt1TOo8p/lt
         4zdOSIgVizSdBYeT890aYx0mNGXrIG89Gh39zxPJ52s+q9U2htvr0yJ/Ka6XR1Rlufsy
         6mOdUKA3Ktgoe2RhIlfMVFfC3QlbYarl7szU8GOHu7es/r7EdvElVYKkz+XmYtvlwXEp
         1MgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657529; x=1797262329;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/XA+MNautfJuai2Ns2ysVADIKlGhPRfAcr5sUnJ8T4=;
        b=dGcU4a8PLIBrsSU6cURjhdoW8oYCukoiXFzEGpwl1NwwClq1drBudiq8UQcPnWRuoH
         8kwjOvwlmFDplwna8ky5qYdn5pGj/hlNQHWolpWRP8KhrL0k7iDIh/NIZ+19Y4Cs7fT2
         Pw6SwuipVT61G6/NRKCWKZ/fiQbcxv+Cd01YoXUggdMgmSmJYXoK92nOuYZA24+1ElH1
         wxFH+s64em6pZBXimaRF2A58qKatimw1eTikelL6mVMimBuTSqavLfRHOGP9TvLtRvSX
         S1FLDC/N98vcySbeDxTgAGdkWdosyCWEFzzHCD7D6LSExLcQ1HctjWK3TuQKroXZhnr4
         fXww==
X-Forwarded-Encrypted: i=1; AL+hErFau7U5tSA1hBFvvZfz3yvu6pQJGporsGBxSIcgHDC95sc/Brkt1v6B6x5pkRfgpgMNvm/UAuev2X4Kcw0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dJIWlZkhVxVv7ZDBdZxjZ/X2jNqM240LtrgLf56gGd3QapAPp
	9epkSldTTPqkRMVylAsEDCqrqGownnC7VL5Kcr7Ak3sMNSletBcGvLCajPnnTH7Vz8SbUfdlitB
	fOBm3efiLIFTINbqboTk+dhp37u45jgqczMzQ/R4/Q0b5K15b4G1U5woXfR3oEjAIMtk=
X-Gm-Gg: AZFdTZcTqWQ5RmYmbqmL2vWv+aSj70Ep1pLqzXZS+bYiIfiLukME07Rpvv+GsfzYPRw
	PUiWFnBONaCH9RgGY9uXm19h0TxrLuqbtdoqbyHKHKqMM0QZPc/2Zu/550/ULqcFC++hCvFbL77
	D6S7VCpI4G/7gs1xm8Tpg2opcyY2g1iUI7mSF6RJ6ipWMXYONeqJ9nTyd7sFbFgHLd742oRWl81
	nhTzYAoZ3Gm0zPUiG7J9sqxSgRaWvpM6iHD0mBHnSii5ry2ueIpz+iWh7XGtTLX9gR7SgnvCaUa
	osNaWgaqm5nTxNKhOcK4/n/ZxRLjZCjuQqy4eSu0dEuOx6Hkm9uP6/U3Cm0Mc7yhlgKHDWPizmq
	PfV5cC+KsBIuOTwEvJBxWpv2W2XrTI2mO+oGM+Ecdem7UnwlpSfF5nM9CtAgqQiHMkknNjMXd23
	FnKDvEi4Qbpzu2N3HV2DVg3leV7/bg+m1/g46HrP3EMakEWeRa+2CLfmM9EBF2qn6SdJaULHtqq
	kRqYgmUQU2jF+UfAXuP6q7MpkAv
X-Received: by 2002:a05:620a:1a19:b0:93e:5060:f929 with SMTP id af79cd13be357-94a8279b6c9mr1668412685a.19.1796657529056;
        Mon, 07 Dec 2026 07:32:09 -0800 (PST)
X-Received: by 2002:a05:620a:1a19:b0:93e:5060:f929 with SMTP id af79cd13be357-94a8279b6c9mr1668406485a.19.1796657528533;
        Mon, 07 Dec 2026 07:32:08 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:07 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:04 +0100
Subject: [PATCH v7 2/7] i2c: qcom-cci: Handle and report queue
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
Message-Id: <20261207-cci-imp-v7-2-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX+AWGMBmYwpD8
 8FXm179oowvMtfw7CqoUqR3tS/qEcGLuiBA+UBUJGRndVO0Y04AWLLpBs+Hc42DNa6gqPDms19D
 4wqtrYn7rE9439LDkiAYGZqDzAvLYJw=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16d17a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=evMMxQzpuMoYWPS4nqgA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: 2bqHlh8_gsdXnkaIveWajgBDVg7j-aJa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX+KIl9NeLTza/
 oVQXXTP0oL+M+YvXE/+QJyk0JReB937XubT/EEB/oe0w8lq5/kAIutYVvGwDh2WuknDRhiQTKHW
 iVdRgTcsXL0Mv4efDb5c95QadOq3WBSZEJjsewfJPWeM250+7Moa0B241If0wtjCX7FHRbpc3BL
 nA/kyON+jT+YTmqVQ5eTiN9d8BsAcjXFe4/twRTI5zn/q2N3avLS8le11hkYRgr50Gc6FxV6dfv
 90R3E5Zb44txadftE4G59Og4rj/BmSZlSeQoEyKTkDE/uCyJK1zc52fiQh/TMKiRZWoxYs4G0zS
 1BLEE+Y666oI3HL4o4AuFZ+w4II2WbjbDEL36ijvAslP+D+n6yyTrfOzpzo+A+joQqFzaQcSLpp
 AD/ArbZcXC3G2QwO0P3TcU7YJG8r70xzsNiP0i0aMMqUJqPtQJdFQsdLmad6ksXw86lRRRDITDL
 SbkcpDR+8n6YIakt7LA==
X-Proofpoint-GUID: 2bqHlh8_gsdXnkaIveWajgBDVg7j-aJa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

CCI_IRQ_STATUS_0_I2C_Mx_ERROR aggregates the per-queue overflow and
underflow bits together with NACK_ERR. Only NACK_ERR was decoded, the
remaining bits were reported as a generic -EIO and halted the queue,
with no way to tell a FIFO overflow from an underflow in the logs.

Decode the individual overflow/underflow bits for each queue and
report them with dev_warn_ratelimited() as such errors are not
expected in normal operation, and pick the status code in a single
assignment rather than overwriting -EIO with -ENXIO.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 991744ab5ae766f8a311979c2dee07698c3f6451..80171fc128cb84ca00076d33a0317ea3ab12dc76 100644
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

