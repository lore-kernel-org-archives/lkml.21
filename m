Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657541;
	b=3o12qsetXkf21pzuKWiQ4BkqjckCK1XxlMRKiUzI01PrCzaYmf3Sii5IUjKQgjFBmEsr
	 jIHMMvSpC2sNr38oisXYL3S7QE3nptLeJhlLdvjx5vf96S54Na4EpzcU20bhizfBbvfEJ
	 OgRc9Zz9mQliQX6tkSdBWSYXQ6nnUvImP57lZBhwNdcijGz7Dqfxd6g7CrR35PAaK0Xta
	 m87DMNjD1V9uZPe9vrHd0SdyOnWsKLOzwR90Ynxw+ubjgzS3u6Y57dn41HMQbIy+i5bse
	 jOmc7tUbfywaqywTB8TZzWsMaBKDve5GtPi5mt1umC1lP9WdA6YigQj25GrkPkBE8VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eCSpMyhBa46eCABGZYgR90SmzO2ToVaC8tsIKtGHLzc=;
	b=4bw5gFIKmkK7r1nfJXn+UCdugxG93FSMlMLvqABOD2LRz5s0oMnP+7BkeJxdprzNKOPu
	 gFeC6hsUbRwIG7W1S8QM3BAQ9wkRBTalPCWvzEFzLxvrN6IR5I0kygWZqE6mdk2/ATesE
	 177I9y3hqjq+f8b0SOCFtQW8IgVgdbjmbRK1ipem/YEqWlYG2qUCYGRXz3GxaTrOMkElf
	 FqF8og3KLcOJ+Hmf5JDNzt4jR9X5JUcpW++7zRUZn/bmW2PWnGLTyNY93jRouGyGCmOEa
	 30yGWUeooHCtf8X3KEJYjs2AvSgQeIgRjEh7i6gSPpMMZkiX0JxxZlKBVi7xewa2EeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1La0NCD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WTQYgvoZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D838D606A6A9
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D838D606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K1La0NCD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WTQYgvoZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FV960268733
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 15:32:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eCSpMyhBa46eCABGZYgR90SmzO2ToVaC8tsIKtGHLzc=; b=K1La0NCDkDGHV7BI
	ZNvzbu9Cl5eR8Dq2aXszU8wq0l+W2EStjDioQ2gEC62f7WH9a4xBARZh21mvCd+u
	I09lLE2Mkt6W2uJ6d+txn4sgcP4yyA+dEZlyopf9ZzostzPj5IY8izrQs4OIucbi
	2xy9KAANJhlvcQGeAx5rTmMqY12OiI5kIQ6pZFtSOvCqit/GcjoxmhEbOkiellpA
	P5kn9WKuVMptdw6wMftE5Z+Al/9ahrlMVpl1Ip+T6IdlTpwAlvAwuRE/avUuqPtr
	1bw2nrni2flofPpcHcRzW29r84/iuSjif4lM31Yqtcl1PPNWgofta2uWn5pe3Djt
	Fq9UFw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew9248-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:32:16 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921db6a9009so59456326d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657535; x=1797262335; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eCSpMyhBa46eCABGZYgR90SmzO2ToVaC8tsIKtGHLzc=;
        b=WTQYgvoZXDLHTI8n+HoSs63b7vIMvr6t7eIySUKSh4tY7DYpRjDFkE9PpP2hbTcUli
         4wJBkgIH/5X1HGWG684F5hEUApMRIJXkfe+Cuufd1+k/u+0A1PLNuaOZsx0luBPhNzc5
         SOG9Md6LzUwskUVuowao6Z/RN5JahbyT7vvdJ/A2NOFxqDrmvBpBcsrSze0C+rkRM/dv
         DsBbEwDqomWMAaJBsq7JarIMGucezRJxG2+5T62PE6WgqVBtFX9HleZnsQ7mFwHlzYL9
         zQpCD10i3rC7/rS9uXYB10/zpijs/0UcdWF4kPqygYMuL8ePyQdsu6fHNYcuImtmkwan
         W8JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657535; x=1797262335;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eCSpMyhBa46eCABGZYgR90SmzO2ToVaC8tsIKtGHLzc=;
        b=jjOpoRsapwsmaSr3ViB3t+8oFLOfL7QoBP78zbV9mHwDUus2WwNFwOSN8UVAuljAqp
         VyNh1jPdRYBtLwkE3QfCcUuwedthpNxJwOJIIOsJeiXx7G5+ftOvYqzk8galcW5wjPsR
         +AtalrBDjURtUQE+v2OJy8mxAjwAcTtDJS1iY+TpTyKy5idLA4btUrGFZGFLqvMgXvLl
         o8aA/ThsAAVQZgqzfTvn6iBiuSjtEi8DTt1JNbt4jTIxaVMOOqhYPK25EUcmdqJWHUTD
         VhjqXwH3KXyhyScOhkj04TSTEzaUSj80q4cic4130W1/sliSerXWKHx/pOWrah/i6QCx
         2N4g==
X-Forwarded-Encrypted: i=1; AL+hErFqxU3yOvBP08UhlDvfkGligD0Pv5cCfQxpcSMr1AJEdDgOIAES1XkVU/6YPXB31MyPgyHEZUhIkFycedc=@vger.kernel.org
X-Gm-Message-State: APuU4Z98bQip+dxgaa2++QP9E25Us8BwLjcguplPKp1xV8ul+2DOYuV7
	078yU+pAHjfB3PHJs3hd13bIx9OacZl3V+VFZ/oyRDXlxRhx4VDzsT0/u4tXbz6zcpHGg+8eraf
	VLCt3beJYfy3R19kOh2PyvYxPcy09y+Qa4ysIK8YGQKt0M9fzTuarK98ZtxxbH3oYTAY=
X-Gm-Gg: AZFdTZdNQMr6E7jJlcAsNRSmbJ01IDx/F/fe2hKfY/fC5GY3teqImCxmPZ/BzUm88js
	+b1wjoniXsl1BI18tsOOUuySqRVqt+Esn7Bwy1avppdZULbHEgZuyZWPRU8j1c3m1ZpMPRLmDmi
	Mme1m3CGB4ha/b01xEkxtoxgo4LB0r+KHeEgqy6sTl4RmfFSgQVh55KDj2yrjuWBfc0r/vW8mJE
	J4BKqg8CmKqvQzaT26oZS/SeaH6JDm/fXJJei7dQc7bo85Sg0akzV//r6MntQbX1FtQoLzJIS3c
	BTj6kV3+c4wItxbmh6T0YLxCGjGpglgzB50WuvSjtYZ67viBiDtBLmGjZvFby8YvSbMCZgXUc9A
	uIEVcmmjblPtiGXdunCcVnj7pb0PHGMc7aAnZyZmgXO2X8AIBKzKRloKPBAPlni80CUpkI+1Rvt
	NjMK8R5Sx2OA+7Zgz/uDJBTa9YYoIFZfSMoqEeErhDU7QP2oD/Po6IOZLRTZNP6MNGG+3kigfSY
	wlZB8Ise597M9SolSCP3dY85ILI
X-Received: by 2002:a05:620a:6487:b0:949:6e15:e1d4 with SMTP id af79cd13be357-94a82dfd355mr1517378985a.56.1796657534954;
        Mon, 07 Dec 2026 07:32:14 -0800 (PST)
X-Received: by 2002:a05:620a:6487:b0:949:6e15:e1d4 with SMTP id af79cd13be357-94a82dfd355mr1517371185a.56.1796657534329;
        Mon, 07 Dec 2026 07:32:14 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:13 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:08 +0100
Subject: [PATCH v7 6/7] i2c: qcom-cci: Add burst read support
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
Message-Id: <20261207-cci-imp-v7-6-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXzD+mIMHcoExP
 /2PdyNe6Qn7w3bZNYr54R+5A+Mt5P7MmRL+GtRoFnP8+vW+tKJLzkuuKW8848Ot08IYRiizisHt
 QBB57oE7AI1MwQrkinWJW3ff6rnkpND/mRm/f4jAve5zDGRKeJJn/4KOZeFui5b7/smkmCmAXVl
 ZCWFyZRngmMvqRxMx0Si/6BXC5nwO960gabGHW3FQQ8o+4zFNWOb1m1qfPntQrDrzmKpH5kvCOC
 1xbIwPGXJEGOom4nD2aIzxAxNJFD48H3XN68t3d32+hDaojD4KXxhsq1HfX6Z/QYbzG6uCVmVMO
 +LGLcMgb5q0Ew07fKnA+Vg7LEdnSKlPJiUi1DHcrtBVqQ7tWzoWpLKR/ORka/lujc1vMBTGjsDJ
 11AzUsxSBeG+EKT6tGHSQhIWqK3zzR//yiUuWKM6ukGkAKlYVrxIdcujkKX6F6qg0sC42KmC7Qi
 79FeJPrXZ0WbFSdop5A==
X-Proofpoint-ORIG-GUID: atSd9BPf9VUXjF_mmWfqFsDx18lB7xWu
X-Proofpoint-GUID: atSd9BPf9VUXjF_mmWfqFsDx18lB7xWu
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16d180 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=BbujMCGILuZ3-q819xwA:9 a=2EmZvc4mTCMxENTJ:21 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXzSPMnZ+yy4Im
 ehzXrRumhksFKWwJ6zmveykE+U4XgAL2lpflTkEwf1PFkUhpgg3HNUS8OiwSZ55lQjZNhbqGwFl
 DcjxkJDGP4o/gHsrEd+y0Yl8hNpJFis=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

CCI_I2C_READ transfers are currently limited by max_read_len to the
amount of data that fits in the read FIFO, as the driver only drains
the FIFO once after receiving RD_DONE. On current hardware this limits
reads to at most 254 bytes.

CCI v1.7 and later support reads larger than the FIFO depth by
generating RD_THRESHOLD interrupts as the FIFO fills, allowing software
to drain data while the transfer is still in progress. When the FIFO
becomes full, the hardware can also apply backpressure by stretching
SCL and reports this condition through RD_PAUSE_IRQ.

Program CCI_I2C_Mm_RD_THRESHOLD to half the FIFO depth on hardware that
supports RD_THRESHOLD and update the read path to drain the FIFO on
each threshold interrupt until the final RD_DONE event is received.

Older hardware revisions do not support RD_THRESHOLD, keep their read
size limited to the FIFO depth and continue relying solely on RD_DONE
for completion.

Also emit a warning when RD_PAUSE_IRQ is observed, as FIFO backpressure
is unexpected under normal conditions and may indicate that software is
not draining the FIFO quickly enough.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 257 ++++++++++++++++++++++++++++++++++----
 1 file changed, 230 insertions(+), 27 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index ea5899073e3a276ea00ccad15b38ddc0b511a1b1..2139eec319dc9e223eb2989f5930ee496767e1c1 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -13,6 +13,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 #include <linux/pm_opp.h>
+#include <linux/spinlock.h>
 
 #define CCI_HW_VERSION				0x0
 #define CCI_HW_VERSION_MAJOR_MASK		GENMASK(31, 28)
@@ -37,6 +38,7 @@
 
 #define CCI_I2C_Mm_READ_DATA(m)			(0x118 + 0x100 * (m))
 #define CCI_I2C_Mm_READ_BUF_LEVEL(m)		(0x11c + 0x100 * (m))
+#define CCI_I2C_Mm_RD_THRESHOLD(m)		(0x120 + 0x100 * (m))
 #define CCI_I2C_Mm_Qn_EXEC_WORD_CNT(m, n)	(0x300 + 0x200 * (m) + 0x100 * (n))
 #define CCI_I2C_Mm_Qn_CUR_WORD_CNT(m, n)	(0x304 + 0x200 * (m) + 0x100 * (n))
 #define CCI_I2C_Mm_Qn_CUR_CMD(m, n)		(0x308 + 0x200 * (m) + 0x100 * (n))
@@ -59,6 +61,7 @@
 #define CCI_IRQ_CLEAR_0				0xc08
 #define CCI_IRQ_STATUS_0			0xc0c
 #define CCI_IRQ_STATUS_0_I2C_M0_RD_DONE		BIT(0)
+#define CCI_IRQ_STATUS_0_I2C_M0_RD_UNDERFLOW	BIT(1)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT	BIT(4)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW	BIT(5)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW	BIT(6)
@@ -66,6 +69,7 @@
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW	BIT(9)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW	BIT(10)
 #define CCI_IRQ_STATUS_0_I2C_M1_RD_DONE		BIT(12)
+#define CCI_IRQ_STATUS_0_I2C_M1_RD_UNDERFLOW	BIT(13)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT	BIT(16)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW	BIT(17)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW	BIT(18)
@@ -82,12 +86,27 @@
 #define CCI_IRQ_STATUS_0_I2C_M0_ERROR		0x18000ee6
 #define CCI_IRQ_STATUS_0_I2C_M1_ERROR		0x60ee6000
 
+#define CCI_IRQ_MASK_1				0xc10
+#define CCI_IRQ_MASK_1_I2C_M0_RD_THRESHOLD	BIT(16)
+#define CCI_IRQ_MASK_1_I2C_M0_RD_PAUSE		BIT(17)
+#define CCI_IRQ_MASK_1_I2C_M1_RD_THRESHOLD	BIT(20)
+#define CCI_IRQ_MASK_1_I2C_M1_RD_PAUSE		BIT(21)
+#define CCI_IRQ_CLEAR_1				0xc14
+#define CCI_IRQ_STATUS_1			0xc18
+#define CCI_IRQ_STATUS_1_I2C_M0_RD_THRESHOLD	BIT(16)
+#define CCI_IRQ_STATUS_1_I2C_M0_RD_PAUSE	BIT(17)
+#define CCI_IRQ_STATUS_1_I2C_M1_RD_THRESHOLD	BIT(20)
+#define CCI_IRQ_STATUS_1_I2C_M1_RD_PAUSE	BIT(21)
+
 #define CCI_TIMEOUT	(msecs_to_jiffies(100))
 #define CCI_XFER_TIMEOUT (msecs_to_jiffies(500)) /* Sized for the worst case */
 
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
+/* Masters whose waiter the interrupt handler has to wake up */
+#define CCI_WAKEUP_MASTER(m)	BIT(m)
+
 #define CCI_I2C_SET_PARAM	1
 #define CCI_I2C_LOCK		6
 #define CCI_I2C_UNLOCK		7
@@ -111,6 +130,9 @@
 /* The first and last bytes are reserved - not payload */
 #define CCI_I2C_READ_MAX_LEN(fsize) ((fsize) - 2)
 
+/* Unlimited read via threshold-irq support */
+#define CCI_I2C_READ_BURST_NOLIMIT 0
+
 enum {
 	I2C_MODE_STANDARD,
 	I2C_MODE_FAST,
@@ -148,6 +170,8 @@ struct cci_master {
 	u16 master;
 	u8 mode;
 	int status;
+	bool rd_done;
+	u32 rd_fifo_size;
 	struct completion irq_complete;
 	struct cci *cci;
 };
@@ -171,22 +195,81 @@ struct cci {
 	int nclocks;
 	struct clk *cci_clk;
 	struct cci_master master[NUM_MASTERS];
+	/*
+	 * Protects the IRQ clearing sequence, the IRQ mask read-modify-write
+	 * and the master state shared with the interrupt handler.
+	 */
+	spinlock_t irq_lock;
 };
 
+static bool cci_has_threshold_irq(const struct cci *cci)
+{
+	return cci->data->quirks.max_read_len == CCI_I2C_READ_BURST_NOLIMIT;
+}
+
+static void cci_set_rd_threshold_irq(struct cci *cci, u16 master, bool enable)
+{
+	u32 bits, val;
+
+	if (!cci_has_threshold_irq(cci))
+		return;
+
+	bits = master ? CCI_IRQ_MASK_1_I2C_M1_RD_THRESHOLD :
+			CCI_IRQ_MASK_1_I2C_M0_RD_THRESHOLD;
+
+	guard(spinlock_irqsave)(&cci->irq_lock);
+
+	/*
+	 * Drop any previous threshold event left over. The global clear
+	 * command applies to both clear registers, so zero CCI_IRQ_CLEAR_0
+	 * to make sure no CCI_IRQ_STATUS_0 event is dropped along the way.
+	 */
+	writel(0, cci->base + CCI_IRQ_CLEAR_0);
+	writel(bits, cci->base + CCI_IRQ_CLEAR_1);
+	writel(0x1, cci->base + CCI_IRQ_GLOBAL_CLEAR_CMD);
+
+	val = readl(cci->base + CCI_IRQ_MASK_1);
+	if (enable)
+		val |= bits;
+	else
+		val &= ~bits;
+
+	writel(val, cci->base + CCI_IRQ_MASK_1);
+}
+
 static irqreturn_t cci_isr(int irq, void *dev)
 {
 	struct cci *cci = dev;
-	u32 val, reset = 0;
+	u32 wakeup = 0;
+	u32 val, val1 = 0, mask1 = 0, reset = 0;
 	int ret = IRQ_NONE;
+	unsigned int i;
+
+	guard(spinlock_irqsave)(&cci->irq_lock);
 
 	val = readl(cci->base + CCI_IRQ_STATUS_0);
 	writel(val, cci->base + CCI_IRQ_CLEAR_0);
+
+	if (cci_has_threshold_irq(cci)) {
+		val1 = readl(cci->base + CCI_IRQ_STATUS_1);
+		mask1 = readl(cci->base + CCI_IRQ_MASK_1);
+		writel(val1, cci->base + CCI_IRQ_CLEAR_1);
+
+		/* Ignore masked bits */
+		val1 &= mask1;
+
+		/* Mask the threshold IRQs until the read handler drains the FIFO */
+		mask1 &= ~(val1 & (CCI_IRQ_MASK_1_I2C_M0_RD_THRESHOLD |
+				   CCI_IRQ_MASK_1_I2C_M1_RD_THRESHOLD));
+		writel(mask1, cci->base + CCI_IRQ_MASK_1);
+	}
+
 	writel(0x1, cci->base + CCI_IRQ_GLOBAL_CLEAR_CMD);
 
 	if (val & CCI_IRQ_STATUS_0_RST_DONE_ACK) {
-		complete(&cci->master[0].irq_complete);
+		wakeup |= CCI_WAKEUP_MASTER(0);
 		if (cci->master[1].master)
-			complete(&cci->master[1].irq_complete);
+			wakeup |= CCI_WAKEUP_MASTER(1);
 		ret = IRQ_HANDLED;
 	}
 
@@ -194,7 +277,8 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			val & CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT ||
 			val & CCI_IRQ_STATUS_0_I2C_M0_Q1_REPORT) {
 		cci->master[0].status = 0;
-		complete(&cci->master[0].irq_complete);
+		cci->master[0].rd_done = val & CCI_IRQ_STATUS_0_I2C_M0_RD_DONE;
+		wakeup |= CCI_WAKEUP_MASTER(0);
 		ret = IRQ_HANDLED;
 	}
 
@@ -202,7 +286,28 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			val & CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT ||
 			val & CCI_IRQ_STATUS_0_I2C_M1_Q1_REPORT) {
 		cci->master[1].status = 0;
-		complete(&cci->master[1].irq_complete);
+		cci->master[1].rd_done = val & CCI_IRQ_STATUS_0_I2C_M1_RD_DONE;
+		wakeup |= CCI_WAKEUP_MASTER(1);
+		ret = IRQ_HANDLED;
+	}
+
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M0_RD_THRESHOLD) {
+		wakeup |= CCI_WAKEUP_MASTER(0);
+		ret = IRQ_HANDLED;
+	}
+
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M1_RD_THRESHOLD) {
+		wakeup |= CCI_WAKEUP_MASTER(1);
+		ret = IRQ_HANDLED;
+	}
+
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M0_RD_PAUSE) {
+		dev_warn_ratelimited(cci->dev, "master 0 read paused (fifo full)\n");
+		ret = IRQ_HANDLED;
+	}
+
+	if (val1 & CCI_IRQ_STATUS_1_I2C_M1_RD_PAUSE) {
+		dev_warn_ratelimited(cci->dev, "master 1 read paused (fifo full)\n");
 		ret = IRQ_HANDLED;
 	}
 
@@ -234,6 +339,8 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
 		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
 			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_RD_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 FIFO read underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
@@ -254,11 +361,18 @@ static irqreturn_t cci_isr(int irq, void *dev)
 			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
 		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
 			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_RD_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 FIFO read underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}
 
+	/* Signal the waiters last, once master states have been fully updated */
+	for (i = 0; i < NUM_MASTERS; i++)
+		if (wakeup & CCI_WAKEUP_MASTER(i))
+			complete(&cci->master[i].irq_complete);
+
 	return ret;
 }
 
@@ -388,6 +502,17 @@ static int cci_init(struct cci *cci)
 
 	writel(val, cci->base + CCI_IRQ_MASK_0);
 
+	val = 0;
+
+	if (cci_has_threshold_irq(cci))
+		val |= CCI_IRQ_MASK_1_I2C_M0_RD_PAUSE | CCI_IRQ_MASK_1_I2C_M1_RD_PAUSE;
+
+	if (val) {
+		/* Serialize against the read-modify-write users of the mask */
+		scoped_guard(spinlock_irqsave, &cci->irq_lock)
+			writel(val, cci->base + CCI_IRQ_MASK_1);
+	}
+
 	for (i = 0; i < cci->num_masters; i++) {
 		int mode = cci->master[i].mode;
 		const struct hw_params *hw;
@@ -416,6 +541,21 @@ static int cci_init(struct cci *cci)
 
 		val = CCI_I2C_MISC_CTL_SCL_STRETCH_EN | hw->trdhld << 4 | hw->tsp;
 		writel(val, cci->base + CCI_I2C_Mm_MISC_CTL(i));
+
+		if (cci_has_threshold_irq(cci)) {
+			/* Hardware supporting the RD_THRESHOLD interrupt provides a minimum FIFO
+			 * depth of 64 words, with the threshold reset to the full FIFO size by
+			 * default.
+			 */
+			if (!cci->master[i].rd_fifo_size) {
+				val = readl(cci->base + CCI_I2C_Mm_RD_THRESHOLD(i));
+				cci->master[i].rd_fifo_size = max_t(u32, val, 64);
+			}
+
+			/* Configure the threshold to half the FIFO depth */
+			writel(cci->master[i].rd_fifo_size / 2,
+			       cci->base + CCI_I2C_Mm_RD_THRESHOLD(i));
+		}
 	}
 
 	return 0;
@@ -478,12 +618,24 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	return cci_run_queue(cci, master, queue);
 }
 
+static void cci_clear_status(struct cci *cci, u16 master)
+{
+	guard(spinlock_irqsave)(&cci->irq_lock);
+
+	cci->master[master].status = 0;
+	cci->master[master].rd_done = false;
+}
+
 static int cci_i2c_read(struct cci *cci, u16 master,
 			u16 addr, u8 *buf, u16 len)
 {
-	u32 val, words_read, words_exp;
+	u32 val, words_read, words_left;
 	u8 queue = QUEUE_1;
 	int i, index = 0, ret;
+	bool done;
+
+	/* The payload is prefixed by the slave ID echo byte */
+	words_left = len / 4 + 1;
 
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
@@ -499,30 +651,79 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	val = CCI_I2C_READ | len << 4;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
-	ret = cci_run_queue(cci, master, queue);
-	if (ret < 0)
-		return ret;
+	val = readl(cci->base + CCI_I2C_Mm_Qn_CUR_WORD_CNT(master, queue));
+	writel(val, cci->base + CCI_I2C_Mm_Qn_EXEC_WORD_CNT(master, queue));
 
-	words_read = readl(cci->base + CCI_I2C_Mm_READ_BUF_LEVEL(master));
-	words_exp = len / 4 + 1;
-	if (words_read != words_exp) {
-		dev_err(cci->dev, "words read = %d, words expected = %d\n",
-			words_read, words_exp);
-		return -EIO;
-	}
+	/* Clear the state left by the queue validation before arming the read */
+	cci_clear_status(cci, master);
+	reinit_completion(&cci->master[master].irq_complete);
 
-	/* The first byte of the read is the slave ID echo, not payload */
-	val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
-	for (i = 1; i < 4 && index < len; i++)
-		buf[index++] = (val >> (i * 8)) & 0xff;
+	cci_set_rd_threshold_irq(cci, master, true);
 
-	while (--words_read) {
-		val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
-		for (i = 0; i < 4 && index < len; i++)
-			buf[index++] = (val >> (i * 8)) & 0xff;
+	val = BIT(master * 2 + queue);
+	writel(val, cci->base + CCI_QUEUE_START);
+
+	/*
+	 * Hardware supporting RD_THRESHOLD can handle reads larger than the FIFO size.
+	 * The FIFO is drained each time an RD_THRESHOLD interrupt is received, until
+	 * the final RD_DONE interrupt completes the transfer.
+	 * On hardware lacking RD_THRESHOLD support, reads are limited to the FIFO
+	 * size and only one completion (RD_DONE interrupt) is expected.
+	 */
+	do {
+		/*
+		 * Only wait when the FIFO has nothing to pick up. Once the
+		 * expected payload has been drained, wait for RD_DONE anyway,
+		 * so the transfer is never left in flight on return.
+		 */
+		if ((!words_left ||
+		     !readl(cci->base + CCI_I2C_Mm_READ_BUF_LEVEL(master))) &&
+		    !wait_for_completion_timeout(&cci->master[master].irq_complete,
+						 CCI_XFER_TIMEOUT)) {
+			dev_err(cci->dev, "master %d queue %d read timeout\n",
+				master, queue);
+			cci_reset(cci);
+			ret = -ETIMEDOUT;
+			goto out;
+		}
+
+		scoped_guard(spinlock_irqsave, &cci->irq_lock) {
+			ret = cci->master[master].status;
+			done = cci->master[master].rd_done;
+		}
+
+		if (ret)
+			goto out;
+
+		/* Ensure read-done is retrieved before we read the FIFO.*/
+		rmb();
+
+		words_read = readl(cci->base + CCI_I2C_Mm_READ_BUF_LEVEL(master));
+		words_read = min(words_read, words_left);
+		words_left -= words_read;
+
+		while (words_read--) {
+			val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
+			/* The first byte of the read is the slave ID echo, not payload */
+			for (i = (index == 0) ? 1 : 0; i < 4 && index < len; i++)
+				buf[index++] = (val >> (i * 8)) & 0xff;
+		}
+
+		if (!done && words_left)
+			cci_set_rd_threshold_irq(cci, master, true);
+	} while (!done);
+
+	ret = 0;
+	if (index != len) {
+		dev_err(cci->dev, "bytes read = %d, bytes expected = %d\n",
+			index, len);
+		ret = -EIO;
 	}
 
-	return 0;
+out:
+	cci_set_rd_threshold_irq(cci, master, false);
+
+	return ret;
 }
 
 static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst)
@@ -760,7 +961,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 128, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
-			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
+			.max_read_len = CCI_I2C_READ_BURST_NOLIMIT,
 		},
 	},
 	{
@@ -769,7 +970,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 1024, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(1024),
-			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
+			.max_read_len = CCI_I2C_READ_BURST_NOLIMIT,
 		},
 	},
 };
@@ -815,6 +1016,8 @@ static int cci_probe(struct platform_device *pdev)
 	cci->dev = dev;
 	platform_set_drvdata(pdev, cci);
 
+	spin_lock_init(&cci->irq_lock);
+
 	for_each_available_child_of_node_scoped(dev->of_node, child) {
 		struct cci_master *master;
 		u32 idx;

-- 
2.34.1

