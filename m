Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559396;
	b=Osd4TurT1P6tEGWTtO5HPzahSvMFmvg40qGzKRAQzAWxA2zi012JWnnrWqMzHcG+q978
	 w1CBQ/WI0Vmcvm8eIDRHXPzJP5XJaIqywR+G9+J8i4xKMWi2hJb41q8RsbE+3vJjXOWWz
	 dDeH0o3sXhsdsgIJaXbUtpHP+ns5iEQCptwqo2NWV/DQa0s5J0DWCVvF8Hz5cGxwjtC0q
	 eJ/l+cVwPXGzC/kqVpJ5teQaB5acXRMKTJ/TzG0wII/GCNT1ESuYOIrugnx6bPWi/v49L
	 Xny79MkWRoeCqqxmFcwamwQk9+Jb0XrptcjsAUoOg0qmt/AeYz2fJL2UOrCD4tnPPsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0oOqR8trSPBvU9HT2A+NN6b1A6mB80m6iopIcsc2Omo=;
	b=pxx8NlSkHDcpvaqZ/xWTh3wN/cMuYGJsoHghmViNsIwfAI49GIzJvP95uuJdGY2yISMl
	 bNR32iVddfxTGirbzhlur2Fj4r99b9dArNX3yAP80RjQtMxqpccntYDn2eqT0JhgjKBR6
	 iI84+4n7sk/64F/mU4FiFEqWrhiQN/l/5PtwguRKgbcnEW0GuXyX/Isf6mrWhAMztKF5a
	 myOliO29VOr7zugVunPmxfC+w/v7N/K1Ecl3DPLHQ7H8Dnp7g4MuAo7MDgHqoLT63g+Er
	 DyhiIYc8qLzmPB9rB7NEUyBpOqbKE0ewEue4N0qeuor/TEEl9TBtNjUAgMXyOSuOVTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SdIEsKEL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTmHYFQP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D68606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3D68606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SdIEsKEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bTmHYFQP
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFUuIx321230
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0oOqR8trSPBvU9HT2A+NN6b1A6mB80m6iopIcsc2Omo=; b=SdIEsKELBLBPdsry
	6gTplxkxVRT9Lo9PBv5ILV1R18rphwGeMiRIdnqBcLkZeJKnTp2pKg3kbPJx/TgO
	kztnbWjBTJkS87UR73GhXZl74GwU+Ii52hRnpm9KCvPjcBS+5OHJEinAx1O7Ay7q
	wK+DjHQw739pCCdUA7DJBQy0s9Z35xMFKZGKuEKv4sQhaDioPY/FDosZc9L+klzF
	ykDEo8xNeUxFg9cznzqc+RHDZT7wEdiuvUjX/TPKBABMVlfRMDhlU5WtNbVznOcx
	+mgsXTayXNMaaBAef5CtfC6txJCoGfe8IjmVzeX3BuH2/RUq400jC1IQkKuTiF33
	UM5lDA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89g40u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:49:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso8016888a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:49:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798559394; x=1799164194; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0oOqR8trSPBvU9HT2A+NN6b1A6mB80m6iopIcsc2Omo=;
        b=bTmHYFQPNkBJseTkSc7TXR458WgRZ0DW+9AhQPdPOjbFW0i5134k3N5BzW8WDIcebp
         1/nD1QVACbSuvIDrZc89i69hbMp3OEeYFdIjp6kz76cc4vlTukq0xapTkipU3K8cjmH1
         0BQ9iTLWvyLIFAXNGQPL+IUbnaBGZb7OLkAqwjy6ZEaMGeHyw1KqIA0L1w8Ev/chaiFi
         JSu0jN9+HcIwbmVE7hdkvZDC6C9dGUIW4dsw1EgluK6Bs9w+KGtbQkHqupkXFHrW3kLq
         ps4WkZhcXTTWepilf7+acDf21f81iAWPKvyVyBxqdj69jv2gYrTBwl9KDLjeZWtSabv/
         gAFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559394; x=1799164194;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0oOqR8trSPBvU9HT2A+NN6b1A6mB80m6iopIcsc2Omo=;
        b=ZleKy3rbwSbZN8sRWlprx/8fDz4ComaLfXI/hHOojMmHEkPCV0DSVFES916l6NwwnS
         W+gyTXgE/FqLKa+gjiFkwfONv4z4E3FZLWuwflO3AokcqMYcsbLKhdIZUEByS33D39Ai
         m9nJHnUO27TTMS5dDQ26sdgapdJJoIP4AmCJCWZqu3vAkbSZzbPrXOheRNrUmRJUJAii
         jVYu3WqULiBa7jkEDf7qCvglTLAEdePHZlV7tXfclSyb33YcvWrepfKm57/2jJMUbdMv
         STBhIW1jsMEHIeEXudpVhm8KTsXVqRYJ+xrhoTX816tAaHJmY8fqfEJE6LXAq7vwOnql
         VIDQ==
X-Forwarded-Encrypted: i=1; AL+hErEmUiV0e+zv0MlOTQnBzEEBm8L9uwxmwoouvsoy2zEI5RDvAvdfAbee+0xoE9ZXhtI660DhYF+idRt39LY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvUq6yxyaV/7i8dYmqlbeLR54hDrRdR21zueVJofcxYcdWirwO
	lBp3hD1Pu/kHmv9BEoUoN4i4+c1pcYGdYUoE88NCWdPIBtK79baTwPlO7cMNqYwpdx6d7S5SB6g
	MCIZfaZrP2wfNsL8si8TjkFnoG8X62vaZ79vcLnLwMaA0sMtG8DD1BLebJbmk66mYjqM=
X-Gm-Gg: AZFdTZeykR1nLo2/KkmFuxJIGQqVn+74jjTtaODz2D1acCE8YEmrtYrcciCOszVmsvW
	niDWksBDIaZ6Emu+TOCxuHda+DDxbozSPRR4RhAnkEQew7un4vAo/NPfRH7jBYGZXi1d8kqD6Sv
	K7n4Q/QjOgPUh4LhOAR8/UtHI0UzJsOVCFloZr4apGUsQal5HUHgLaW51gJw5Hnab1/cKXWu3BY
	oVztKPi4ehx9PDbjxuA+HTtbPw3RZtTppI4/iTHHCX+XVAyy7qC+7rv2IvAIEfaE22vdDh9+38S
	hhbevQcHIoQaz1bncIC/9EMxI0yKCoJxlDdvEcT2uwVWfDW5O3nCvS3BzFj3ZV1f6ZzuKbv216F
	EnE7tLcMrSBYzJvhuBvnc16pvkhJ7HvqNCa+p5xB7DHay8D+ascersQHDo69MGh2AdakPyM5XXE
	N/2WsT/zlW+Q==
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id 98e67ed59e1d1-3bc587a42cdmr8180308a91.65.1798559393739;
        Tue, 29 Dec 2026 07:49:53 -0800 (PST)
X-Received: by 2002:a17:90b:562f:b0:3bc:587a:3adf with SMTP id 98e67ed59e1d1-3bc587a42cdmr8180290a91.65.1798559393230;
        Tue, 29 Dec 2026 07:49:53 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:49:52 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:22 +0530
Subject: [PATCH v5 3/6] drm/msm/dpu: limit the mode width to a pipe if the
 LM has no source split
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
Message-Id: <20261229-lm_fixes_final-v5-3-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
In-Reply-To: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=1703;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=wiW/ZFP0Q/sgi48bjDwukH1FUtKvYXcaXsvKAvkP54w=;
 b=UKcstsSI/3n54bKKqHKAJXg2O2WKgxx4Fxix7iMYZNWIxJoa1CYu8Yyu/AViYgiZCUObjvhhn
 9fxfwrIB8dcCB1TKekNRy3zduJx9ShULuvY/aBFEvuw+x97MwEz2C8E
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX6NBYn/6XmhsT
 PCYSzioPkgtURfmE2RZIpuOavLERwR6N/e4uubrO3+cIwGI3vA/WRgWjV3r4QAQrbb/tKvvRUUT
 KGLFqUBZKE69cliihqMDfPX8kIn+OBw7NaRYoMMxlEYsz2EbBuRp2yNfxaFav6s5ABumpezj7us
 hgZBrosESMvpqHLu+DPumB4IAQO8sr6os6xgl0pAJuN+d/baU/zXVzyTaJWzmacDIPyx6ZSgm8M
 /YliZ+i31o6W5GfOC/To+4akjUoePlqLroLcrWjYVVcpMBO8O2JeCLShpCeVSpwXxWSJQTNg0JQ
 1hgM7//JrjVtmHOGwsuwIVX3+yeZybXISDPyBKpKnr7mpT2fVK+/iOPzGh9eNQ2kge+KOmAmYTT
 2lbxdXhaGmxZuDh75kQ/zjyW8srJVO/LohckzFujCU/95sLC038r13YJzuQHYibM3AnvU+uuTQL
 WqVT/MRbwou1GEHOARQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX2o4sV1VhenXw
 GKRRFCsZLx6OzD3MsmNdXouIJHjeYVgJB30grMTx3c2zOGlc44JNSl8n3JgJE2t0QTu8VHiso/Z
 Y1VfqybS/7ymFfrd4Y43mc5NweiUKwA=
X-Proofpoint-GUID: o3OWoIB2VUxl07QXIdaR3eUvHzmIDIBQ
X-Proofpoint-ORIG-GUID: o3OWoIB2VUxl07QXIdaR3eUvHzmIDIBQ
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b33d6a2 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=RCAr_VjVQrktO2oC:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=67skgTjD9neFK7rYSF4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290062

Layer mixers without DPU_MIXER_SOURCESPLIT stage one pipe per blend level,
so a plane is fetched by a single pipe of at most max_linewidth pixels.

max_mixer_width used to reject wider modes. Now that the mode is checked
against the PINGPONG width (4096/5120), keep max_linewidth as an extra
bound when source split isn't available.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 361d296da8b0..fd0905cb0a10 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -775,6 +775,10 @@ static int _dpu_crtc_check_and_setup_lm_bounds(struct drm_crtc *crtc,
 	    adj_mode->hdisplay > dpu_kms->catalog->caps->max_mixer_width)
 		return -E2BIG;
 
+	if (!test_bit(DPU_MIXER_SOURCESPLIT, &dpu_kms->catalog->mixer[0].features) &&
+	    adj_mode->hdisplay > dpu_kms->catalog->caps->max_linewidth)
+		return -E2BIG;
+
 	for (i = 0; i < cstate->num_mixers; i++) {
 		struct drm_rect *r = &cstate->lm_bounds[i];
 		r->x1 = crtc_split_width * i;
@@ -1655,6 +1659,10 @@ static enum drm_mode_status dpu_crtc_mode_valid(struct drm_crtc *crtc,
 	    mode->hdisplay > dpu_kms->catalog->caps->max_mixer_width)
 		return MODE_BAD_HVALUE;
 
+	if (!test_bit(DPU_MIXER_SOURCESPLIT, &dpu_kms->catalog->mixer[0].features) &&
+	    mode->hdisplay > dpu_kms->catalog->caps->max_linewidth)
+		return MODE_BAD_HVALUE;
+
 	adjusted_mode_clk = dpu_core_perf_adjusted_mode_clk(mode->clock,
 							    dpu_kms->perf.perf_cfg);
 

-- 
2.34.1

