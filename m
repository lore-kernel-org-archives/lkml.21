Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655663;
	b=gayMws9A3Df6xxkz1H7lWu36SFNBz46W1JVsID1HiHSFDW51oHsxw/BlOR2Xd2/mhZDw
	 O9vd+ZKa+bVcSS2aWM28GFa5x8CPAowVefZuUK4aojEt+ZgN1JNztURjGOoF/yJwGYiDv
	 QXh2tB+oKk72tVGE51QfP+pmQilQDO86LEW/ySDomI9yngkjTcKEaomHDx4z66BJGwJh8
	 o5763OGzNm3i8FFctg6nswBKqYSh1agK3pDSaFa5dXfh+7rOSfP9AE6CHpv4/NCTrHGQh
	 kGkWip5buGn5nUdUWw3d7HX/PlFRY+FDEXxYazgcg/2OJ/F8G0SUUwZT5iaXykKqQVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655663;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DDMm4tJpEcIHXjjDybQuVS9h673J5U77k3MAH8uMC4o=;
	b=W1ccnPDCahbq2cEiG2UZHXRbv37+lYCeUAnGyjEtQIJCWdLZVAqvaC8LATCky2g85XAq
	 69ouNFGl63vLl6mxqQ/fZ3Q0FtQ6ptwTFHDeYdfzMaz4rJJhiKETQiy5YZyRMgy/jPhgi
	 /JBB3rMI6CKaZkiqAb0TcCI/MHQCiH5nbSr1E5aopGLmichUtMTNV2cy3fC3hJEFvNBlQ
	 Kt5hNBWdMpqMP7KNq8YUjH6fOyRs+rsEhIjOuDSEW15kN7wGGkSuClPKo0/Jq7/G39RoW
	 h+6auXnCA0+//Rn5UfkAWWsdTmVFbp3Xxysp6NBtFnNyp1w6sHk+k+5aDWIp7JgScoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NRtLdKeG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=APO11x2k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE93606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE93606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NRtLdKeG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=APO11x2k
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQ7le1901243
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DDMm4tJpEcIHXjjDybQuVS9h673J5U77k3MAH8uMC4o=; b=NRtLdKeGwkA5H+Vm
	8pOYDUdoQkEJ1CQKtfawyW8XvGAN4WNfhxsQzm7h1YY0wiiF1r2ywHMcESQ9PJyR
	S4RHaBwNJuUA10F3ESHIWeM/Mlu9Vr+XrJNi/vbLCFaBY2AqDYiPNx3VmsGhCaT+
	jziHV4eh+8+TXvVrS+1ilnxN3C9DYvsDuk5+e3ZggSx/esF9XMOWnK1BW5BdBgMS
	EODjjQIKB/tsSvCEmWyfq7af9DjWnCBbhLTwFyo43DNTgGxUa39VoKplTdpIjT6S
	T9F7k+JgVBc3WgqdzJJOaGwHITSXiYgJh9KHVNRJpF+46k/fhOgFT17Xz6xv8m7U
	Ery0kw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnpbp8c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:21 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7e7a760e0so27372955ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655661; x=1799260461; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DDMm4tJpEcIHXjjDybQuVS9h673J5U77k3MAH8uMC4o=;
        b=APO11x2kNuB3E8/2qoabeLTx90gI4IYvTHFEwsZXidzl4EuZR8x8+HdnyavBMT3nz8
         xuTSDcHSADN/hE+h3spbFcT80Z+qL5g//3l9VoCFmVe+qMHWUAApIco/dFzwkFeeAU5a
         RE65d+rn3G1F6fbhGSyaUQuOYwKEMnP0gq1C9lWN1inyw5jt14vC4s6Rexl7kqCCfOMG
         M2b6dJ+ihbS7ATdSCotLsFsUuu3Q8Mcoy61iTOgChKex2wQ/dbjmJyvW7W30asF20oEZ
         Xn2CMK4sc6tOSwHp8oETo38uiuA1j/ae3czZJsL7sTzWpDEnfWwtJ9sxzHm0y6UwsB//
         i4ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655661; x=1799260461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DDMm4tJpEcIHXjjDybQuVS9h673J5U77k3MAH8uMC4o=;
        b=hrIWI5XOpyoImLCnzXd7xX3t7j63+TIZ5XqI/TYYp8QKNGmTYmp4qeWPm7Qquav7j3
         +yL4WZ9nRuwC4qJXFEOgtQXa3LyUz0KeOhHUw4hNAfLYvHrkYxLYl+VwdMes//Bpawsk
         Z5/75+2/Wf4j/vtCgthwz/f3IcVO8LrPdGzLMf/fXpMqz53t8kVWGMm4FWst4RuYmKX0
         GU/q1CLBgdHCy/M/06YY68z+/aTC0SHbYgmGeDGnMJc4vDeAlVY12bY4MzzRt5GRY18D
         uIuS15zWW4+hYuBleheHceV9VHPYWW1d0ixGMGsGbgCc6gu4Jao9v6wSovS5aVZqwGqE
         7E9g==
X-Forwarded-Encrypted: i=1; AL+hErEZo3BUjoPJoQ06r8ibwOyQ0iQorotwgYAegtBhy8j/4jCT60I9oTyYPYKRdJyYCol5TOXtPB6r/y63F+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoKfbuc0apm2yMSy6P5Pt2UU9PTH2TvFmnJUKtGh4lphiwlj/L
	aVqVMm0ouuzuSnhruS0P80v3jO5HREzByBwV2vtAGB8c6Mm+/qPSivS0pgVeZELdrWETd2FjYzr
	9j6cRubKFomZg+mIzdvLUbz7O0s2dGx/jtpjEK3ulLZJg91xx4HoZvmvIravK/4CNUV3iGEs9jN
	A=
X-Gm-Gg: AZFdTZeABZpxIqnrOOeKQOHLXDwHkBd+YR8jUUZUF7FSGdaFKRs5Caztr+CNRCElbZm
	E4jbdVjCyvswyMUueAxERDrAPVvDP09s3mYzv4ciTTjb4dHzN8QWuks3buF3e9UrZIsBetFfgq8
	O32ew2bUac0qlyJ74joeABzwesbWLBpOdL7vQyzoC8QWBzdJmq4SpfBF9VJFvUAyDHurJg81yw4
	EQJ6jKB0fgUW26WvCZj19Lu40DHdLrqmFn66DRAIDesjVCyfF3c4RkikvvmR3iEjIjkJYiL+7Ks
	UrvxijVCotiV6bGh+oBkV73ZsFLs61fG6os0Z52n/BfEgPhEsT3aIDmtmJWiKhD3asPxWzFtg1o
	xflsurQHpYpHO9NNC9rRcYwhpKHrO6UTVV7xlWBSsbxaqkmK3ofnuVmvci3msIeXJ8xMAAw9iKi
	ICjQ7dcoXMaZrGcAklFhl3
X-Received: by 2002:a17:902:db0a:b0:2f7:6c3f:a756 with SMTP id d9443c01a7336-2f772128ccdmr177704645ad.32.1798655661154;
        Wed, 30 Dec 2026 10:34:21 -0800 (PST)
X-Received: by 2002:a17:902:db0a:b0:2f7:6c3f:a756 with SMTP id d9443c01a7336-2f772128ccdmr177704405ad.32.1798655660623;
        Wed, 30 Dec 2026 10:34:20 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:20 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:43 +0530
Subject: [PATCH v3 07/15] drm/msm: pass DP DSC capabilities from DPU to DP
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-7-3fb43c2cd6d8@oss.qualcomm.com>
References: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
In-Reply-To: <20261231-dp-dsc-v2-on-mst-v10-v3-0-3fb43c2cd6d8@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Cc: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=4409;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=1UIp0pwiOkWVi0goE/OXdJH1QpR+kXZKy0l9fCjbqJ4=;
 b=7GoqdzagS0OzAc6mCAr936AOMvJ83cJiG+eOfsqKjAS2Lfm/nOOVJQNfSe/ooet2/H3Iwh1+r
 FQcAgJCFzlkDMyT+mdYeHDl+eJ5SWJ64rGfSDNZx8bLsIXYJ3akxug7
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfX1tmKzL+BEO8e
 dsA2Da41QosyjduiyJXe+i4/bfRcdsxgMrz+KeaMiW9Zp6XvBCLyQgQuUkuaenc5sEpXiJ/ioTU
 lPPh/TJ5uC/aF8jXzAcsC0RdML6xijI=
X-Proofpoint-ORIG-GUID: yAKNeLTCeb6e5RJBXeQs6EC5j9nDsb86
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b354ead cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=JjSPrLcSz3yHcpqgcecA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXxtTgwW17mt+y
 U8uhiubtjwIP5tjJaIIBXbJ/NT/eRjz70PTn5UJQZQ5LkqQyEKG6zC6YIqYzqkacoIpjbPREaSg
 4+aMLGVOJssu8/YcRdkaQzXqL8Ju/Gx4lcK31pIjUvdgGatc8e8ZHC7PX/DgJkce0MPoy8mSGOA
 8cU8CUhzIoQxPeP/6upSd9MTixsJZjGmRapiJPqYuHGz4Xl5idjD7YohVo7fqMHEC/zd1pC61Zw
 ZSJt8dwdk9uzUiLpYx45FRPf9npsjp2BGvWdCf0gHSm6mG/xV1gcC0B8Oa8s/guLC0HzXk0K3bx
 ScnYuudWXQwtKPiYuyS9Q8ZgLr8R7v2I8Okf6ZjPOjUON16r2ip/PA+x0VeKPdozUTaGNSLIw+S
 HWwKLZco5r2m4wD0twDW1HVZynM7xl0UN05FthVuraEHrJAzLjxP6xjY9DgEwzuD8LWDzXsc0hT
 7BOwuXT4oMDY9mQYAGg==
X-Proofpoint-GUID: yAKNeLTCeb6e5RJBXeQs6EC5j9nDsb86
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300071

DSC support needs information from both display blocks. DPU owns the
source DSC encoder resources, while DP owns sink capability discovery and
mode selection.

Add a narrow interface for DPU to publish its DSC encoder count and
input-width limit to DP. Provide a matching stub when MSM DP is disabled.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h | 3 +++
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c        | 5 +++++
 drivers/gpu/drm/msm/dp/dp_display.h            | 2 ++
 drivers/gpu/drm/msm/dp/dp_drm.c                | 8 ++++++++
 drivers/gpu/drm/msm/msm_drv.h                  | 7 +++++++
 5 files changed, 25 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
index 7e0dfed99c71..696a540c7137 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
@@ -24,6 +24,9 @@
 #define DPU_MAX_IMG_WIDTH 0x3fff
 #define DPU_MAX_IMG_HEIGHT 0x3fff
 
+/* Conservative input-width limit for one DPU hard DSC encoder. */
+#define DPU_MAX_DSC_ENCODER_WIDTH 2560
+
 #define CRTC_DUAL_MIXERS	2
 
 #define MAX_XIN_COUNT 16
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
index f07d20328769..76b2b35c1977 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -687,6 +687,11 @@ static int _dpu_kms_initialize_displayport(struct drm_device *dev,
 		}
 
 		yuv_supported = !!dpu_kms->catalog->cdm;
+		if (dpu_kms->catalog->dsc_count)
+			msm_dp_set_dsc_caps(priv->kms->dp[i], dpu_kms->catalog->dsc_count,
+					    DPU_MAX_DSC_ENCODER_WIDTH,
+					    dpu_kms->catalog->mdss_ver->core_major_ver >= 7 ?
+					    2 : 1);
 		rc = msm_dp_modeset_init(priv->kms->dp[i], dev, encoder, yuv_supported);
 		if (rc) {
 			DPU_ERROR("modeset_init failed for DP, rc = %d\n", rc);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index ee7ef45f5527..8a7c60b3d8c6 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -7,6 +7,7 @@
 #define _DP_DISPLAY_H_
 
 #include "dp_panel.h"
+#include "dp_dsc.h"
 #include "disp/msm_disp_snapshot.h"
 
 #define DP_MAX_PIXEL_CLK_KHZ	675000
@@ -28,6 +29,7 @@ struct msm_dp {
 
 	struct msm_dp_audio *msm_dp_audio;
 	bool psr_supported;
+	struct msm_dp_dsc_caps dsc_caps;
 };
 
 int msm_dp_display_get_modes(struct msm_dp *msm_dp_display);
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index 1e2ba6db8f16..030a210a3393 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -95,6 +95,14 @@ static enum drm_mode_status msm_dp_bridge_mode_valid(struct drm_bridge *drm_brid
 	return msm_dp_display_mode_valid(dp, info, mode);
 }
 
+void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width,
+			 u8 max_dsc_minor)
+{
+	dp->dsc_caps.num_encoders = num_encoders;
+	dp->dsc_caps.max_input_width = max_input_width;
+	dp->dsc_caps.max_dsc_minor = max_dsc_minor;
+}
+
 static const struct drm_bridge_funcs msm_dp_bridge_ops = {
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.atomic_destroy_state   = drm_atomic_helper_bridge_destroy_state,
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 54dc615f7092..0676822691a0 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -353,6 +353,8 @@ static inline const char *msm_dsi_get_te_source(struct msm_dsi *msm_dsi)
 
 struct msm_dp;
 #ifdef CONFIG_DRM_MSM_DP
+void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width,
+			 u8 max_dsc_minor);
 int __init msm_dp_register(void);
 void __exit msm_dp_unregister(void);
 int msm_dp_modeset_init(struct msm_dp *dp_display, struct drm_device *dev,
@@ -377,6 +379,11 @@ void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state);
 int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state);
 
 #else
+static inline void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders,
+				       u16 max_input_width, u8 max_dsc_minor)
+{
+}
+
 static inline int __init msm_dp_register(void)
 {
 	return -EINVAL;

-- 
2.34.1

