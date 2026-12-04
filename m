Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379595;
	b=T1OWU/6fTLWTIbjHmVVeaQZwrrblx9FXum/lWOgqTr0XnWqP1TGNdwuJOhiq6zcGEdmo
	 2r0avb/ksAExyzk3IDP6m7vvYYdQypibSzRS2YHc1AvgaZjKXFf1TFYtaQyS9O0eipTVq
	 wrBpcw2ga9mFQsriifNwHKHY8rsSnhFJdyCL4/fM4b/Yg2A2n30T2omwxmSk3H2D3epIs
	 +0InDu4YObe3OQt4OwX79pu/2r60Ag4pJQ0jPWv270ZsHGDARgAVKv8ctxFg32orlw4DV
	 5Hq+GIau8+Wa/qo4klBfLphegbpjl5q2GdUNkZQpCAyjVkRyHp3N0MDGWVDU1rFf/lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TDM3fT+XjDmtZ0DKJnJQb9i39qqUFy86PiwlNNlBLPc=;
	b=FzmJuH0uFpa8+ri6nZ97/IwDRmH4MNSTlE+AwoG71eQGtvURl4j+eREdZJRaJXiMq3Gh
	 52MrJz9gmHhUt8KCcMw2XNniLwG+fgjeKIv2lf2GtxxCmGfiDn+fyU4sZZTyx/Lm/Wg9w
	 JcJ8qTelhDw+8jPdxpn+OS7vivZT5/b3AxRXc98Ii8WWnLds9K9KU9Ic8FYPPtO49kB72
	 qvwZXvp+ttsTbaSGIsvW4/jSLR3THDUrOeiW4XMmR+jcjBr1LcSl7hMtkphaXkq8ZDDNe
	 JgbeIdItXMQG2M3101vIzjBuAtViBBZWfmTcs2cyZx85aePLXr5Nbyeayt46IWfJbRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPD6PFL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jPZYBtd8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483AE60A2600
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483AE60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OYPD6PFL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jPZYBtd8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GKkc2075681
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 10:19:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TDM3fT+XjDmtZ0DKJnJQb9i39qqUFy86PiwlNNlBLPc=; b=OYPD6PFLXfVViakR
	9vTnPHRaIG3Yx8QO3yFTQrOg3wgKakoQj0zQSVBqGMFBdQPBpaGsW5vzNhq6n5DM
	bD3YvisQADRpbEx7EbPHfRYQyDkbNxYB3dlDylb0qdFt7zkj4Y++jPpJRfM3avOC
	v9cr3p7E++q9/HKeCfE9qXnfZ5gsO5lp7hkyxBbdJ6IuDneBUWCsJrmKnk72BvrG
	hrhHpLKrLVX48b8Al7AewMX1S/mPEJxWF4Vu3/rIGsq9x/p1luB2GZ1LAFP7m6rl
	JHwYAk4EvUyMpw4oJ/p6VWK1pbwZwqg9AOyEldfplJYC1vyVBBG1akVB4T3zxids
	D6pOqg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qgws4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:19:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9496ff065bcso70515585a.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796379594; x=1796984394; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TDM3fT+XjDmtZ0DKJnJQb9i39qqUFy86PiwlNNlBLPc=;
        b=jPZYBtd8k29LRhb5M9TV4ts7pVUHVPDaD1MbmwCrSOHI/Es5lYlARERlMo+zb6uSSF
         k6LePNnMnFj8vKO07hbIkus033FFMXpob+lqgzRCDyfTZeprFF+qAPGxl8sJrk/OPFfM
         miyLwNtwT4NEWyAMRkjuxT+77ztDRDw9f0Z+w9NpqMhr1trrIHpYdijG8jEZZyz31LbV
         mr30joAF41Uvlx1DxI4fQdJWRqnFVQ3sKEadm51N2cLVHpPZjeBVExlgtEtPDcviiWqD
         cgfUHU886yiUVI5mhTZHeA+RC8zg9nhTAyN2VxPqWBSEE6crR+jw9b4zKDgcG0GDZ6Mb
         S9+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379594; x=1796984394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TDM3fT+XjDmtZ0DKJnJQb9i39qqUFy86PiwlNNlBLPc=;
        b=FoROKzEeL43atL7rT+gxpIo+YXKlF2y4SNdcVQAc8WpynNQTitGDWGYP4miYkRbJsT
         2xOgNrS2UdfEC8jcMXgZMycposwf2eDAhN6SU20O++mLXkAnJB3U2nF+D4NlD6sYmHoy
         m8sFr/22XDe3VWW1ePSnkjxr33SpfgQwOLBYiB0RPEIKtMD9N5NaJEzMECCSbrVY4gRx
         WgqQ4QurAJz7+hr38iDvGuAlAqke4fmEQZaf7IerG7qxpPRem4USnA/b7Aha6rCKMPE9
         84Ld0ANnYETF+JlZTxZVywyb4c4XuQh+ZRVtGM3bdjobX9lUuvNSKf9ytcqkBXuovavX
         X0vA==
X-Forwarded-Encrypted: i=1; AL+hErE8P+udllyCawxgSLc8kqIP0tJzJ7463NF89MdJjhkw9h/qjrx9E2B/e8qOY0/X8j94XB9EuYhoSwEHTGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kcmqtnHq3Hdy7v6Rdq+4nzKZYrxvBh+y/8tDzkZe1UE2OGqHx
	TLyYZJKas1Wt9bRpwjOvFlfFEi0w4SiYRa+AVHk2+UuRW5Fuu4l5ggA7ccHURq983RnfJBAb4zY
	DKnD6YWfL7I70duAT721AA1mGonT3vgTrVn/Rm6m0jZtBe3hFxzJxgEDbSIVRISislTs=
X-Gm-Gg: AZFdTZdh+0nA5bE//d06J55EK1loNXoD93fwgKYJxIrKEN3t48N4ByyT3ivFprDqw9D
	z/YQc3PsbDg2r3VYDrprEXgXZ1skLiXJCi7lRXjK9C96d8+qf4eHUdgGthZ+hrh9sJocl2OCFdK
	9EMEvyFFByiZMkTv9sPcjSDrSGFRrfdnJwiA8lL4/WEpgUllLz+jLX+TK5dg5aBRUv86ogB0f+p
	dgKqwHXSfj9FCLR2ADJDilbCopYd7R55SxjnWagRiptnd3fUXCvIn7y5DWaN1Jims6VCh0LCSxb
	Ui5DGP3mFGg/nS7cX9VHLay1j+Yt7yevOvZSNOkPqUAzS7vrl1YJQoeiY32fXrR9uF2kRCN6Y1V
	F4+982z5zw6Vafc6DXfLvgWN5qNoOzSCYIS1siZWLmIUWNpkBz9EnVl4j7qAg7m8LrUA9dKSpMC
	v3fxEP7WKQFkwtYFqP1AWPqCHRk3OgwynT7e9UvhLrqmOZPixqj8XpXkV1DUIvzSJu9sfDN8EgJ
	2tcUeKP7Ao7HSgwaInZFibdd/XC
X-Received: by 2002:a05:620a:4688:b0:949:74d8:4706 with SMTP id af79cd13be357-94a82f27744mr213279985a.72.1796379593584;
        Fri, 04 Dec 2026 02:19:53 -0800 (PST)
X-Received: by 2002:a05:620a:4688:b0:949:74d8:4706 with SMTP id af79cd13be357-94a82f27744mr213277585a.72.1796379593129;
        Fri, 04 Dec 2026 02:19:53 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm48049005e9.8.2026.12.04.02.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:19:52 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:19:46 +0100
Subject: [PATCH v6 7/7] i2c: qcom-cci: Build command words with
 FIELD_PREP()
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
Message-Id: <20261204-cci-imp-v6-7-bed67559c66a@oss.qualcomm.com>
References: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
In-Reply-To: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b1293ca cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX9EFmdMIh6bxr
 S4NdUjRLkfnAH5jwIs/WsgWTQIVw1eFYlLLrQjrSGneTs0kIq0hEC48WPDpY5oT1YH6ugVYXO0s
 Ucc0B/bsjS1SpoaIC7DSRhD2K98s76Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfX3Cpn0XtcwIIH
 qR9W3xqybxHmIvjQvlrigIHfNF7oAJVhqLtsPTCUDkPM/Tnaep60x2lAA47xlJaqZWLFjOb/SOe
 jqRfgQkEY1EBsG3NkZFdRW8j8/xa6WKFDfoKihq0u1IC5DKWHzywv6uZ5d8CDNyeB5J2Gp+TvnS
 bcA2KidcJrAnYucD7bKI42ZCwGtLuGQhqhfDBffsRLKqahoD+MtVUyDP81a0srAJWytvvYWQ8SB
 2SON01Jp7fQPgF/N6x//YI8Zic/eZDi96ZSNR4MTjtvRSVOuS+ZHhqunqpz19NSPFp8cecQ2Y0i
 TaWE/FPdw7OU5w1hV7Yc+QxrwAeSdDP8rl7m+KdEpwSSYTuWvTsKitoM2aalC5eYkFhp2hVSIPV
 +xg4KbxVavznw+bJkrq1lnVX+LhpoVNBcFQ7O0Nc38WbUHmjAXDzTGgulyPFw8Yr6gC6LsHOFc9
 OBN/1d0vI48uFqclmFQ==
X-Proofpoint-GUID: -WD1RNXdPyviRF0U8ZYFyuSENFdKNCLc
X-Proofpoint-ORIG-GUID: -WD1RNXdPyviRF0U8ZYFyuSENFdKNCLc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040040

Every command loaded into the CCI command queue has the same shape: a
4-bit opcode in the low nibble followed by an opcode specific payload.
That payload was open-coded as a bare shift at each site, which hides
how wide the fields actually are.

Describe the fields and use FIELD_PREP() instead. No functional change.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 3314ba8462d060c655533d41538817a95b3fcf1c..3829a3b10311bcce07ba8a687b4bf826c4656683 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -104,6 +104,11 @@
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
+#define CCI_I2C_CMD_OP		GENMASK(3, 0)
+#define CCI_I2C_PARAM_ADDR	GENMASK(10, 4)
+#define CCI_I2C_WRITE_LEN	GENMASK(7, 4)
+#define CCI_I2C_READ_LEN	GENMASK(19, 4)
+
 #define CCI_I2C_SET_PARAM	1
 #define CCI_I2C_LOCK		6
 #define CCI_I2C_UNLOCK		7
@@ -595,7 +600,7 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	if (!val)
 		return 0;
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	return cci_run_queue(cci, master, queue);
@@ -629,10 +634,12 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	if (ret < 0)
 		return ret;
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
-	val = CCI_I2C_READ | len << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_READ) |
+	      FIELD_PREP(CCI_I2C_READ_LEN, len);
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	val = readl(cci->base + CCI_I2C_Mm_Qn_CUR_WORD_CNT(master, queue));
@@ -709,7 +716,8 @@ static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst
 {
 	u32 cmd[CCI_I2C_WRITE_WC] = { };
 
-	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
+	cmd[0] = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_WRITE) |
+		 FIELD_PREP(CCI_I2C_WRITE_LEN, burst ? CCI_I2C_WRITE_BURST : len);
 	memcpy((u8 *)cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -737,9 +745,10 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 		return ret;
 
 	if (burst)
-		writel(CCI_I2C_LOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_LOCK), loadq);
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, loadq);
 
 	do {
@@ -751,9 +760,9 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 	} while (len);
 
 	if (burst)
-		writel(CCI_I2C_UNLOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_UNLOCK), loadq);
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, loadq);
 
 	return cci_run_queue(cci, master, QUEUE_0);

-- 
2.34.1

