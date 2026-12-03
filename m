Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316830;
	b=bZT32UCTZvhiDFAotBGjTeTA42IFa7MUji/O89DVjXz3nKN+wK7jbYoiPXE0yRNu7GzU
	 otujpJQJADDBt7jJ7e3JXQzd6mnJTz/QKYuvmkOaE9A/MUc+futEm4fj4F+0srJCC/n9P
	 73eB5Cz4NG/Zt3rmzbj2+FpLbCdwYv1MtF92qw81rbmOu/Twi9vNqLmu0Iuhv4Sdz5mI6
	 o9LFVjRoD92POsbdEnRogFq0EBsiiAR0W2wilGXH2KCEOXqnq43cfCuTYeb/XNIZozRj0
	 e4q2YlhMcEBZgE0DxFdpMkoiI3C00VNO/KsoPKtmKn1tA26fP72fl47Sy11E1YQ5gKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GooQ3L9XZXoCVxo5mmAJMLT2ANqJQJ/bB4X7SGKdHqM=;
	b=ud1MutNt56Ghruej8SiPEP3FBB5Cx5J8SqlQ2f9DJc4VSKS3t9REQ0g+Z8Os2RDqmZ4D
	 DJFwvRAHHXRKM9LdeklxtVANdz+7mHISXRU8eiUuQZnjkCNi0Zc9LKTrhWIoaNtUsKtBt
	 6q7u5b4parvYRqAuG9kojaJkfhUkFFPNj6RSWXqI6zfmlwvtmP1NI0UC4iH1oWFyxcbWN
	 Cdq5zoozY8e4V84usGDlKqIK7a/ljlxQiLPtqRR8hWnwwTggKKKKuH+xT+S77N8T2Plms
	 EQEEDRnny5mnalm9scTth8vTOFlpORgbEZqnV6XMdHoqOuJi+KRVp1N3ZSqaaK2iJWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJxpHKFv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vw6mrqQ2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24464606A68D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24464606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJxpHKFv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vw6mrqQ2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmJPR3444734
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 16:53:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GooQ3L9XZXoCVxo5mmAJMLT2ANqJQJ/bB4X7SGKdHqM=; b=OJxpHKFvj5XJQDUv
	3WW0SwYdv43kDnkmzCDdkV+Bcu3mqLptle40/qDNEBJcWPLjU2lDXP3CE/fVQd9P
	fmKChfYqtH82vSRnoT4/IpPQi1ynGzr0q6oK8S6U3m4Pa+CbS0byyZuKfqQ5/LGJ
	k05kQWL3cCsvoAJxxg8OdMZZUuFugnxuPLj5Y2bwDdYT2zIptcGF2lYzO38Gixya
	zqy2KJCY8UyN3+shMUMqhfCXtjYJ+XLRjalm7nF8J/HhutaF9EHabg3LAx3aSgvK
	iXQ4h54ZahGrdlTHNafKuJuaNo4y62aGYs7zWAyB0B3qolbkuskJ3g5KrX+LOwL3
	N3NWUA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gawfw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:53:49 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2d60dcf2aso36382137.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316828; x=1796921628; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GooQ3L9XZXoCVxo5mmAJMLT2ANqJQJ/bB4X7SGKdHqM=;
        b=Vw6mrqQ2lfm7YWUg+hm2s5kJ+jxLWw54K0mjHjaaepLllOBjluXZLhi5DvLOLt1ji5
         ueMGcdEpZ6b/g+4niDCFwMW9wjYcr23f1t4uAQXUt7npxAhGT1ypL3e5DNqi4avNyzmZ
         QBBmKvZoGXbOCzPEowAzPZWu73T9KIAuUpw3v9V8D/4fNfG95m+FZbIGSPsK6tZH7bGs
         804XNndwLHWx0oP9mxUGFenjk2pgBUwpbvws6AxYwCDeObm4wISRlRjhdyJlOluowEfU
         y8KJZvxYcoWMVVtjiDoNIi7/rV3aM7rm6rscf1br++01JsmxGO78Mt6nPIpQGVJGlPtf
         eByQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316828; x=1796921628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GooQ3L9XZXoCVxo5mmAJMLT2ANqJQJ/bB4X7SGKdHqM=;
        b=DZFkyq8CfDn9v4XBIm51Etcb2s9X7MirmC7h5C1n7w0aOZhklJIUMcfmXXIkVG7Vv0
         4K5XxhatG91854Vdgnl62A3ioDyxrrCjsLl4A+3UCjIfKRtM5iWHFOZpM5JAgRvKMIem
         p5d9v1n6wwlIshINdSSz1SFFPtDSejSGhxbs3MCuf5LLOvDdtGaQ1NKB+LR5ROP74pwv
         VRWuQJkdMIlSjWJjKd7eeATD0oTiiO8M9YBV2oTGNKl3J+kQJ8C1m1DjnUJjDhM9ph3a
         ed51vg+SwCk/3psnm2AXsHzu+ChHpvL05d/sRKFS6/i16SNLAQNnUiBGSSMs4IxObnZK
         326Q==
X-Forwarded-Encrypted: i=1; AL+hErEHBB9kI55q7/ObCp4pFQldgQ0XW7aILcBCoxnOdILMXx+IcNAw95PWsGuGjKTlaQ0DGrMOnTEsl7E/qgE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uGoWThDMbYOn7uppAFSu1948+mUYyGI+uNwxZpXXhhHxwKEPl
	5H7X6c0h0yqYd+YRVSyhnYe83mY+lLUp6GRUMii6y9HSq+zmne+ft9IE4jUAM4AtGhnbR707Uj4
	cl0Lh6L1UlcmzVZEqkp5fvNFJS9gP27EITfWPgoFH38+/3Pgd7WXWxSe4MK1bowWWM68=
X-Gm-Gg: AZFdTZeUvFC6huOlzEBKijkV5MCC3McJLKi5kS9509Y4XgQ68q9KQ/tqR1lCAV3hJil
	+pZPbEGqiUvHAG3Zto3yrjy82RaYh2GF9hi/ospnNBjNW1eBcIAZj7xFplXeNUpwfzlzRDOgfhN
	PPMLkCEwBeMeWsS78fp7XSPVl4eTk4Hwu0PDYvC78de/zTAo7Ph4OJrRUztlWOItiGJchq6/H9S
	yGFr0OX1dJjv0bJhMCTNSnnV9sH6k1M+BV870FEDzfYHmD7jUxH970fpqWV1nSRoxAJbPrLrM9e
	dLbFGNOL8MYzdJDfh3Vv6CDCS1cWLXieOUQ1blXKz8hTXeu6hR/QRLQYtMBinolD4KEQnOYatvo
	AG/xrJJLXpZd1HmN71QcU03dU6xBJmLEHZ8+RcXQrB873aK+Zyq9bYHfb3flN5zrade7IUclJxw
	t99XdOUw76oTqnL8kLxLzjFtYlIQsKfUlSTYEekCYzHqiiUgr1tD8QFFzXJG+HqHiIgF3obJIak
	rWAGciTamLbIHGk3NhU5SfQmaL/
X-Received: by 2002:a05:6102:5043:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7d73967a571mr32748205137.31.1796316828447;
        Thu, 03 Dec 2026 08:53:48 -0800 (PST)
X-Received: by 2002:a05:6102:5043:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7d73967a571mr32748166137.31.1796316827778;
        Thu, 03 Dec 2026 08:53:47 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:47 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:41 +0100
Subject: [PATCH v4 06/14] media: qcom: camss: csid-gen3: Fix the RDI
 timestamp controls on Titan 690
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
Message-Id: <20261203-camss-hw-ts-v4-6-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: iWoU1ORN8xpryz90AqD5SMTStwMnU8Un
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX1BMUE9QeABQ6
 eCVFFI8uhl3L/suf/tbdOiBCuRXxzxH7s5H56OKFXviIlCay1ODBEpRK81fMpaIhcpXmaepe3VF
 9Zft7AVr2e0nMkl/ePjj5+pbPNPNmU+JLkIOooDUqCwsrdZ7z7g3xDc+USMSO7qZeDZD0d4Pg0e
 EbLt/VM5ELbtlKDu+iHbguOyMKPCezyybFLlMti9nbGXMap+kNxD2Ju3X+62PByK6XH48Roq9yP
 XJpxStSi3yfdrT2KyeDi/e4MY2aSg4j0ECU5ZcD40xyV5S3c7/ssg4ZVyaJCOCLqeTQkB/T6iTC
 8QU0jdWCWSvfv14r6JSmXeEQ21TW+a8RImrJl2FUJzBTxG3hgKUl9YaEbPKOnFJAGVhLbj2+WBm
 b8tXn3OA6JVjXg/N+/zvAgkY0YhsnIX//EdWVtgRAo/ke4CHgS9xxWknI81sacj6tY/49RQYl4e
 zMkmFPgmXJXfkmNX7iA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXwP5BdFOH8Bkx
 KU0tnGFyUYtrG8fScdcX/IanTjttjeu5ysBQHZHkEoJPa/5CApU6IOe8ix2ZUjFA8gDXuGHx8ON
 1tnhhBOkE9lsPxZCNh7/cau53eXyA9k=
X-Proofpoint-GUID: iWoU1ORN8xpryz90AqD5SMTStwMnU8Un
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b119e9d cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=bcQctLKMNhu4RQlVDfUA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030067

The RDI timestamp enable and strobe select bits are programmed at fixed
positions in RDI_CFG0, but Titan 690 moved both controls to RDI_CFG1 and
narrowed the strobe select from bits [9:8] to bits [1:0]. On 8775P and
8300 the current values therefore land on unrelated fields of RDI_CFG0
and the timestamp latch is never armed.

Pick the register and the bit positions per SoC, and program them with a
read-modify-write of their own rather than folding them into the
RDI_CFG0 value, which is where they no longer necessarily belong.

No functional change on the SoCs that keep the controls in RDI_CFG0.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 .../media/platform/qcom/camss/camss-csid-gen3.c    | 23 +++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
index 6a538d825f78be5cf64691c351149b0a8fa68c3d..5dce6f722d05817f43341d22560cbe32def08cf0 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
@@ -80,8 +80,6 @@
 #define CSID_RDI_CFG0(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
 					(0x300 + 0x100 * (rdi)) :\
 					(0x500 + 0x100 * (rdi)))
-#define		RDI_CFG0_TIMESTAMP_EN		BIT(6)
-#define		RDI_CFG0_TIMESTAMP_STB_SEL	BIT(8)
 #define		RDI_CFG0_DECODE_FORMAT		12
 #define		RDI_CFG0_DT			16
 #define		RDI_CFG0_VC			22
@@ -103,6 +101,17 @@
 #define		RDI_CFG1_PIX_STORE		BIT(10)
 #define		RDI_CFG1_PACKING_FORMAT_MIPI	BIT(15)
 
+/*
+ * Titan 690 moved the timestamp controls from RDI_CFG0 to RDI_CFG1, with the
+ * strobe selecting which event latches TIMESTAMP_CURRx at bits [1:0] instead
+ * of [9:8].
+ */
+#define CSID_RDI_TIMESTAMP_CFG(rdi)	(IS_CSID_690(csid) ?\
+						CSID_RDI_CFG1(rdi) :\
+						CSID_RDI_CFG0(rdi))
+#define		RDI_CFG_TIMESTAMP_EN		(IS_CSID_690(csid) ? BIT(4) : BIT(6))
+#define		RDI_CFG_TIMESTAMP_STB_SEL	(IS_CSID_690(csid) ? BIT(0) : BIT(8))
+
 #define CSID_RDI_IRQ_SUBSAMPLE_PATTERN(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
 							(0x348 + 0x100 * (rdi)) :\
 							(0x548 + 0x100 * (rdi)))
@@ -188,10 +197,8 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
 	 */
 	u8 dt_id = port & 0x03;
 
-	val = RDI_CFG0_TIMESTAMP_EN;
-	val |= RDI_CFG0_TIMESTAMP_STB_SEL;
 	/* note: for non-RDI path, this should be format->decode_format */
-	val |= DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
+	val = DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
 	val |= vc << RDI_CFG0_VC;
 	val |= format->data_type << RDI_CFG0_DT;
 	val |= dt_id << RDI_CFG0_DT_ID;
@@ -207,6 +214,12 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
 
 	writel(val, csid->base + CSID_RDI_CFG1(port));
 
+	/* Arm the SOF timestamp latch, whichever register holds its controls */
+	val = readl(csid->base + CSID_RDI_TIMESTAMP_CFG(port));
+	val |= RDI_CFG_TIMESTAMP_EN;
+	val |= RDI_CFG_TIMESTAMP_STB_SEL;
+	writel(val, csid->base + CSID_RDI_TIMESTAMP_CFG(port));
+
 	val = 0;
 	writel(val, csid->base + CSID_RDI_IRQ_SUBSAMPLE_PERIOD(port));
 

-- 
2.34.1

