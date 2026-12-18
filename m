Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597396;
	b=JYds8RioEKPVVNSF3zbXr5Vh39F6ad2r7wVaoVX9hSgi6F4FZXWUGXhLklzPpMd5R9tz
	 ymrxOQRIptR71bZsqnJdsbsc3p6uU5DtJI9P/eYUTjt7+vwPckvmFq8tr75q0TPt0AjSw
	 AAmfLPAhwk4FmpFvUKRWNcCJRhhxygv3u3HiTgJabVpIXQhKezxx+W+gIDIcf+rhLDfBi
	 idB6YNerKk7qDDe3unBQx135X7Tj/QKylEINL46WLfvvmVoeKPnCQkcGMcjOAUZK7U2np
	 Md/4CO/VXMJ7QZDPLUkUS+gnJZHYY73kUqGXoAvhUuMd6nI2noGyPj2jNkOdwn2g6GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
	b=ZkKSYTUIUkSnx1LT09tkLU7M9qn9ZHtefSahBam4gndcOtVO4E0J14rqj6uIcPiX68pY
	 YrOBJDQ4hUX/9wbaopmheyCUXi9suIYOqps19dsR41eAg3V7K2dVc6dc7NGUgC4JXgHDf
	 HVD8RNfkXcJ9EJ21BbVZ9967evvJ1eJmV4p03HWM5eGo9jKOawXouZbqgBPryzr3WdCoP
	 Lqh6Fp09h1EEgchMQGEQLdWx3hf8ppf/rb3xvBSelRK/sto8II4IqIaVZTB66fhitl0H5
	 QzX/hYROzWgqGkfA3B7DhD54NnnPeXYoaFeIVaka+KXijJ1y3MsJEvR8T+BpVZ75IiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ah7b9NAv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eD2fXmgm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9327D606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9327D606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ah7b9NAv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eD2fXmgm
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfkR83727298
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=; b=ah7b9NAv46HqnVPf
	JbQGoTiETeRJnggULHQBxuX1P1iBM8fWGsvAVl8obaff896REYPNXtoo/Q4laRY7
	N68VuogS7iR2j3zPACmpGtSv+oHot9hR21zIzlouAKd5qiZxTS9zGBwIl9OcVF3h
	QDoXEYG6w4wDnXprW1+oWkTzkDR8iimoxqcaeKylC4jRlqFQdvLMFwEEM0i6DdTC
	k6uFx+mzmoiJuMzMtjwGqoKjSVq7BWeyIm44Pty/HB+b2KlQ2z4Q2uQiUkL1BwKS
	DH9nQsHYW69cgNgHPiB5XTBktbyhBdCVccb1GWfuVWpUoMw3tvDIYZgjU7j4+mht
	hCh/Og==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9fqj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:33 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2807544a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597393; x=1798202193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=eD2fXmgmNVGL7mUcGGYkn9xUMHZ/6A/qw3Sm9SaKTuA8WMEPC8uVkTYk6oaASp7xOg
         KtlHrAbkYD4xYjsCajASwAB97zNAqYMlKNT3k27bXbVFJ1MASRXYWG+jQRVR54XhukHa
         qNVy+qr5r42kdfzUqcjRL6WMDRC43PqfLub6Sst7GrdlIWHk0I2v752P2CqZeN670Vih
         Pf81NGoXHIWnFO5T7MsIBEWThTn7JgAJPsaYqtj3CJEdOTIqsfuLEdDCt2TBLXWgsaNG
         KkXfGx0BfuT2jWjcgpNAJEuwrisZDz7HXuUtyAU7vX8hJgazKgNBPdrZuwGrnbMz7oGC
         oSQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597393; x=1798202193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d73mvRtBMJaimIPKRQ/cDECZ2CfceootbFwmR/vrGDo=;
        b=wgSVGvmAjNL/MrEG632KAd4SCejuXkhzyGmQGCHiMlIESkJNKWhkFcVq/A6L/Q8oVj
         GJnwvTvVVrWQaEMNnvboDXJIkuV7gMxGEFEUAd+RpMJCe4CKrfXNz5gqyvqt3AFcn+S/
         d0QXVQiFQq2iQ6HpdmzmyrsfLhNtHaaEdjJQXjbLRq/DXYfnnmXpsLEqEz2DyfzfrKRP
         iOlUOLZDrAy2ISTXuW5ivSjye49LnZBifaE7g9RgW/JSJTlk9COZYtQZYzK5g4AzmpA1
         C4NxfVWkXn7YorpuicE4y64yYt+87WO0HvQtXjlgLAyDrDFxYOhfAxC5U/rHwYM9fy55
         AcKw==
X-Forwarded-Encrypted: i=1; AL+hErElSmabYj0quIZNMeQP37sfGp6ZbncSeD7YsU6mx5w9+IYWkUJoj92B97/nq1x9sQhfGEigKfwNYucUKIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvhLzU7XxSpWatv8akuU3RdBrCbTcMxU7a8v/cn/FMhtlkn+dR
	btrt8mQvp6MfE8CqxQ0Ng2F0Ok6RbqJ/8nXl9G3rju4107Q2cWdE35Xt5tLKl9FAnbP7XJnwzNu
	aC202kA8KiFVOtXfO9N3NGklUmF+mNovx0v5jENUAn3pp2Y2EBQE6RAa9qYzg/Z2Hv4U=
X-Gm-Gg: AZFdTZfzZGgsqbkT9takZzb1K5ZdROc0BovWLZAT0ij0yjoWOSeVHYhmuyvLgvMzcYp
	xde+VFdITE0dY7WRH+gRReRR9GmRNcMxOBnaQl7iSCUUUlwdNVpKUUexUyYPzHMJiLr67mgxXC5
	dGE3JOg/Nuh+XDbROmFHL/QHs/1SxvwB3r2Kw6qivfeGwoFkkNEzY/wVQWGD5//cqr+w7nVx80H
	OmA+eTgJI/DC2HfdW2jI/7jPW8MpoZdXJqWkorxEf8Yqv+TqygEzA3FWOU196vbDE53t592LV8S
	e+0/qKNQmv1eDzhu0fpqHsHv5tDjdwOSDOsE959bFHEqMlQ9J8GqnwVZITLAdr2acPKka+HeIxH
	sQs7TsdPQgzGdToH9hudscM3cEFFiR4ckUrbRh+34t+D28ZMnLP4xsKWsik7IAJsnFriNQm9z8w
	nOAGdvEvdlmT0=
X-Received: by 2002:a17:90b:42:b0:3b9:5fc7:2af9 with SMTP id 98e67ed59e1d1-3b96f55b4a3mr4261737a91.7.1797597393158;
        Fri, 18 Dec 2026 04:36:33 -0800 (PST)
X-Received: by 2002:a17:90b:42:b0:3b9:5fc7:2af9 with SMTP id 98e67ed59e1d1-3b96f55b4a3mr4261710a91.7.1797597392705;
        Fri, 18 Dec 2026 04:36:32 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:32 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:40 +0530
Subject: [PATCH v6 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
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
Message-Id: <20261218-nord-drv-dt-v6-5-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=2859;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=gtsGUoS6D+p7iTLeYP8bYkfdrmRXnzW6DorfdZshJHQ=;
 b=btT1J8j9imcxvg5b2PA7hW8FR9WlGAT+v67XVtret45i+P+vdaqJVts9vF/8CHBHiXWG9Cocp
 TPfFNgKB/soCY/syJSb/mc3X+hknFRh0ZIEn3+6+Hnjshey+TWlZBjF
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX86V65BzbNjtl
 ntFmuVKLOv+iPNtiitRBZKTXulVrrb8wKSHePXWBD//PBKG/fBd6BT7e//SolXXHxk4GUvJ6/zj
 JLgZ1cxcBBGnoI7vN+mtuqnVx5bLNiPxwmVA2oqp+MB8zWM9RiA4eJ6wqT9Gb9Ovlj2M6o0AW5J
 SiUFS43H031K7+GdYG3btKiy1slfveMF0P7TQHK6zWJXbkXJqHOqXkiz4+g9JJ4cfgTJ1e2gZAD
 fSTrhxOMj2T1BKfG1mK55UrYDYjGZsJ3SuwKV9dxTW+H3VCi3mNnYc1rUGaewfNl1pI8yGR/VNe
 8LC/Q2wNUDjhQENokQ9ksUWDu82H3u1Qvmj7/MUrWqErMF++YGf3AcH2s8Uj9Cejv/C9LV2hw03
 uYCvK3m+sfqKpxmPJUpO+vaK49I4CH0UXVsDJzLMlq6gwITYX11rl7u4c2bswWJ2/zcEtGlok3I
 67yrTJGtXplF+OPM46A==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b2528d1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=QKV3EQzOLTW8gb8NrR8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: DCehMgo84-R7TQ0n9TaLUwYHKclk2Ann
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX1DT5zcAhZIeB
 3dVyenBkCBFkSZHUcBG7bC9nOhQXAGRz4PPzn3qZXR2GTE0AXefnGXaHv72jt3YEqxJ3b0oHRjp
 Ytl+JycSHik4BS7Hh5ynVXR9oi48PSE=
X-Proofpoint-GUID: DCehMgo84-R7TQ0n9TaLUwYHKclk2Ann
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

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

