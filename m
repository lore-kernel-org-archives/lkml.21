Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986487;
	b=C/TeFEmABnnJo+XV/Y//QWG37X7cGxUNj1DroQ/hOg2yVsE8m1x8BDrNCpurXkX0CnaR
	 UTnoM6UHjyCUIWKMd3ADoF+HZfrZHfvkoPBXwapmh8FiL8byHhNfHbaItR5qdSizAHZcd
	 RySoz9IXnai27EIZYmBW+BmPVCmYS3HbSx3f/tpPCjmEJr5pVIG4UB0F45k6PoQxr9D0L
	 lFxMgA4KOULlGO0676oQVMbmVepe7CDdKUBxXS1uEqrxH7GzDJuzWlM28fIYOMJUpF6DV
	 K45g9YHRxmqScyWfww7mQgsPwrGoWUkH3lJJ2wBuVYovYSAaluXFzfgd2KS04R0ZV1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986487;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
	b=kf4CBO2mIfEyZl99ickTdtr6BZl0y2OQ19P/dgBnvi1kd811O33rBpUE8tk7dPdOxxPY
	 y7GvfEUrvizlMK6OhRuEFs3molklg4S3vJgR3uLRlcxr+T/fF0CzXOKiyCYNOewCXk9US
	 tTQwubgeXofPWcs4wNkAWORL/I1oKTpPYJVwBRC1XrOTkngBp5FFfYUySh0Mp51FzyzEI
	 UIXfwaNyRO9Uhai7pNP+78PU+PxpQPmhDWYGQhW5gA/Mx6vHzbkz67X7dA+M3EHL442ax
	 Mrp2poWuFo5dNaa7bG/MZ4phf+J0Gd5aM62UzZr0u6JDAfFJmb5mzq+59or+4TY7+6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljV7gIyF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMub8WYt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB1D606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BB1D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ljV7gIyF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aMub8WYt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAIR074114
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ljV7gIyFh7go2JqT
	fOYsXWt2bsoLKO+n4cYYbA1Y/s4Nr86MbILAWXO3l3njaPrQnKHmfbiAB71VQ8eM
	dP2ul9Zn6KGVNKZN6NGLu4Bo1TRh+lko3EcOfZh1dNgs6Qmhwq5Dy0KM2jpm9Tpc
	4DoTwKwXnU1sKmKakQ+kYpE2LX8cKWAuOnbZkwP2aPJX9hpQSESDRJN23uBeJLRz
	hHC1vOU8iabDV9L2baddHtF5dI0G49g79oIKUvy6L+KGC+STu3k0UAofjMLH6DIa
	Lya/qOxnzDEjvIi8xJbqY/S2JD5qQ+pjm9nzZyz7NdsNeZrdopRqt0SE+1aRhdPi
	jXTHFA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91043-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:45 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so686131a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986484; x=1797591284; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=aMub8WYtUH7Mgj/Pmhxu10iHyoYzFp7XsQqSHvQNvCUp4RYR5TcdH9lqrwnMJq6gri
         2jHmL+I6UBwAp/50j06aXsJq+mlweYCmsQQpycbrFx+nF8aCNm2l9CVXpNo6Zm/oN62k
         pQyDm1R9YZyHjk1v4fUQlH9V2xZMYZI2LetCjJasU1cD9PsP7OgaqyouotU2U13ohege
         23E79cWp4AcFNbqJ8joH6qTY7g1AbX15l0UZ5zkuMbJqXH6E9OLtNu/JC33ZV6dpJcuI
         xGgxARDU4RRVIDaIX2OThgn+oMVOhm9wT/+T64XjMu2HnHIhV4z91SrqdeifV4MciVYq
         7jaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986484; x=1797591284;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=bPQQI5Zvc+lF8xjo1FV/KIhd3AsSqBdc6dlg1s3YSxxLNZMbgV6I8DdLq/KTJC69wK
         4sOLOF6SrwvyF6tf2weVi2SfWrpxP5ZyF+Ovoe7fIF6P2b7VXRV5qM/a8nwDH4//iKTz
         tpy3PKo0/CNLOcdWIbA21HDpLmcRcv86gSd6oA4UIQMIpkt8OXSZacLsOyFafGly5X7y
         4+79OA3mmdjZhMGAuAgooDOLcQGETenyC0GMIRiAnIejbwXFuwhzrRmxekk1jg6qV297
         T67aPPwa/GXIm/nIN8hz+5UfwWEPKSSLcquxso6PSQszm85cKvaF8oeG+I2iOquH4SIn
         S1cw==
X-Forwarded-Encrypted: i=1; AL+hErHIvXXy9/qCYrAb0ck09FjM+Iix7NjFK5QZxQrWiXWjBIIkqVprfuPf1xNaaMDpTHJ4bszTRaYL4Jq9Ecw=@vger.kernel.org
X-Gm-Message-State: AB4q+uErCLCayuRRnJfT+SNV7VaBP2IqxY0m9K0ip9YkHDLcLsBR9zUa
	CZyS6Rd+U6vJaJU0wk6fCH3omA1scEnuu9G8y7w+vWyKSWkM3loknq7nejE6eJtTQg+50lTuuTj
	MtzYzyV5n+On9puJVC6X/2+Ew5UrZ2GGzDw9Cq/onRMZIPKeiJe1nfyiLZLy/NYaCVl4=
X-Gm-Gg: AZFdTZed7GapLtMujCObEeWCs4ClSYMuWcBfUoJRF57TNQe92VAU/t2RFCqgAKhnYzl
	VbNp4UFW9e+01p1cG3aF+iobANIBX3KZnvGR1nbwz8gH0ud2reJdxcQ4ye0SJ8iIbr4MaGqiYvv
	hGWTW59F7mt7e/p05JxnqIQkniPNSX6mu7XQARLZ6XxombYJ/u/WMosBRU01W4O2gzFsxg417Iw
	LnQupPoSSe2mF0TFid5DW2Yc788+3q5wS2ga59fjekW9Yc9BJRjvOBdOOnugcaNBz1pohX+7nwV
	Uw6MENrq3h/Fxkhq3qLCoFm6oMrK+Mm+fOcbNct+otvWGRvFQ941E6Czxw1JIAN4lJ9zF1O78ak
	SD+F6KlsIzuL/D+qvLt+ZcMrUr8L8a3ZqnZhoPYpFRqQ0ElHl8shOWd4FcRW0m1kjtH7TjB1u64
	g=
X-Received: by 2002:a17:90b:2681:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b8ba810f43mr1849052a91.18.1796986483946;
        Fri, 11 Dec 2026 02:54:43 -0800 (PST)
X-Received: by 2002:a17:90b:2681:b0:3b4:402:b3fa with SMTP id 98e67ed59e1d1-3b8ba810f43mr1849028a91.18.1796986483493;
        Fri, 11 Dec 2026 02:54:43 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:43 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:49 +0530
Subject: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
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
Message-Id: <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=2859;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=gtsGUoS6D+p7iTLeYP8bYkfdrmRXnzW6DorfdZshJHQ=;
 b=j3qpfY8NvCPMnu+C9c5hUrzZ7lcEKbWprRYaImHlsPePTdwp9veSsBlndFPq1EyT4sp/XfPon
 sv92h5SFb7iBNDMixWAcxY+F0BHMOeAluIGMrUlmZ7WcrfgQmBuuhlC
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXzBu51N6ug7MU
 xy7CXV/ToqEK2FKzrI2dUWBDZgUtpH0V/HRVjkQKDWfV2DkuB1XTxMi0mIZfti/o/l/NTfy4xMh
 EitEWE/nWbkzR//vK89aDCewJeKT2bs=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bd675 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: CPCHhzFcbgEIpYk1i8IWNK4h_WrnJEg1
X-Proofpoint-ORIG-GUID: CPCHhzFcbgEIpYk1i8IWNK4h_WrnJEg1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX+MGwYsqWxAEa
 1rzm6ZLs+agWls0Fst/XIzo7RKBzOppdeUoTu8NjLXOcTE6TIkDvQJj8wGyqj8auaR6p1r81wYx
 SrLKHzHRRyYNTSHaL5rdmzlGahIX13aVp+8TXhK29aD1rQCU57QRm4ojJdxd7XgW/oXABBPk14W
 qSSOKyLxdn5Wtv6jxutVumvhGyLy3Nszw19GG6Xwpz8CnKcMbjL4Yus1Y3DdV4lBMau3rkmpw9R
 a0cWako4uADdeivMjLhSl9OJBQDMn9uKhUI5Tkcg/gI8BD0I1ziQp8xU8NuRNZ6+Ghn94oqIO7w
 05yH0I0iXjaye2qzCQGvRuqi2KroPfJNMCQpiXvZ2YjHnIBq5KK45Oa0dZzWFrm1WZ4V+redk+Q
 sFjAc5p6++gNjRrZCVHuTO0T8d7QOlfybBoHRTPDGLrLhMfexdwgn0IaD7m6aY66ag5Qq5NRY2O
 IGYADkbN1UwM5yVOlaA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
MDSS revisions used by Nord.

This adds:
- INTF_9 and INTF_10 to enum dpu_intf
- matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
- interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx

The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
which matches how MDP_INTFn_INTR(intf) derives the index.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
 3 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
index 5b7cd5241f45..c9c297ca080c 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
@@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
 		MDP_INTF_REV_7xxx_INTR_EN(8),
 		MDP_INTF_REV_7xxx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(9),
+		MDP_INTF_REV_7xxx_INTR_EN(9),
+		MDP_INTF_REV_7xxx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_7xxx_INTR_CLEAR(10),
+		MDP_INTF_REV_7xxx_INTR_EN(10),
+		MDP_INTF_REV_7xxx_INTR_STATUS(10)
+	},
 };
 
 /*
@@ -282,6 +292,16 @@ static const struct dpu_intr_reg dpu_intr_set_13xx[] = {
 		MDP_INTF_REV_13xx_INTR_EN(8),
 		MDP_INTF_REV_13xx_INTR_STATUS(8)
 	},
+	[MDP_INTF9_INTR] = {
+		MDP_INTF_REV_13xx_INTR_CLEAR(9),
+		MDP_INTF_REV_13xx_INTR_EN(9),
+		MDP_INTF_REV_13xx_INTR_STATUS(9)
+	},
+	[MDP_INTF10_INTR] = {
+		MDP_INTF_REV_13xx_INTR_CLEAR(10),
+		MDP_INTF_REV_13xx_INTR_EN(10),
+		MDP_INTF_REV_13xx_INTR_STATUS(10)
+	},
 };
 
 #define DPU_IRQ_MASK(irq_idx)	(BIT(DPU_IRQ_BIT(irq_idx)))
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
index 142358a105c5..7b8a04f8d209 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
@@ -27,6 +27,8 @@ enum dpu_hw_intr_reg {
 	MDP_INTF6_INTR,
 	MDP_INTF7_INTR,
 	MDP_INTF8_INTR,
+	MDP_INTF9_INTR,
+	MDP_INTF10_INTR,
 	MDP_INTF1_TEAR_INTR,
 	MDP_INTF2_TEAR_INTR,
 	MDP_AD4_0_INTR,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
index 0e65bf5ddc4a..7eccb4d2c65e 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
@@ -226,6 +226,8 @@ enum dpu_intf {
 	INTF_6,
 	INTF_7,
 	INTF_8,
+	INTF_9,
+	INTF_10,
 	INTF_MAX
 };
 

-- 
2.34.1

