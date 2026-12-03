Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294101;
	b=qVSi9tf261fU3KnJ49PbOQsWt3VSaX3Ei2UwFOq+beP5O9/Oe+NP6bSNmvSx+wale604
	 Pe3cvA/2781fgeVHxR1HAobH98SWrDMnjiYCg5CN8vLlrboewbhI5jdqcVebUG7pkp5X4
	 AS3pYKWyE175cJK6QrrsHY6QLespVGfTrv1+ON8TOknz8nZ7tx1HPxh90EdBTrl3I7vWY
	 YoO+l2wvHruJ2wig9OaVLtQOOSDvjYXMj0hVZmRma+n1LANyyNq2w/C7CnKVLBfLap2F5
	 7TN78sLqsvs9a6y7jFNGtvOnPJM971EGMN+YRMpX31JaYDgX5nM9g1RQTE8ElizE+5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AeQAW+KjMwWO+6eL4EebzklFrdg+1nrjZ57oMD2ijP4=;
	b=g+jgoimR7W82ttY47fxrvjTawOY7O+1F+y9cbLNrGBk7DaZoG1oyTYUjDznqS92rjK2b
	 a8yu/qPtzvUKuD69fbi1j3FsB25EKse8CkafdOTefgz9bgUZ6su/xM2viGPIY/1GlhOwf
	 PfcKZj+71Vfc8zUXWaAqEtU3qfVMxxjeXoUKYfk4cCUpXDnZFrGvKEPTGFkwtPlLss4eO
	 144AgM+mOjWo6Q23PWg/cjY4XfDiEuJywkNZooK7nUAcQsTz4LNbGrdLgucpFzSm7w7CT
	 7UlGA/ixUjRuBihiyMbLe5EyW9gf7HG1JIJzxP9bdUY9lkqJde3y/qx+YlwlBvJFtug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QePvPfXe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZeLKfDPo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11360606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11360606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QePvPfXe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZeLKfDPo
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGOMl3707898
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:35:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AeQAW+KjMwWO+6eL4EebzklFrdg+1nrjZ57oMD2ijP4=; b=QePvPfXe5L96hKBT
	Cy3UPG24o2pW4Ro4cvBDdGG9oqGEX8gNN0HCkBFyPOKgbhvxS62v9/PC7IpgeTQk
	fB/1HgC3qy0qNvq/fACjSPlRs6/U449DccMXCOQz2hA039xCEq4ATFXjZS3ZvAzU
	PHvqwZ5Ts9KAUHPzpJ5Uz/OpHWNLkGa2GcT0K0O2I4/qVdgzpT/nqYFzWgTXXiG9
	quvWedAUQVXmF13NMISCMOM1boO7IHUyI2xFoCg9+Yo+4whvb4/yFLRmbFzf/O3H
	PNGc8qDb6oTeZMz1KGrzhEkf8P2Q31PcKsIapJcac6RBJVOF27gBXQAekubB+mvw
	qE45NA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5rbgg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:34:59 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210bbc04abso269718706d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294099; x=1796898899; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AeQAW+KjMwWO+6eL4EebzklFrdg+1nrjZ57oMD2ijP4=;
        b=ZeLKfDPoS/3C3LvBkjAKoXQ+LpzdmwbsXjFraAl77o9lP7VnPOUzBPqqUmnd2VZAt+
         ru/aPBoWUXb7LyN90hJMw54ZuUbY5ii6BBJM/esgkfK+LEhNlQSS7/fMBAJGX2+zdFFD
         6wSkJxEP9g3YYY9lrg937Hd3KC1K7UY22qldMKO2i2nAjK/e3YjiWVUP50XQd9pm9sRC
         LwCtnLmIyj5Gf7mNyu1pVyQQfSXe6TjPVcoejLMDO3cHRpWGrNzYWOGhoRNCf22kEhmy
         tDe6Gqr2kufhMUwF6a6LOWoXYBrSt4HtFTRhNbu3Rxy9zUz3p1I5O4W1jZQwLlM38fl2
         tYEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294099; x=1796898899;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AeQAW+KjMwWO+6eL4EebzklFrdg+1nrjZ57oMD2ijP4=;
        b=DWe0qSKucXSmqMXOsjBLhOaF4dim8J8cZ4+ulunj+xVvDq3ggKAQhhZ4oyQ+2PPyvG
         i3USDnX1SssiGtTePbJLtjlNd1KCNNbq0LIz2i47xY/mGYOg/cjdrzsEFaNNZprR7pI+
         gtZfW7rFhBdyv66z8zOkYf/33mY+QwuguZiZQN7q4Susvrvr5Qir7+PQnCQWRNDMDfkv
         I0+pka9dAn9HkR44ZdtuIqR35qrWAGFUtsAqZ0YsOtwfX/iH/jo7Xr5bGqczDdUdGU/y
         MiTj3WDFsx3RaoOtfAFioi3nbAF2QLdrnyXdbMji4dO6bpWI2EULDMNopVTNHuZrJQgc
         Kh9A==
X-Forwarded-Encrypted: i=1; AL+hErEPBEXp6cmCBj2h1cStMMrrWZ1VqjxKl4He9fd5xM10kFnsA2hwXUlkESglDPjNXJbOGidV1czd4tAJAS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8W496C8H2pzDUy2cj2VMBQlEK70aeuxXpGCEb09ZMnH0/fPqLc
	gBFIk6xrVsBCjXQD/UXuCa4NtXUz2x/JUHOuf5i5Q51CaeUUKE6EhQgPEI7QHDxPlHX6pOMePuM
	vL01/Rgcmk/uZilSiHj5Q0kxaltcX1nUFsax+LHsEaG//ABgobz9CqiElQZlYCaZdSek=
X-Gm-Gg: AZFdTZeW00WR9+h4wtrTGp6pguXjxnOxCbJMlTs003vzCt2xhk72g89amCEwd1sFBva
	QYAzyc+M5fjV47eM7zu078Ys/xRDBLyQK275eU1gstcYs5Jp5k4KjJkaAZcpuaSW19R8dXXXjLx
	Jq8tWiS7LNHoGT3A4OH62O0ZrBGhW/Hcc1Uquu+hcSkC7FfqDcKIVRQhiTOjBJOUxhHMr+JRR/Y
	RSQQ4/8pWC+yFZDQk+5DHNcnGQFCFpxDPFNlQj1TFk3yUDJOxeKeMP+rYEZ0nOO/MadO7x63g/v
	N83rqHVumdjCmS9uvrc6rgBbiOfJM+MzYiWGhJEpxWmWs1XU0WFaKZsy8OyEIqubdJMbQjMLws1
	qOiVW+V9sFQLgm5LnIWIrhHvQYYgQisHlwzU43oZK+pgzmZ1CdTeXtiHdQ5ix55SMo9pTwvsyX7
	glH25t2euBKgZjwRr3bDXrn1hXCdyyw5X/fW7hKhKG
X-Received: by 2002:a05:622a:5984:b0:55d:2fba:6e79 with SMTP id d75a77b69052e-55d76a4ffa0mr800336541cf.34.1796294099112;
        Thu, 03 Dec 2026 02:34:59 -0800 (PST)
X-Received: by 2002:a05:622a:5984:b0:55d:2fba:6e79 with SMTP id d75a77b69052e-55d76a4ffa0mr800336281cf.34.1796294098414;
        Thu, 03 Dec 2026 02:34:58 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884d01csm359578881cf.21.2026.12.03.02.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:34:57 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 18:34:36 +0800
Subject: [PATCH RFC 3/3] media: qcom: camss: vfe: Move VFE 1080 to the gen3
 code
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
Message-Id: <20261203-camss-vfe-v1-3-d306e66476d4@oss.qualcomm.com>
References: <20261203-camss-vfe-v1-0-d306e66476d4@oss.qualcomm.com>
In-Reply-To: <20261203-camss-vfe-v1-0-d306e66476d4@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294081; l=15347;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=oKvh9F0kUWfNYfTaJdpiY6MV0YSx8DGUhB2Z+SG4JRQ=;
 b=uxxfGBrAaOKgUmYpvauGyjRHpXJDAgv1S6olHAutuYezVK5Lb4qCaGxFX3wxJtahX300qb9N+
 V57I/PrvSo6DXBxDpkLGxx7DnKB4TEGw9lx3hXWN/VWAJ4xTgeXd1N0
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: 0KTn8uTq2G4-P6kBExUJSQv3w0VQJ3lM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX+jO3hq/yyxG4
 Wzik0gvp+nQNIduyUtbA6Z8y5eGTUUqi3+QuBzxeXyjJsSPncCIoTOhDso0yY/kgpYDwMmFTwaJ
 8qUOmiRz4bd+8xawr9rxIg3F5v1qeduObHBjNxiPn9vcM4nX70IQWLw/cpFAEXgOkpM1DeYudSJ
 O7keetXip6QD41BXlU8MhjcZZy2bJ1Bz3lvKLLEoQ5f3aPYDCcJRcJMCtlqMJrqsJlcLSG1MVCP
 ckqWIZ6VEgZ70dkWmhRwhTFNUYj9N7NMBJrggUmxfYH6W8BFtAJlVTLjMg+dP4CTE128857mk64
 MvHgHAVMc+g1IVr149GIRHYWd5b7ShJ5/0HG64KIFEJAv4QcXU5lncTlg4jqbpqej0pNIa9DbUr
 GdEz3o8c6NXyncV+oNVjx2lluFUwTyZ0gmduVz0G8K9bafUlH3TRZ0DjMqauqbT3om3jPEEP7BZ
 9Tmo3KpXCW+8O+JUyqA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX4uCKtqcphfN+
 PYOLGWNT8LNqXIgjZd8K2yBASxMUWEnAVgZ95OyjXgNBmGv6mOy1r4AZHMYbyHBOFlK5U3MqAUh
 eP5i8bNxP6t2JEBEMA8EYXbCMRbFc18=
X-Proofpoint-ORIG-GUID: 0KTn8uTq2G4-P6kBExUJSQv3w0VQJ3lM
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b1145d3 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=7FcK4bxVlDaqwnMZS9sA:9 a=1AYUeTQBw1TBjJvu:21
 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030041

VFE 1080 is programmed like VFE 780 apart from its register layout and
the split address and register update commands. Add the gen3 ops with
the address update operations as vfe_ops_split_aup and use them with a
struct vfe_gen3_cfg describing VFE 1080.

Unlike the other gen3 VFEs, VFE 1080 does not program the frame drop
registers of its VFE lite write masters, describe that in the layout.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/Makefile         |   1 -
 drivers/media/platform/qcom/camss/camss-vfe-1080.c | 213 ---------------------
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c |  58 +++++-
 drivers/media/platform/qcom/camss/camss-vfe.h      |   3 +-
 drivers/media/platform/qcom/camss/camss.c          |  15 +-
 5 files changed, 68 insertions(+), 222 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/Makefile b/drivers/media/platform/qcom/camss/Makefile
index dcc338136e9c0778fb8d75593e9f5b1d11e121fd..66b6fa048418b0aac14ffc2110fb5622b243fc15 100644
--- a/drivers/media/platform/qcom/camss/Makefile
+++ b/drivers/media/platform/qcom/camss/Makefile
@@ -25,7 +25,6 @@ qcom-camss-objs += \
 		camss-vfe-17x.o \
 		camss-vfe-340.o \
 		camss-vfe-480.o \
-		camss-vfe-1080.o \
 		camss-vfe-gen1.o \
 		camss-vfe-gen3.o \
 		camss-vfe-vbif.o \
diff --git a/drivers/media/platform/qcom/camss/camss-vfe-1080.c b/drivers/media/platform/qcom/camss/camss-vfe-1080.c
deleted file mode 100644
index 68798f13fbea892d1e37f396a57c7b7f5f8d22a2..0000000000000000000000000000000000000000
--- a/drivers/media/platform/qcom/camss/camss-vfe-1080.c
+++ /dev/null
@@ -1,213 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/*
- * camss-vfe-1080.c
- *
- * Qualcomm MSM Camera Subsystem - VFE (Video Front End) Module 1080
- *
- * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
- */
-#include <linux/interrupt.h>
-#include <linux/io.h>
-#include <linux/iopoll.h>
-
-#include "camss.h"
-#include "camss-vfe.h"
-
-/* VFE-1080 Bus Register Base Addresses */
-#define BUS_REG_BASE				(vfe_is_lite(vfe) ? 0x800 : 0x1000)
-
-#define VFE_BUS_WM_CGC_OVERRIDE			(BUS_REG_BASE + 0x08)
-#define		WM_CGC_OVERRIDE_ALL			(0x7FFFFFF)
-
-#define VFE_BUS_WM_TEST_BUS_CTRL		(BUS_REG_BASE + 0x128)
-
-#define VFE_BUS_WM_CFG(n)			(BUS_REG_BASE + 0x500 + (n) * 0x100)
-#define		WM_CFG_EN				BIT(0)
-#define		WM_VIR_FRM_EN				BIT(1)
-#define		WM_CFG_MODE				BIT(16)
-#define VFE_BUS_WM_IMAGE_ADDR(n)		(BUS_REG_BASE + 0x504 + (n) * 0x100)
-#define VFE_BUS_WM_FRAME_INCR(n)		(BUS_REG_BASE + 0x508 + (n) * 0x100)
-#define VFE_BUS_WM_IMAGE_CFG_0(n)		(BUS_REG_BASE + 0x50C + (n) * 0x100)
-#define		WM_IMAGE_CFG_0_DEFAULT_WIDTH		(0xFFFF)
-#define VFE_BUS_WM_IMAGE_CFG_2(n)		(BUS_REG_BASE + 0x514 + (n) * 0x100)
-#define		WM_IMAGE_CFG_2_DEFAULT_STRIDE		(0xFFFF)
-#define VFE_BUS_WM_PACKER_CFG(n)		(BUS_REG_BASE + 0x518 + (n) * 0x100)
-
-#define VFE_BUS_WM_IRQ_SUBSAMPLE_PERIOD(n)	(BUS_REG_BASE + 0x530 + (n) * 0x100)
-#define VFE_BUS_WM_IRQ_SUBSAMPLE_PATTERN(n)	(BUS_REG_BASE + 0x534 + (n) * 0x100)
-
-/* VFE lite has no such registers */
-#define VFE_BUS_WM_FRAMEDROP_PERIOD(n)		(BUS_REG_BASE + 0x538 + (n) * 0x100)
-#define VFE_BUS_WM_FRAMEDROP_PATTERN(n)		(BUS_REG_BASE + 0x53C + (n) * 0x100)
-
-#define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x560 + (n) * 0x100)
-#define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x564 + (n) * 0x100)
-
-/*
- * IFE write master client IDs
- *
- * VIDEO_FULL			0
- * VIDEO_DC4_Y			1
- * VIDEO_DC4_C			2
- * VIDEO_DC16_Y			3
- * VIDEO_DC16_C			4
- * DISPLAY_DS2_Y		5
- * DISPLAY_DS2_C		6
- * FD_Y				7
- * FD_C				8
- * PIXEL_RAW			9
- * STATS_AEC_BG			10
- * STATS_AEC_BHIST		11
- * STATS_TINTLESS_BG		12
- * STATS_AWB_BG			13
- * STATS_AWB_BFW		14
- * STATS_AF_BHIST		15
- * STATS_ALSC_BG		16
- * STATS_FLICKER_BAYERRS	17
- * STATS_TMC_BHIST		18
- * PDAF_0			19
- * PDAF_1			20
- * PDAF_2			21
- * PDAF_3			22
- * RDI0				23
- * RDI1				24
- * RDI2				25
- * RDI3				26
- * RDI4				27
- *
- * IFE Lite write master client IDs
- *
- * RDI0			0
- * RDI1			1
- * RDI2			2
- * RDI3			3
- * GAMMA		4
- * STATES_BE		5
- */
-#define RDI_WM(n) ((vfe_is_lite(vfe) ? 0x0 : 0x17) + (n))
-
-static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
-{
-	struct v4l2_pix_format_mplane *pix =
-		&line->video_out.active_fmt.fmt.pix_mp;
-
-	wm = RDI_WM(wm);
-
-	/* no clock gating at bus input */
-	writel(WM_CGC_OVERRIDE_ALL, vfe->base + VFE_BUS_WM_CGC_OVERRIDE);
-
-	writel(0x0, vfe->base + VFE_BUS_WM_TEST_BUS_CTRL);
-
-	writel(ALIGN(pix->plane_fmt[0].bytesperline, 16) * pix->height >> 8,
-	       vfe->base + VFE_BUS_WM_FRAME_INCR(wm));
-	writel((WM_IMAGE_CFG_0_DEFAULT_WIDTH & 0xFFFF),
-	       vfe->base + VFE_BUS_WM_IMAGE_CFG_0(wm));
-	writel(WM_IMAGE_CFG_2_DEFAULT_STRIDE,
-	       vfe->base + VFE_BUS_WM_IMAGE_CFG_2(wm));
-	writel(0, vfe->base + VFE_BUS_WM_PACKER_CFG(wm));
-
-	/* no dropped frames, one irq per frame */
-	if (!vfe_is_lite(vfe)) {
-		writel(0, vfe->base + VFE_BUS_WM_FRAMEDROP_PERIOD(wm));
-		writel(1, vfe->base + VFE_BUS_WM_FRAMEDROP_PATTERN(wm));
-	}
-
-	writel(0, vfe->base + VFE_BUS_WM_IRQ_SUBSAMPLE_PERIOD(wm));
-	writel(1, vfe->base + VFE_BUS_WM_IRQ_SUBSAMPLE_PATTERN(wm));
-
-	writel(1, vfe->base + VFE_BUS_WM_MMU_PREFETCH_CFG(wm));
-	writel(0xFFFFFFFF, vfe->base + VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(wm));
-
-	writel(WM_CFG_EN | WM_CFG_MODE, vfe->base + VFE_BUS_WM_CFG(wm));
-}
-
-static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
-{
-	wm = RDI_WM(wm);
-	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
-}
-
-static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
-			  struct vfe_line *line)
-{
-	wm = RDI_WM(wm);
-	writel(addr >> 8, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
-
-	dev_dbg(vfe->camss->dev, "wm:%d, image buf addr:0x%x\n", wm, addr);
-}
-
-static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
-{
-	int port_id = line_id;
-
-	camss_reg_update(vfe->camss, vfe->id, port_id, false);
-}
-
-static void vfe_reg_update_clear(struct vfe_device *vfe,
-				 enum vfe_line_id line_id)
-{
-	int port_id = line_id;
-
-	camss_reg_update(vfe->camss, vfe->id, port_id, true);
-}
-
-static void vfe_addr_update(struct vfe_device *vfe, enum vfe_line_id line_id)
-{
-	int port_id = line_id;
-
-	camss_addr_update(vfe->camss, vfe->id, port_id, false);
-}
-
-static void vfe_addr_update_clear(struct vfe_device *vfe, enum vfe_line_id line_id)
-{
-	int port_id = line_id;
-
-	camss_addr_update(vfe->camss, vfe->id, port_id, true);
-}
-
-static const struct camss_video_ops vfe_video_ops_1080 = {
-	.queue_buffer = vfe_queue_buffer_v2,
-	.flush_buffers = vfe_flush_buffers,
-};
-
-static void vfe_subdev_init(struct device *dev, struct vfe_device *vfe)
-{
-	vfe->video_ops = vfe_video_ops_1080;
-}
-
-static void vfe_global_reset(struct vfe_device *vfe)
-{
-	vfe_isr_reset_ack(vfe);
-}
-
-static irqreturn_t vfe_isr(int irq, void *dev)
-{
-	/* nop */
-	return IRQ_HANDLED;
-}
-
-static int vfe_halt(struct vfe_device *vfe)
-{
-	/* rely on vfe_disable_output() to stop the VFE */
-	return 0;
-}
-
-const struct vfe_hw_ops vfe_ops_1080 = {
-	.addr_update = vfe_addr_update,
-	.addr_update_clear = vfe_addr_update_clear,
-	.global_reset = vfe_global_reset,
-	.hw_version = vfe_hw_version,
-	.isr = vfe_isr,
-	.pm_domain_off = vfe_pm_domain_off,
-	.pm_domain_on = vfe_pm_domain_on,
-	.reg_update = vfe_reg_update,
-	.reg_update_clear = vfe_reg_update_clear,
-	.subdev_init = vfe_subdev_init,
-	.vfe_disable = vfe_disable,
-	.vfe_enable = vfe_enable_v2,
-	.vfe_halt = vfe_halt,
-	.vfe_wm_start = vfe_wm_start,
-	.vfe_wm_stop = vfe_wm_stop,
-	.vfe_buf_done = vfe_buf_done,
-	.vfe_wm_update = vfe_wm_update,
-};
diff --git a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
index 58304d8d4d50ece62e4bc774522adb9253021787..a4827f95d764276b8bf31f437107deb1f57610d4 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
@@ -21,6 +21,7 @@
  * @rdi_wm_full: WM client ID of RDI0 on a full VFE, it is 0 on a VFE lite
  * @addr_shift: right shift applied to the image address and frame increment
  * @disable_ds: disable the DS4 and DS16 downscalers
+ * @lite_has_framedrop: the VFE lite write masters have frame drop registers
  */
 struct vfe_gen3_cfg {
 	u32 bus_base_full;
@@ -30,6 +31,7 @@ struct vfe_gen3_cfg {
 	u8 rdi_wm_full;
 	u8 addr_shift;
 	bool disable_ds;
+	bool lite_has_framedrop;
 };
 
 #define GEN3_CFG		(vfe->res->gen3_cfg)
@@ -49,11 +51,13 @@ struct vfe_gen3_cfg {
  * VFE_680: 24 = RDI0, 25 = RDI1, 26 = RDI2
  * VFE_690: 16 = RDI0, 17 = RDI1, 18 = RDI2
  * VFE_780: 23 = RDI0, 24 = RDI1, 25 = RDI2
+ * VFE_1080: 23 = RDI0, 24 = RDI1, 25 = RDI2, 26 = RDI3, 27 = RDI4
  *
  * VFE LITE:
  * VFE_680 : 0 = RDI0, 1 = RDI1, 2 = RDI2, 3 = RDI3
  * VFE_690 : 0 = RDI0, 1 = RDI1, 2 = RDI2, 3 = RDI3, 4 = RDI4, 5 = RDI5
  * VFE_780 : 0 = RDI0, 1 = RDI1, 2 = RDI2, 3 = RDI3, 4 = RDI4
+ * VFE_1080: 0 = RDI0, 1 = RDI1, 2 = RDI2, 3 = RDI3
  */
 #define RDI_WM(n)	((vfe_is_lite(vfe) ? 0x0 : GEN3_CFG->rdi_wm_full) + (n))
 
@@ -108,8 +112,10 @@ static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
 			vfe->base + VFE_TOP_CORE_CFG);
 
 	/* no dropped frames, one irq per frame */
-	writel(0, vfe->base + VFE_BUS_WM_FRAMEDROP_PERIOD(wm));
-	writel(1, vfe->base + VFE_BUS_WM_FRAMEDROP_PATTERN(wm));
+	if (!vfe_is_lite(vfe) || GEN3_CFG->lite_has_framedrop) {
+		writel(0, vfe->base + VFE_BUS_WM_FRAMEDROP_PERIOD(wm));
+		writel(1, vfe->base + VFE_BUS_WM_FRAMEDROP_PATTERN(wm));
+	}
 	writel(0, vfe->base + VFE_BUS_WM_IRQ_SUBSAMPLE_PERIOD(wm));
 	writel(1, vfe->base + VFE_BUS_WM_IRQ_SUBSAMPLE_PATTERN(wm));
 
@@ -151,6 +157,21 @@ static inline void vfe_reg_update_clear(struct vfe_device *vfe,
 	camss_reg_update(vfe->camss, vfe->id, port_id, true);
 }
 
+static void vfe_addr_update(struct vfe_device *vfe, enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_addr_update(vfe->camss, vfe->id, port_id, false);
+}
+
+static void vfe_addr_update_clear(struct vfe_device *vfe,
+				  enum vfe_line_id line_id)
+{
+	int port_id = line_id;
+
+	camss_addr_update(vfe->camss, vfe->id, port_id, true);
+}
+
 static const struct camss_video_ops vfe_video_ops_gen3 = {
 	.queue_buffer = vfe_queue_buffer_v2,
 	.flush_buffers = vfe_flush_buffers,
@@ -185,6 +206,7 @@ const struct vfe_gen3_cfg vfe_gen3_cfg_680 = {
 	.wm_base = 0x200,
 	.rdi_wm_full = 24,
 	.addr_shift = 0,
+	.lite_has_framedrop = true,
 };
 
 const struct vfe_gen3_cfg vfe_gen3_cfg_690 = {
@@ -195,6 +217,7 @@ const struct vfe_gen3_cfg vfe_gen3_cfg_690 = {
 	.rdi_wm_full = 0x10,
 	.addr_shift = 0,
 	.disable_ds = true,
+	.lite_has_framedrop = true,
 };
 
 const struct vfe_gen3_cfg vfe_gen3_cfg_780 = {
@@ -204,6 +227,16 @@ const struct vfe_gen3_cfg vfe_gen3_cfg_780 = {
 	.wm_base = 0x200,
 	.rdi_wm_full = 0x17,
 	.addr_shift = 8,
+	.lite_has_framedrop = true,
+};
+
+const struct vfe_gen3_cfg vfe_gen3_cfg_1080 = {
+	.bus_base_full = 0x1000,
+	.bus_base_lite = 0x800,
+	.test_bus_ctrl = 0x128,
+	.wm_base = 0x500,
+	.rdi_wm_full = 0x17,
+	.addr_shift = 8,
 };
 
 const struct vfe_hw_ops vfe_ops_gen3 = {
@@ -223,3 +256,24 @@ const struct vfe_hw_ops vfe_ops_gen3 = {
 	.vfe_buf_done = vfe_buf_done,
 	.vfe_wm_update = vfe_wm_update,
 };
+
+/* VFEs splitting the address and register update commands */
+const struct vfe_hw_ops vfe_ops_split_aup = {
+	.addr_update = vfe_addr_update,
+	.addr_update_clear = vfe_addr_update_clear,
+	.global_reset = vfe_global_reset,
+	.hw_version = vfe_hw_version,
+	.isr = vfe_isr,
+	.pm_domain_off = vfe_pm_domain_off,
+	.pm_domain_on = vfe_pm_domain_on,
+	.reg_update = vfe_reg_update,
+	.reg_update_clear = vfe_reg_update_clear,
+	.subdev_init = vfe_subdev_init,
+	.vfe_disable = vfe_disable,
+	.vfe_enable = vfe_enable_v2,
+	.vfe_halt = vfe_halt,
+	.vfe_wm_start = vfe_wm_start,
+	.vfe_wm_stop = vfe_wm_stop,
+	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_update = vfe_wm_update,
+};
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index 6da997615212f693bde9f5ea8029e823472b05cf..4e937a202296c48fd0d7686141d80c5b33227959 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -254,12 +254,13 @@ extern const struct vfe_hw_ops vfe_ops_4_8;
 extern const struct vfe_hw_ops vfe_ops_170;
 extern const struct vfe_hw_ops vfe_ops_340;
 extern const struct vfe_hw_ops vfe_ops_480;
-extern const struct vfe_hw_ops vfe_ops_1080;
 extern const struct vfe_hw_ops vfe_ops_gen3;
+extern const struct vfe_hw_ops vfe_ops_split_aup;
 
 extern const struct vfe_gen3_cfg vfe_gen3_cfg_680;
 extern const struct vfe_gen3_cfg vfe_gen3_cfg_690;
 extern const struct vfe_gen3_cfg vfe_gen3_cfg_780;
+extern const struct vfe_gen3_cfg vfe_gen3_cfg_1080;
 
 int vfe_get(struct vfe_device *vfe);
 void vfe_put(struct vfe_device *vfe);
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index c3318d82172f0fb0c1e89e8bce85359f2c32359d..05fa7714f5be95025edf04e37d404ee3027852b2 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -144,7 +144,8 @@ static const struct camss_subdev_resources vfe_res_kaanapali[] = {
 			.line_num = 3,
 			.has_pd = true,
 			.pd_name = "ife0",
-			.hw_ops = &vfe_ops_1080,
+			.hw_ops = &vfe_ops_split_aup,
+			.gen3_cfg = &vfe_gen3_cfg_1080,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -169,7 +170,8 @@ static const struct camss_subdev_resources vfe_res_kaanapali[] = {
 			.line_num = 3,
 			.has_pd = true,
 			.pd_name = "ife1",
-			.hw_ops = &vfe_ops_1080,
+			.hw_ops = &vfe_ops_split_aup,
+			.gen3_cfg = &vfe_gen3_cfg_1080,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -194,7 +196,8 @@ static const struct camss_subdev_resources vfe_res_kaanapali[] = {
 			.line_num = 3,
 			.has_pd = true,
 			.pd_name = "ife2",
-			.hw_ops = &vfe_ops_1080,
+			.hw_ops = &vfe_ops_split_aup,
+			.gen3_cfg = &vfe_gen3_cfg_1080,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -214,7 +217,8 @@ static const struct camss_subdev_resources vfe_res_kaanapali[] = {
 		.vfe = {
 			.line_num = 3,
 			.is_lite = true,
-			.hw_ops = &vfe_ops_1080,
+			.hw_ops = &vfe_ops_split_aup,
+			.gen3_cfg = &vfe_gen3_cfg_1080,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -234,7 +238,8 @@ static const struct camss_subdev_resources vfe_res_kaanapali[] = {
 		.vfe = {
 			.line_num = 3,
 			.is_lite = true,
-			.hw_ops = &vfe_ops_1080,
+			.hw_ops = &vfe_ops_split_aup,
+			.gen3_cfg = &vfe_gen3_cfg_1080,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}

-- 
2.34.1

