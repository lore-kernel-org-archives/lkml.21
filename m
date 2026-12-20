Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773943;
	b=E8V4mlVzPNNgicnNnDgLhH9WoRE/KkvpM+Oz0VutTJbUbUjKf29JMr2jQO1dWR/lLbK+
	 24fxcZrVCSyum+zNyswIgLWSow2Avry6urdWC92cww093FTicR4zL1EnjtHAP0oukv++5
	 VNXr4XkYXJ9QVYir50dTneEVzHklKSF76NahlzFstAmeVTnVIIqDHWv/ppoMZCfSooS4P
	 +LnqyPgPBz8jge+Ar1UWpdgFgr1fINoBmTfJM5rYRhvsAtvoW8PXY8wJhIikxKm5ckKyH
	 WgzkFA4Oi5WfAtOww/rYXpXroUrNEgrnX/xZHwR8H8J+aYUl9YranhZZHx1mVPUerDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773943;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7YS09rxSLt1fP3gIoSXPEp48CJFVdr5Kep2o/oBnnb0=;
	b=f1KtDRGHITQne/AOjl9Eh10UuZTxDKYlugv00a77RNeRa70/VCMo5vnDLrFpemEHdB4Q
	 9W28QMgPEAwmleCc71+zqvNR49Uiwciv6CGgye/LmlDLjSjOCs1FXWGMIKhP3gat04LHZ
	 CTAr1oDOwmJYM9meuBI62K6Qp6T5fH6sRpLkn/Ie95NOgeG+mLVFb6YYKM6U9cEmcVicR
	 SdvEwJlg1NVaGffX4Tb3eNQDLw8IXfaU4BxTK0/jpRMsuKDut0Abu8G6n468WCBf55sDP
	 +dIV4460UTrFK/oqS81UD90BjcRMyUnQIUSjFdTBX2h7qIk9cNvydn1A3hfa0TfiYfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q5oHZQZN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GzHoeNws;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACB8E606A334
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACB8E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q5oHZQZN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GzHoeNws
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9qMPq2786830
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7YS09rxSLt1fP3gIoSXPEp48CJFVdr5Kep2o/oBnnb0=; b=Q5oHZQZNzGj7B3WN
	t/1/6+MPU7ZigUehm35YDh/DLEB2+G8AwGjT58uspE6Tw/ceAZTgvviwG/+cSNAR
	pzYB0ifvo9ub5fUv1mbYVVcV5vvCmtE+zBwyRvkU25EsZhcnQxkQhpIsBXYdaPv9
	aveobrmWD1oKqR2Xk4U1D7GoL08vHDP98uHUpfBPHLSolBQSHl3kp+vMW/dn6gx3
	7JgyH66XGkNInc1kwwFXz0kyIyVLI5aoalUWoGMzCISh5SUlFh0s3Uvtenuc6txi
	+27hnYz65sXDNCxdbJv7WvLiIoARslnaXj1Jmaxwc/Bhtl+bWAK5NiXR+jGiTWUy
	vVxkqA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8k2ew-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:01 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce412136b8dso1036267a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773941; x=1798378741; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YS09rxSLt1fP3gIoSXPEp48CJFVdr5Kep2o/oBnnb0=;
        b=GzHoeNwsgB593now5nMs8V1vODNRs83Zk6g7qmezjRYkzBLx+g8pRwVwXbaxwPR4NX
         wj8Ra0lbbagsSu3yQxMHUJzEWAPVU/PkMC1yPD7nWEybkX0wEskwMioTg2wrK2DEmKt6
         GpxrnBJoDzxAGan92r9wVrqwg4IsELrw8KpltRCdyT5DtwILCuedTLZpN7AeJeaZgJKE
         +NGUp5AfPOD7Qi4WO92taHShUoks+RSDHWCXcRqT2WgT3mSLtsdZvGhND6H2T+BbeQYI
         GdptTqvs1iHeOQIAjy2x1mDPrN5VfW1F/GqzqQGfBdh0hQok8q27N7qFZMStf0s4bZI7
         OtFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773941; x=1798378741;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7YS09rxSLt1fP3gIoSXPEp48CJFVdr5Kep2o/oBnnb0=;
        b=R/UC+Z1uoocQ3X53xb5mKTalsE14/AIMGW1tZ+8YlfmSchP6LdhIN3UJOkSrK7+bvw
         81ODHu0U0q3v3twoc7vTse/ja1cRzzTBFRWBRDGBPzTcluLhg/fqvC2nOg7xo1SDWsA0
         UGKIaDfQ1J2YXkjHTxbFDcsA7Yoi2PTCAHkdenSnLXqwjPLHnNqZo2/ZXNmLjwqWPqRo
         is9UuKugn+ytGKHnijNHHw3jgbbkBwZsLeOfsDpx5U5y890eT/xUeS95PZqw0BPBVvu2
         9XiB8GUn8Oejf6N8xbaddaV+phSckdZBFoUAWz58Rsyg+H6OJAQAQPQoe8FJRVNMYQVy
         ru5g==
X-Forwarded-Encrypted: i=1; AL+hErFKSMZBuj0ezfLAxoR6Zm+rRvteYhHl/hycfd+u+iwYq37lXcbYStsULGJjhsIiHmh7bidII1CpVRQy12s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFExJaSG94ZfxTYDv+38x15QOv9+GwJBtd1nRYOgbB8mk93/B4C
	cGWDrmhufCu2b8VMYMHmq/GQM5bXDpZibM6+4DHA0LkQa22ssLmoKrXgdjaJ4TnV5Qdo5DfaDAv
	BsDw8bAr+QvC1eH9xkYXOwAvAWqI/FNic2uv8Yrrez7Udqa7ur2VHjmIcEyyACvUvFgA=
X-Gm-Gg: AZFdTZezVGjmkUIMu7yXzGAszdjNQhDMDLKksE224CJHx00Av44YsQjhed5N8mcz0uL
	ZnxhqY7nUkESTpW7Nn7BU8pa7ig7utTD+bEp+AuPMUIUTFdyOA8qZyCsXqPobVsMM7pUnPiVpND
	VVcFiZHGGb57GxDJNjiMSyPMM6O0ca5vqBBWG1+wyszAsxKTJWeyB70b+TIThgsrWdzKkrZRJyM
	QY/tbFzcydXNCyYm+ovkgzURyCQUN8J/8RvkqpB6h7bQR5tJRPdRNybqtpdPaiVIIDJoEoYCeve
	JHH3LBWMS5ewKrToDf8XyyxcxMg/2YlWNHzhmrlc/LvAKvVv3kqteqfdKKnomO/Zfym8D0XNxoD
	AMYr29B/4a1F9gkGEC8lQd3lcpamGqDS+YEnB96YDCQMKYsZVrYY3O4/clrfYcutpDv5z3v1Xrb
	Iw0Pvp8KZ4DBaOfGG0kt57
X-Received: by 2002:a17:90b:54cb:b0:3b9:b940:d8c8 with SMTP id 98e67ed59e1d1-3b9b940d928mr3009883a91.60.1797773940592;
        Sun, 20 Dec 2026 05:39:00 -0800 (PST)
X-Received: by 2002:a17:90b:54cb:b0:3b9:b940:d8c8 with SMTP id 98e67ed59e1d1-3b9b940d928mr3009859a91.60.1797773940144;
        Sun, 20 Dec 2026 05:39:00 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:38:59 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:18 +0530
Subject: [PATCH v2 07/15] drm/msm: pass DP DSC capabilities from DPU to DP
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-7-2b43ad5759f6@oss.qualcomm.com>
References: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
In-Reply-To: <20261220-dp-dsc-v2-mst-v10-v2-0-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=4211;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=57jpVJdEY/8JTGCl92SnKlYW4k3Uim6n9hs4x4jTmpg=;
 b=66cu17OKzQD5s0BF37pjXlxJ1C4Zb/WqM2zhSpjrJGQg5Gwj2T8kMHf7xJf5OOUF4hFKhxok5
 e+TR+WtSlbFAK/vdkov+K8lQ3Tr5oIixAM60vzkSsPmr9yYQK6/x4+2
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-ORIG-GUID: vKMU54nehNJTvIacXo8rKBJwTAatZo1v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX7XSHEYNChLYn
 QmkSDYDFKOsJ7K6QAjKzlJfWbnHlsEaZaN3pT/9/6iY8oYNsrS7AygeTd4Otdb+GPif7SUfXvYY
 TJISEJlBKTc2Nk3SJLmn58g5xp9cRaM=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b27da75 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=MjmsqoIKMHi4WaqrfbgA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: vKMU54nehNJTvIacXo8rKBJwTAatZo1v
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX+nZSupzz4zKI
 6mtK+fQhQjhanXOzSTHRKB5v+QrOkTOkDgznpXw41j6l+h881tNqrMq/ESO/e2b6caIGG5yBmpG
 CAxhCmmEOGpt74SCmEepPyc/HOl7na+vLv9fDvTlH3RAUekeeKwYxAi50hR92bhZCKIKZapgQNn
 Haw7frrvPu2+9+ALqjfWZp4WB/n+5F6pL6wltJVrbUVZc5XpGdh2n9YoRQIPgoA+Vgl2hkQzjnP
 JEBy/zgvB6pxWtJGcHFRog6tHWQQD+98i96Yg6BgwGCbcewDPYrPusn7vr07JyuKzF3/klBHuA8
 /ri4N8dHUsTTy6Y9vZmfZFcNhUMvniB4GXKUxCxvU8MFJyfYXqrICS1oLB9irX8BisiyCCqflGm
 099LxYH4QUspLHEIqEwfLzN7Nbe+mlxvXRuzVKxMUJeVqcg+h1u7CCZ6t5SZCGtEFM9sJh6N+5n
 VogIhQACAn+8oVZ+UgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

DSC support needs information from both display blocks. DPU owns the
source DSC encoder resources, while DP owns sink capability discovery and
mode selection.

Add a narrow interface for DPU to publish its DSC encoder count and
input-width limit to DP. Provide a matching stub when MSM DP is disabled.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h | 3 +++
 drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c        | 3 +++
 drivers/gpu/drm/msm/dp/dp_display.h            | 2 ++
 drivers/gpu/drm/msm/dp/dp_drm.c                | 6 ++++++
 drivers/gpu/drm/msm/msm_drv.h                  | 6 ++++++
 5 files changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
index f45faf87333e..58e855becab4 100644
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
index f8175319c2db..6a4e6fa0b1b1 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c
@@ -686,6 +686,9 @@ static int _dpu_kms_initialize_displayport(struct drm_device *dev,
 		}
 
 		yuv_supported = !!dpu_kms->catalog->cdm;
+		if (dpu_kms->catalog->dsc_count)
+			msm_dp_set_dsc_caps(priv->kms->dp[i], dpu_kms->catalog->dsc_count,
+					    DPU_MAX_DSC_ENCODER_WIDTH);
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
index c1e4147bfef1..269742827fbc 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -95,6 +95,12 @@ static enum drm_mode_status msm_dp_bridge_mode_valid(struct drm_bridge *drm_brid
 	return msm_dp_display_mode_valid(dp, info, mode);
 }
 
+void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width)
+{
+	dp->dsc_caps.num_encoders = num_encoders;
+	dp->dsc_caps.max_input_width = max_input_width;
+}
+
 static const struct drm_bridge_funcs msm_dp_bridge_ops = {
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.atomic_destroy_state   = drm_atomic_helper_bridge_destroy_state,
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index f922fb3739eb..14ac477b8f6f 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -350,6 +350,7 @@ static inline const char *msm_dsi_get_te_source(struct msm_dsi *msm_dsi)
 
 struct msm_dp;
 #ifdef CONFIG_DRM_MSM_DP
+void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width);
 int __init msm_dp_register(void);
 void __exit msm_dp_unregister(void);
 int msm_dp_modeset_init(struct msm_dp *dp_display, struct drm_device *dev,
@@ -374,6 +375,11 @@ void msm_dp_mst_atomic_wait_for_dependencies(struct drm_atomic_commit *state);
 int msm_dp_mst_atomic_setup_commit(struct drm_atomic_commit *state);
 
 #else
+static inline void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders,
+				       u16 max_input_width)
+{
+}
+
 static inline int __init msm_dp_register(void)
 {
 	return -EINVAL;

-- 
2.34.1

