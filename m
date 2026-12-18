Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599371;
	b=E+QSCTzXD7UDIdLAyBdSn06EfNUbW2NRt0pKNUXFzUddQj5k4/8G6V4u45JBIwVNmJfy
	 gM9ASw6ObY5q0YizXepYc+3J3Ev4+no+fTz8pb1a9zAFL7QV4G+A8c3yDZkQ+agT9XOSP
	 IjYmZPmDCk+hewzrdyuTZvi6SNjn5zZ+HoxTR8zKjtztkZYHNnfgx4u9kFntOMkwFvpuD
	 boxSjGNU65MIOkogmZQk+d+7LQF/1VeIYmiPi4MhostOq1I0jbRk1+O0n9ivtvCja8NTX
	 gzI0XCUpLLu4FQgNrBsr0JJn0+2MdCpyQ0/h9/U5B2DdWby1wmxsL3rBm2dK4AGODBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599371;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
	b=NvufPV3UjHEuJRW1wJUqio9tO90HSFFaiY7QNUxY+2P7WZ+eKynzRwPEUJuH10BTUazr
	 jBc4An4kCOty6R8Hu8zgbPcZ49up3gzXu1ivCGBWGl+iHqAPH71Oy33MOiHOgPZMubqXn
	 L9WpMHYz9DdUZs+A+9Xs3gXymhTDpVrLdsIXq3ROGCBErfyXAmMn4G824Th0gYe/Nxl9F
	 rQ4CEJ4Mq4hgiPsLmqrTe8F9giIxPl5lRa0FLOjsZUTk4FP8+dk1zaZ9nyk4PIHOlnm43
	 OvcKx5z1MyzOMbfyJbiwJ9CqY3noPjYr8ScBT+PVnWPnORRuBk8a4tiTXYMKKfHQufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZN+h1Bxz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VK1M59oK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B554D606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B554D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZN+h1Bxz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VK1M59oK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICS6FH1633793
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ZN+h1BxzZe1NjcCE
	1lvPKyJlym7MDBaoNlNRjfXgvL3HF/kJEvMe7iUDa72DAI1oacXHAExavzACXnsc
	U3e7QDNtAYazh2D8vh18JNl8ZpvsiXx1NuYjWJMHfZOJjsKR/B4aao6BgCqKkaBZ
	24tT2Bfc4xrDGvstJQGslGtEs7NdcRIneexAQnSRtkXMCbeHS7OaEonTW9mARESQ
	EZUa2R9u2LCI3OK367mdXGXvFpfgd5WgxE+UNo/3x9XXLu7Irgc0N4+Ggd9tuFEy
	WHNbqrLG1oSjLkSR6qZ56nCofSYrvs6H8bPP8uFvh/pYLgeKqvy61pwVK09u63C1
	z+xWNQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3r5fa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:09:29 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e4825e0729so2303178b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:09:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599369; x=1798204169; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=VK1M59oKh+zVkyFJB5la6l2jCauPbzIadUHBSQ9Nv3UQi9SZRlVLMMMszmOP4ec+ZY
         Wcj+HKtPuIgyjlakKVwyhpG1AT/+ey3sWEk2zcUbUEETXwLJNuowA4+i2Cd8pPP6nlwj
         bNbViL1sey5n0ggTmXVuOOf9jcQHg+2iJc2p3x8cJRXsULBbTRRCS6juIbOTsTnG/8gr
         d0Xxyh5KHQf9CbdO2WJXfwjvCVf7EfVDLDOb6hdhNnUNEQjEh5KGJf4JDS/fa5fPxKts
         b7NOLGttLDCNV/0B4VjNfFAUF+96u4sA35vqloyZPsOFwlmQOgU3Iqg1aG7jHgjI5azw
         9KDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599369; x=1798204169;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=Q+UegCjpyyqSHjQIstkd9W31YNQXoqV9tZzggjyI4JtboCLW095I+h31fkyKgJjpYH
         lbWfjHMtBkeP7d7g0KpEH5ttvUHafW76QRvYQzFNfb0fNEdanJLLseJpBjaskinSjq/i
         oA1pMYuZJDqGuuP4fYGX3yHGmSGmi+trulRROeFUzbvn7GzFIRjdp2whHbDRs9MDY4a0
         E9BSmlvUlMVdCW1JwjI51usS22sM9qUcMu1vFnt+ha1DDrMS4laMPkBqUe4rR10V6VE6
         M3yuvGkzJoxcnrqjmQTASkhNAc7OIOxhbmzLYLSrIuWFXHFBuv0WuB4ROFvPK4Q0V3Si
         RKIg==
X-Forwarded-Encrypted: i=1; AL+hErE3dObMWzfR3njSVvozNHJ+kDiuNMU8V19HMns+M4g9+7H6dnEqq0zN+w3PyZEZ+sXhIMPqM+3qs8AYS/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFagHKYl78oAIhTSlpLHnXkUyqWO/YPeR4J2SEnpy0YZjwNiO/W
	wfmIm5frqL335+xz9JsLeOLbf5Qe+xxzOF+FU0ESvP4tB869ThpvR6/6js3uwZRoNeP33HktxdO
	S15PdhzcChQdenxXgMOwJAdMFzucy1Z4RiywU5vQJkNoGhlgvQP7/sSzPNrJYyshSE6E=
X-Gm-Gg: AZFdTZegOzGYtrjvBFVh4bNiOh3XaK/D1fFcHqI6nth94NCtD/i0QJPH4I2wFBYMv8L
	2Y1iEsOLAansJ+ZVvvJpBZdmMxG3HMjf75fKdOT6HF5Z9fv0VMRZe+Db+lsqq1dpY5BG/QqYINr
	shmRr8JloC/P/WenBvx1oODsyDNlRD/rCuGpLX/gZUa4tQDkYTeOrw6t2su6akbMDbRxUwfh+Sj
	L6TI134JnyjHl4s4XO4LCzjpqeEFsvYqnoMNST+w0z/UHgNC8F9Ug6yvg3jCpi7av/2J9Zit088
	K5t3ImFL/2CqLH6DUojl5JOnttsL1lUEL/R4FDX4xDApjvzmBHl5p/wr+fNZiEnz7BmLJfht4K2
	HGkkyyOAVl8R9AF4yAzKS0u2EB4/CH+atpUYS3iTVupc8Rmc7WHl/u79uW66i7r+0HBJsbef1rd
	pfpufbkXNM1Vc=
X-Received: by 2002:a05:6a00:22c8:b0:8e1:21a1:75be with SMTP id d2e1a72fcca58-8f22c5d75c1mr1723648b3a.46.1797599369056;
        Fri, 18 Dec 2026 05:09:29 -0800 (PST)
X-Received: by 2002:a05:6a00:22c8:b0:8e1:21a1:75be with SMTP id d2e1a72fcca58-8f22c5d75c1mr1723612b3a.46.1797599368554;
        Fri, 18 Dec 2026 05:09:28 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:28 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:36 +0530
Subject: [PATCH v7 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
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
Message-Id: <20261218-nord-drv-dt-v7-5-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=2859;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=gtsGUoS6D+p7iTLeYP8bYkfdrmRXnzW6DorfdZshJHQ=;
 b=TMnHsnD8jj1c3PLJcy4dStUezM4Ffna2mpln5CP6EtpLa3IrdMxC7mkRJWHRode2tonYdGJbx
 m6fvBYBhpBQCI8Hl7SBUTGndB6BkBolHHVRO+pAHHmt/PUdNep0Qwcf
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: FDZ3nq8DpXll8rkn-eAD9qS7aSqLyhdj
X-Proofpoint-GUID: FDZ3nq8DpXll8rkn-eAD9qS7aSqLyhdj
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b253089 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX6QrQAZf0xVpo
 KruKjjPdYBtDM/lUN5C1eLgPytjQjqJQ3+whehiOhwnUu9HYTjIWR7LPFNxNJNIT0DldAbFVzLV
 Dl/gDc8S0Ail5cMbJ6MT2alzu4JehOxJWZJ4sqQH4W0gsTmBpUIOkdom9dPfC9E3feEjcm3/knm
 4xrcbAViyoALzApGnK3E9v3+/uCVbhGLyK5ZmqEGUkR5Dy4kcngwVVcemP7p8EB2vXkdkoBsM+k
 HmkrZa0rSPxoxhiIYQ/lV/vwecVvWYtIVb94zJxeIMVd4v2UlPNJd/1l3ZXCkiUpDkEtwBgzK4A
 G6p9eQ4m7r1+d5G/2fDokcKDraFdeK3rAIGVVVJoDn6D23cFHaRwDHxyLiFwmqphU8T3jbbb8Ba
 O8bz5l4uxj1Cqzjq8CzO3eg9GitZLBTtPDN+9Vxpi2DS/KHR9FD+xqd0UHgis3FqJqnqC/4PewT
 AGFs1lXiinSsslzII8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXyQZzHhRyoYMU
 UcWmuqkmZbMkxpJQFSvHwH2tFNLYaw6EedFYQgEyBuvSIkbAFU8Qct5LkGLEnkncDQfW/3w3Tpx
 iP2C4S6BS8JaLpwVGTpiDXmn9Dz39Z8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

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

