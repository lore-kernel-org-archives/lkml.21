Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035816;
	b=Kyaa16PcAy9StfcauOpVcBt3H05X7LkDNhtUSBl79gjyWThaAkOv1qsHGL0Fhl9UX2mD
	 CMYKh3PsF183+KoGQ9kHTXnsQmm1aKNx9GqhxA/ae1XSJ4nW6Py4BtVKtjj66GrzGiVVx
	 yyoB4yBArARBd9uU4PXVkpC6DmAy65fyTJCvVpfaVT7KnucT1jdaMrKSIGMz/WXDo1yB3
	 9yJdEtMnTxGPCSKRw0a5yupxT+z3Cv5Xl9uDtzOF4KmmGED5Kfm3vIddOrN9XaYjDz8es
	 FJvByje3NCbgtEretICE/VyRDpuG18FtQXMEb1VMwMUHtxK8sv+Rp0wOaK70JCd4yKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035816;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KMlUOJsvh1mjjFJqCEF2TBS3nXqkhx6Ef/puZFJTL90=;
	b=kVYWValrBZn2Vwt/Vi+vkbAW/yTNH6CDG85I3HpHv27LEeviljrI6ekQbhaE1wlHpwwH
	 KKaPZuOnGbNwxaEx2JGpC8XSV2mgOjrIZeL77nms+jEtwV2LxrNf6WqdlCSi97qx+FsJq
	 VcKniKq8Zl8Y8h1dEyl6hD6xCeByenkm0EHj2CP/QIx5sBUESh8SWJ1kxImm8r0g0kH0g
	 VPZDoSKahslgkAPZzgxWQgLns8nYCiQl9BhSby0K8Msie26BBa0/6AKrfo+SzxUErBBWJ
	 ++RKel9R3QBekcXsYDxxwoA0xMBkFxFY1M1D9aJgRqMeGpZ9JIFRtjTBnrx3/6E4l4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1gbIkcJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDzPCDyI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4CAC606A69A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4CAC606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1gbIkcJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDzPCDyI
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHrUF1969781
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KMlUOJsvh1m
	jjFJqCEF2TBS3nXqkhx6Ef/puZFJTL90=; b=Y1gbIkcJc3Wk44PhyGSo0ED1g0K
	YH4P+3nXJfyHiQ9Rz7g+kUJ0DKM21sLwZ5C05BOdM1ZeVT/j7VBt1rY9WMTXSrj1
	7bBtwriO97fCnnNPv2jbKRjXt8PuNBF9Y9XUqtZOvA0rp/eDCJcHIBmFXEIaXG/2
	ihL7+niPAPjQ2lVAP5GB7FJnZ+n9gtsWgn+880w+XxlrAaYUI1dHLTf/zkS/RyGp
	NeNeMIeyFIbLJ3yvG3hHTlLy2mz+A/Csm7iHC/81sdYQvk47VUlXmxFL5ZaLOkvM
	hxyQuH4HaBa1eD6B6U5E0NgsnvOc1FPfuNqLG/t+0CMa+onHkVTnagQSyDQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793g3pa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94960bd17b5so1592688185a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:50:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035814; x=1796640614; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KMlUOJsvh1mjjFJqCEF2TBS3nXqkhx6Ef/puZFJTL90=;
        b=UDzPCDyI6PYGGsVZRzVvId0moxRgqX+MAzu+8V6d03QIZYES50LdqK3Rjx4HeM5S+t
         n3R2AijpZz102iOOYzSk13GQD6g1Kk77s6blwpbjMptZyWZrRWEMeyZ9tNywOCAUTGGS
         X/lXgdTmhcHZDDzkQK6lCafgTjYlA85yHQP7LuE0yiHWAna15b/8Y+/FMVL/Upq5PmNy
         6b+7DXj/4qUQVwErbrO61A6SissJpept16ClPf9QhGtyABXMzjjqSMVO2DVPWdhkFf9e
         WGuytIcUBBQKJ/tDZPmR84YxjjthNcmyhzEdAsJC1Mii7/naHwZDAQZuJwamdFTt/nf/
         E1rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035814; x=1796640614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KMlUOJsvh1mjjFJqCEF2TBS3nXqkhx6Ef/puZFJTL90=;
        b=yNN9np5dnZkd9KIs5AKOKyMBe7wqtkYGk323Il9M6nniUw8SEpgUxDgRFmHiTwW+bV
         EiyFsApyRUurzjTVLZoncnfg9W5sJuWAa9NIK4nQL0wE/5bzPE4jwOqzXn2HMh28Ff+5
         VL5FP7VJJqoPehIFsewCzjRlwhWh3Ay8UgbUULRbKdrqGGDWdHRVCUoxpSGjO96t/mtk
         lQfTaLSGVPM+eWqmFxpFqXjXMk4/0GMRlZXQeKrP9bc+nnPAqfVGIbQnt1wmUjCyKAR7
         89hyaocw9HrTB57mNxyCLRCvkNUV8xagqIZy2Yf6oOuORKSVN6JTNzlZG1yrH4GM46Rk
         jeXA==
X-Forwarded-Encrypted: i=1; AL+hErHvjp9crgrfcgMRjTJxfKr4dMv9YeRA5FwcsisKJo0mXO64V92B6e5DJm1OJLnB/WI2YHk+3rzjfmYo1m0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0rKxXv0E1Jb497k0Rk6QNDjTKsavmzFel9olPsJEDsVX9nQoZ
	Hx7kGJ4/2Md9xycnScQpKZI8iTRcPZyXm3TQrQsaxQRc4S6WaK+rU4BMYlB7b/d5MFg+Tvabowe
	sd2V+3Tp29qA1t6Vk4+PGdD5GqQDG2ySbjHVvDkMFEPUnFTuS6wTu43mUkicEBMH/lJc=
X-Gm-Gg: AZFdTZexeOUQa9Q+eTew92OBz0CWG4MnbU3UVDErPSu8Wnf8hZHNYMflkrOtvfEpnWl
	mV3sbxUyAhzoq7pxXvLVwyOuK7m+ljjVLjhDRFSFkns6go3xhXdS4JRU2DlSy+KnrSAg41/gcgN
	4I/pu4+1/PXrZn29Ajb5Z58BETYk8XEqTx1E6YAw+cpfmHpSwy4KdcEZh/VNkB7FYscF5q5SVzL
	j0RsR3zU94sjX6+4JxFXl2xkQ1nYrueaJ1qs6YVfzFG7yBJG88Di2XOFWtCwxTRXebhA/ifCb/C
	qhlTKJHDgwXmKlepCetfcSPJb5pVN9bTu7YfL7xp9dthblHs4lB9vWPRmbyQA+5UUSg8ydPT6dv
	XKX9oKdQagHOqBMeEZMRvj/8zVdPn3p5xOZ7u16wSTAehFbbfQWXpMniLs3Wom3kSWgeey2CETg
	==
X-Received: by 2002:a05:620a:4146:b0:949:6841:60d4 with SMTP id af79cd13be357-949ba95e5eamr5876314385a.24.1796035814104;
        Mon, 30 Nov 2026 02:50:14 -0800 (PST)
X-Received: by 2002:a05:620a:4146:b0:949:6841:60d4 with SMTP id af79cd13be357-949ba95e5eamr5876310885a.24.1796035813612;
        Mon, 30 Nov 2026 02:50:13 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:12 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 07/10] media: qcom: cam-icc: add the SA8775P data
Date: Mon, 30 Nov 2026 12:49:52 +0200
Message-Id: <20261130104955.1288089-8-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXwDCnRpb71NZb
 5zXeZEPd7GkAE3NMlgUTZdOPRe44/0I7/CCfpSPfhM6/Q/SzdpZ1PFkwaQOZLJgFJgdENIBX5jm
 LGW07qG0ZXNvnn2mLr7agsOIYBpPTNg=
X-Proofpoint-ORIG-GUID: fyzSV1yhxmOb6kLBhKc3buhTom1KAnvS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXxHFxi5MqfYA3
 9/z1hbwMjJIASaWsWPG0u5Yz1FcefPU3n6uz7pU8FIbr9QGwkXnZBzBglGKfnfzVQX/1LKX8gC7
 dW2oAWrTzYP2mPOeGaThUcaImd2QgDeK8kJlt1q+TqTkWA9ZiC2WJY5ttoSXS6LD9KQKiL6I+Uy
 GvU/jbu7phHc/1N3Qlm7nYxPb5QQkaAyDC6PEV15052k5rlGGEHmj9nRMoQ6agc7pdarpn/43l1
 SFzpIfhuA8rouIcqHgGlmuqTTx8zRrMX3Q1Ux8QF7v+nKdf+ynylsz65PvU8YX71dqaSdC54yrq
 7OwVDd0wvu9qdtJ/7QussOnFIoTJWGqEKWTusnfsfmqUOupwlC0PTlc5vbS6/KXh+OkuQatMo5N
 UesOXDN7kzU7ia6an+K6zxkBL4xGXkrnZtMgJOjc7eyXD4pz1obGlVRgnwcZaDgW/Q2sL8mL0/b
 lnwUEy0XN6CLf8D3xDg==
X-Proofpoint-GUID: fyzSV1yhxmOb6kLBhKc3buhTom1KAnvS
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d54e6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=V0DPFgaW3eBd6IBNWVMA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the SA8775P camera NoC nodes, AHB levels, MMCX and MXC rails,
static QoS settings and error interrupt sources. The port list, the AHB
levels, the rail levels and the QoS values are taken from the
downstream camera driver of this SoC. The camera NoC rate is set on the
fast AHB clock source.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/cam-icc/Makefile  |   3 +-
 .../platform/qcom/cam-icc/qcom-cam-icc-core.c |  15 +--
 .../platform/qcom/cam-icc/qcom-cam-icc-core.h |   3 +-
 .../qcom/cam-icc/qcom-cam-icc-sa8775p.c       | 116 ++++++++++++++++++
 .../qcom/cam-icc/qcom-cam-icc-sc7280.c        |   4 +-
 .../qcom/cam-icc/qcom-cam-icc-sm8250.c        |   4 +-
 6 files changed, 132 insertions(+), 13 deletions(-)
 create mode 100644 drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c

diff --git a/drivers/media/platform/qcom/cam-icc/Makefile b/drivers/media/platform/qcom/cam-icc/Makefile
index 346abef8c51c..60d714bfce57 100644
--- a/drivers/media/platform/qcom/cam-icc/Makefile
+++ b/drivers/media/platform/qcom/cam-icc/Makefile
@@ -1,4 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0-only
-qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sc7280.o qcom-cam-icc-sm8250.o
+qcom-cam-icc-y := qcom-cam-icc-core.o qcom-cam-icc-sa8775p.o qcom-cam-icc-sc7280.o \
+		  qcom-cam-icc-sm8250.o
 
 obj-$(CONFIG_QCOM_CAM_ICC) += qcom-cam-icc.o
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
index c57ad7c4427e..ad065c6038b7 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.c
@@ -321,10 +321,10 @@ static void qcom_cam_icc_irq_init(struct qcom_cam_icc *camnoc)
 		writel(err->enable_val, camnoc->base + err->base + err->enable_off);
 	}
 
-	if (data->erl) {
-		writel(1, camnoc->base + data->erl->base + QCOM_CAM_ICC_ERL_ERRCLR);
+	if (data->err_logger) {
+		writel(1, camnoc->base + data->err_logger->base + QCOM_CAM_ICC_ERL_ERRCLR);
 		writel(QCOM_CAM_ICC_ERL_MAINCTL_STALL_EN | QCOM_CAM_ICC_ERL_MAINCTL_FAULT_EN,
-		       camnoc->base + data->erl->base + QCOM_CAM_ICC_ERL_MAINCTL);
+		       camnoc->base + data->err_logger->base + QCOM_CAM_ICC_ERL_MAINCTL);
 	}
 
 	writel(camnoc->irq_mask, camnoc->base + data->sbm->enable_reg);
@@ -332,7 +332,7 @@ static void qcom_cam_icc_irq_init(struct qcom_cam_icc *camnoc)
 
 static void qcom_cam_icc_erl_handle(struct qcom_cam_icc *camnoc)
 {
-	void __iomem *erl = camnoc->base + camnoc->data->erl->base;
+	void __iomem *erl = camnoc->base + camnoc->data->err_logger->base;
 	u32 log0 = readl(erl + QCOM_CAM_ICC_ERL_ERRLOG0);
 
 	dev_err_ratelimited(camnoc->dev, "slave error, code %lu, errlog0 %#x, errlog1 %#x\n",
@@ -362,7 +362,7 @@ static irqreturn_t qcom_cam_icc_irq(int irq, void *dev_id)
 	writel(enable & ~pending, camnoc->base + data->sbm->enable_reg);
 	writel(data->sbm->clear_val, camnoc->base + data->sbm->clear_reg);
 
-	if (data->erl && (pending & data->erl->sbm_mask))
+	if (data->err_logger && (pending & data->err_logger->sbm_mask))
 		qcom_cam_icc_erl_handle(camnoc);
 
 	for (i = 0; i < data->num_irq_errs; i++) {
@@ -390,8 +390,8 @@ static int qcom_cam_icc_irq_request(struct platform_device *pdev, struct qcom_ca
 	for (i = 0; i < data->num_irq_errs; i++)
 		camnoc->irq_mask |= data->irq_errs[i].sbm_mask;
 
-	if (data->erl)
-		camnoc->irq_mask |= data->erl->sbm_mask;
+	if (data->err_logger)
+		camnoc->irq_mask |= data->err_logger->sbm_mask;
 
 	irq = platform_get_irq(pdev, 0);
 	if (irq < 0)
@@ -493,6 +493,7 @@ static int qcom_cam_icc_opp_init(struct qcom_cam_icc *camnoc)
 }
 
 static const struct of_device_id qcom_cam_icc_of_match[] = {
+	{ .compatible = "qcom,sa8775p-cam-icc", .data = &qcom_cam_icc_sa8775p_data },
 	{ .compatible = "qcom,sc7280-cam-icc", .data = &qcom_cam_icc_sc7280_data },
 	{ .compatible = "qcom,sm8250-cam-icc", .data = &qcom_cam_icc_sm8250_data },
 	{ }
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
index 9cb665d31d95..c79749fe8daa 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-core.h
@@ -90,7 +90,7 @@ struct qcom_cam_icc_data {
 	const struct qcom_cam_icc_sbm *sbm;
 	const struct qcom_cam_icc_irq_err *irq_errs;
 	size_t num_irq_errs;
-	const struct qcom_cam_icc_erl *erl;
+	const struct qcom_cam_icc_erl *err_logger;
 };
 
 #define CAMNOC_PORT(_id, _name, _link)			\
@@ -139,6 +139,7 @@ struct qcom_cam_icc_data {
 		.clear_off = QCOM_CAM_ICC_##_type##ERRCLR_LOW,		\
 	}
 
+extern const struct qcom_cam_icc_data qcom_cam_icc_sa8775p_data;
 extern const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data;
 extern const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data;
 
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c
new file mode 100644
index 000000000000..ae646298c5d9
--- /dev/null
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sa8775p.c
@@ -0,0 +1,116 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/array_size.h>
+#include <linux/bits.h>
+#include <linux/pm_domain.h>
+
+#include <dt-bindings/interconnect/qcom,sa8775p-cam-icc.h>
+
+#include "qcom-cam-icc-core.h"
+
+#define SA8775P_RT0		0x6200
+#define SA8775P_RT1		0x6400
+#define SA8775P_RT2		0x6600
+#define SA8775P_NRT0		0x5c00
+#define SA8775P_NRT1		0x5e00
+#define SA8775P_NRT2		0x6000
+
+enum {
+	SA8775P_CAMNOC_RT_WR0 = SLAVE_CAMNOC_AHB + 1,
+	SA8775P_CAMNOC_RT_WR1,
+	SA8775P_CAMNOC_NUM_NODES,
+};
+
+static const struct qcom_cam_icc_node sa8775p_nodes[] = {
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RT_WR0, "camnoc_ife_rt_wr0", SA8775P_CAMNOC_RT_WR0),
+	CAMNOC_PORT(MASTER_CAMNOC_IFE_RT_WR1, "camnoc_ife_rt_wr1", SA8775P_CAMNOC_RT_WR1),
+	{
+		.name	= "camnoc_ahb",
+		.id = MASTER_CAMNOC_AHB,
+		.num_links = 1,
+		.links = { SLAVE_CAMNOC_AHB },
+	},
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_HF, "camnoc_hf", "hf"),
+	CAMNOC_LINK_SLAVE(SLAVE_CAMNOC_AHB, "camnoc_ahb_slv", "cfg"),
+	CAMNOC_INTERNAL(SA8775P_CAMNOC_RT_WR0, "camnoc_rt_wr0", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM),
+	CAMNOC_INTERNAL(SA8775P_CAMNOC_RT_WR1, "camnoc_rt_wr1", SLAVE_CAMNOC_HF,
+			QCOM_CAM_ICC_MERGE_SUM),
+};
+
+static const struct qcom_cam_icc_ahb_level sa8775p_ahb_levels[] = {
+	{ .cfg_kbps = 76800,	.slow_ahb_rate = 80000000 },
+	{ .cfg_kbps = 150000,	.slow_ahb_rate = 80000000 },
+	{ .cfg_kbps = 300000,	.slow_ahb_rate = 80000000 },
+};
+
+static const char * const sa8775p_rail_pd_names[] = { "mmcx", "mxc" };
+
+static const struct dev_pm_domain_attach_data sa8775p_rail_pd_data = {
+	.pd_names = sa8775p_rail_pd_names,
+	.num_pd_names = ARRAY_SIZE(sa8775p_rail_pd_names),
+	.pd_flags = PD_FLAG_REQUIRED_OPP,
+};
+
+static const struct qcom_cam_icc_qos sa8775p_qos[] = {
+	CAMNOC_QOS(SA8775P_RT0, PRIORITYLUT_LOW, 0x0),
+	CAMNOC_QOS(SA8775P_RT0, PRIORITYLUT_HIGH, 0x0),
+	CAMNOC_QOS(SA8775P_RT0, URGENCY_LOW, 0x1003),
+	CAMNOC_QOS(SA8775P_RT0, DANGERLUT_LOW, 0x0),
+	CAMNOC_QOS(SA8775P_RT0, SAFELUT_LOW, 0xffff),
+	CAMNOC_QOS(SA8775P_RT1, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SA8775P_RT1, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SA8775P_RT1, URGENCY_LOW, 0x1b30),
+	CAMNOC_QOS(SA8775P_RT1, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SA8775P_RT1, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SA8775P_RT2, PRIORITYLUT_LOW, 0x66665433),
+	CAMNOC_QOS(SA8775P_RT2, PRIORITYLUT_HIGH, 0x66666666),
+	CAMNOC_QOS(SA8775P_RT2, URGENCY_LOW, 0x1b30),
+	CAMNOC_QOS(SA8775P_RT2, DANGERLUT_LOW, 0xffffff00),
+	CAMNOC_QOS(SA8775P_RT2, SAFELUT_LOW, 0xf),
+	CAMNOC_QOS(SA8775P_NRT0, PRIORITYLUT_LOW, 0x0),
+	CAMNOC_QOS(SA8775P_NRT0, PRIORITYLUT_HIGH, 0x0),
+	CAMNOC_QOS(SA8775P_NRT0, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SA8775P_NRT1, PRIORITYLUT_LOW, 0x0),
+	CAMNOC_QOS(SA8775P_NRT1, PRIORITYLUT_HIGH, 0x0),
+	CAMNOC_QOS(SA8775P_NRT1, URGENCY_LOW, 0x3),
+	CAMNOC_QOS(SA8775P_NRT2, PRIORITYLUT_LOW, 0x33333333),
+	CAMNOC_QOS(SA8775P_NRT2, PRIORITYLUT_HIGH, 0x33333333),
+	CAMNOC_QOS(SA8775P_NRT2, URGENCY_LOW, 0x30),
+};
+
+static const struct qcom_cam_icc_sbm sa8775p_sbm = {
+	.enable_reg = 0x240,
+	.status_reg = 0x248,
+	.clear_reg = 0x280,
+	.clear_val = 0x1,
+};
+
+static const struct qcom_cam_icc_irq_err sa8775p_irq_errs[] = {
+	CAMNOC_IRQ_ERR("nrt1 decode", BIT(2), SA8775P_NRT1, DEC, 0xff),
+};
+
+static const struct qcom_cam_icc_erl sa8775p_err_log = {
+	.base = 0x0000,
+	.sbm_mask = BIT(0),
+};
+
+const struct qcom_cam_icc_data qcom_cam_icc_sa8775p_data = {
+	.rate_clk	= "fast_ahb_src",
+	.nodes		= sa8775p_nodes,
+	.num_nodes	= ARRAY_SIZE(sa8775p_nodes),
+	.num_ids	= SA8775P_CAMNOC_NUM_NODES,
+	.ahb_levels	= sa8775p_ahb_levels,
+	.num_ahb_levels	= ARRAY_SIZE(sa8775p_ahb_levels),
+	.ahb_id		= SLAVE_CAMNOC_AHB,
+	.rail_pd_data	= &sa8775p_rail_pd_data,
+	.qos		= sa8775p_qos,
+	.num_qos	= ARRAY_SIZE(sa8775p_qos),
+	.sbm		= &sa8775p_sbm,
+	.irq_errs	= sa8775p_irq_errs,
+	.num_irq_errs	= ARRAY_SIZE(sa8775p_irq_errs),
+	.err_logger	= &sa8775p_err_log,
+};
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
index 4bee299bd15c..a23349d64722 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sc7280.c
@@ -120,7 +120,7 @@ static const struct qcom_cam_icc_irq_err sc7280_irq_errs[] = {
 	CAMNOC_IRQ_ERR("nrt_niu_1 encode", BIT(4), SC7280_NRT_NIU_1, ENC, 1),
 };
 
-static const struct qcom_cam_icc_erl sc7280_erl = {
+static const struct qcom_cam_icc_erl sc7280_err_log = {
 	.base = SC7280_ERL,
 	.sbm_mask = BIT(0),
 };
@@ -139,5 +139,5 @@ const struct qcom_cam_icc_data qcom_cam_icc_sc7280_data = {
 	.sbm		= &sc7280_sbm,
 	.irq_errs	= sc7280_irq_errs,
 	.num_irq_errs	= ARRAY_SIZE(sc7280_irq_errs),
-	.erl		= &sc7280_erl,
+	.err_logger	= &sc7280_err_log,
 };
diff --git a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
index 4a74fc71de67..c69bb387aa93 100644
--- a/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
+++ b/drivers/media/platform/qcom/cam-icc/qcom-cam-icc-sm8250.c
@@ -113,7 +113,7 @@ static const struct qcom_cam_icc_irq_err sm8250_irq_errs[] = {
 	CAMNOC_IRQ_ERR("ipe_bps_wr encode", BIT(4), SM8250_IPE_BPS_WR, ENC, 1),
 };
 
-static const struct qcom_cam_icc_erl sm8250_erl = {
+static const struct qcom_cam_icc_erl sm8250_err_log = {
 	.base = 0x7000,
 	.sbm_mask = BIT(0),
 };
@@ -132,5 +132,5 @@ const struct qcom_cam_icc_data qcom_cam_icc_sm8250_data = {
 	.sbm		= &sm8250_sbm,
 	.irq_errs	= sm8250_irq_errs,
 	.num_irq_errs	= ARRAY_SIZE(sm8250_irq_errs),
-	.erl		= &sm8250_erl,
+	.err_logger	= &sm8250_err_log,
 };
-- 
2.25.1

