Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773968;
	b=N/dlZ1namzOW/mCCPBt95ZJ8AhWuaCNW/QP5Jm8JVIHBEJ4jLO+8MJldHrIegzMkAPWR
	 3waust9tERFeIwqqHgQj+xdm7/REFM5ooV6Thl78QZjOleN52zRwwjOkKC7xLCU+1LPvv
	 ipKyWtvvPgEaP3rN4oBAxUpmA3HZDHKlP+Dll8ucJngNmrzeaFJv9971p5CC35//cXbhW
	 onXgSb2HALw/aoSKaqECbSLUJ01MMYLwFFVfWLILjjM4H/R/U2LuvhLFJupdPTCyIAVDC
	 yQAwEI209Jn732KpqQOMzlc3UYvX5CmmSSJ2wX9CyJ7T++i6eG2iDo41ubxBmt0wMqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773968;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MDFiSyzrhfq5ERXEiG808hzil8kvZA/8yP4ZbhJBi7w=;
	b=KePHbpVUc+mencAaHTH7xoTpksNbo5w/dNinPh9jUhciw62YBbKdevCyjJAf5QYtKSSi
	 V+r+y05MMOPzfy91XSli6A1PT8kV23M1F05tcLlMDnTTBkEseRxNCWiezbbVfYwdL5Mmz
	 LidqC+nPUXDU4njiEfTMvNH25qnQ4Go75NgZhW0iNjAtUQ2IhLfj+2cDYH5g9CRcY62Mk
	 Dz75N1nG+2U/skIs7GNswunIiBScv2/v5vA7Z/p/CnOMTfAOqAoiiXmJVJWAdDSmM9Pq+
	 vCcpA3lOho8Iz/2y8sI8twwc3hhcsQY5AniA95/VOdBWFC6mlxUMx8ksXyesexYX5Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WqqG9+Hr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CH14tye1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2663606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2663606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WqqG9+Hr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CH14tye1
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9rIgN987528
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MDFiSyzrhfq5ERXEiG808hzil8kvZA/8yP4ZbhJBi7w=; b=WqqG9+HrUHaEg3G6
	EnslvmJc1HyvnmpzjSL8vbbT4BLUwdLoQFXR1owsZedpChxBrRJx6B1ieznzcmfh
	039AZaKzMo4oqgdFzUIMNdgGuDBjrFO7lb+M5C5I5xrf0MJ83CIFhJzZiZMF7t6g
	mJxMI2iC4J8eUXeXW17EpTYfeYpiKc0NV3eJ5BhVV6CSirHnho9k1q6YCWODqjjI
	TcRZmYx+KodiOp4XrqaOeXOh6aQFvM6edD5XrACEGBGpPL7rlNGndeOAHIBvldFR
	tbNPdkfEDAu8YB6Fwmaq8mtWmdm0Mf3XdIJXh9Wzv8YN1DwzE5u1VerPTboZOScF
	FCcUkw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0uk5ac-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:26 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce13c91257dso2358463a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773966; x=1798378766; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDFiSyzrhfq5ERXEiG808hzil8kvZA/8yP4ZbhJBi7w=;
        b=CH14tye1L9Hii5zZVVkjYnGZgqkvU2Mi05ykjVc4PGjVU7U/FDy+meUWnP6Ao++KSC
         fj4d5VpWfZabLCWtNZkw9Qw28Wx7iIWf6z/aC+wkv+UQdhFVqYYZ15PWKq1te57CKIMf
         bi/ezVtX8+bOEVB9+OaOf2nBr46vQYbzuPpnxRJ/gJ4huLGJxA9Fsg4sEnoU7LRwOZyL
         tPBcWjk9asF3cAVEGf2ahNNqXoaXbZIuXOe9U2NRNN9XwD8isUPTiD9MGt1tLB24qktg
         JfmwjmAiAZZauei47AwaiopIkd8Eznfl4wCgk51AQRUlPhT7gsd1+xxkp5FdXny0Ldq6
         2HcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773966; x=1798378766;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MDFiSyzrhfq5ERXEiG808hzil8kvZA/8yP4ZbhJBi7w=;
        b=O463/Eolk5o49SqpAZugzxgi2AxGFqmRGFo7Csk6P76cbvobYdXHMmDTbMtdMVPkOE
         L5RwRBbaGFroDNpq9ycOqvysYl+Tqjdkpaqr+/WnllcpKDqNlU72jhNXEYtXQ4837mra
         nu3xWdULEcVnV4OTVYQdJEEPG3x3Vs1R7qkcqXUH0O6Qb0qOhbkofKy/Fcfj+e+pil7M
         Zw7MttNq0uC/jrT1btKyaQz7JMn30SqBoF0Fe+5NbS/u+0aOJ9MXPsndaF4KRKoeehmr
         5l4ue6mVUtK5iUZ6bWFiU/ZkCHPjmzTajOz9bnFsTqTVDC5wuiQHV9Z1+KFVR4rnvXv0
         kOLg==
X-Forwarded-Encrypted: i=1; AL+hErE2iXtvIL3h2J7rBjloFmbgravjTZo2+rQTl+9mLcNTJOm4J9li+d9YGzJSdYpqd55sPFNFKlhsyLzrgqc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUblsWyhXMhe6nf6DJVr9B6bIVti5NBHVfeZcP+iDf6zIGsx1k
	y2+i1AkagrYmiPBEcWqI2wJ4mkU9K9iAjkE38SS+v2AXWD/GtRffmxKQA4FrRoAh59Fvp/2OApm
	gzG/ZYdzONvBnmRgeRrxfP9ryoUpIIjBEHmwmeob2CP1NFeH4ZH8iIj5BFZY/lsWYvV0=
X-Gm-Gg: AZFdTZdSwuWP+UnWLI+QfjObU5nMTSeZdEdteV1YaqbhTe9eZ5o8HvxVFmloinlBOIr
	FjiOatybp8Nyifs7kL/wnv1Msxus/H6UAzrTUvkehQ0wbCMWEZ6dHgEIAcjNG++REo0C/Rh6yt6
	tEn865njbRkR+IG2FHkULkpTL6Xzbusa3jjvEuzm4UrHNnmFnOwpTUA/qQHuGjZF5zS0X/aGR6o
	b1XYJ4B7cZhjw00PurgiDvSAkCqc79MvRmuTbpYeXzieUvjnhnGT6j7zmnJpr9xGIQOWhJ1+vEi
	0DIKgmpgaI1U/pUxjWBp3tlcbpUDIVgZUbzk2tUMrqWgzhbS2ML7lrzZ5TwTA4Z2eLSh4EaKwI7
	t0ar4hB/JbFQN6yXeIY/uqE7PqxCuEhlcrHCaDT+qxlyz83jdfDbti/zowWC8CAh8oEPXtxuy3z
	7xmkSQHdlbMbpaLmtE6mKw
X-Received: by 2002:a17:90b:2885:b0:3b9:609e:f957 with SMTP id 98e67ed59e1d1-3b9b3d6fd38mr3238306a91.64.1797773965848;
        Sun, 20 Dec 2026 05:39:25 -0800 (PST)
X-Received: by 2002:a17:90b:2885:b0:3b9:609e:f957 with SMTP id 98e67ed59e1d1-3b9b3d6fd38mr3238285a91.64.1797773965360;
        Sun, 20 Dec 2026 05:39:25 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:25 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:23 +0530
Subject: [PATCH v2 12/15] drm/msm/dpu: flush DP DSC peripherals at each
 frame commit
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-12-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=2476;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=YwagetYRE/O5E3eOvr5mnrCoAKx1519xQrUXC24XN44=;
 b=HIDLh/sXhSHWcP1NgvYQUNYwtjTYmb+tinRkn1gVPsB3HzRxM8u9tIXgIu1/2QlmAv+kmLx6M
 qOaGY/adfYwDwUaWW+EMakDP6n6xcMRYxi00QuHqa5/DynSk0NjppQ6
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX9dAolyWa3zX3
 o3a/nNNHbYOtsbhLVr2JZdW8aLnH0pKEy1RA8JVA+N2pRE67YcBK+lGYA7Cg6dCJdp9KDEUDVKH
 KnG0hS7Wt7MuZUEZQev9fKLCJvIgs9nFGaLeFQEO5hqGc16mpy7X3UC7yLWniO+OTfGG8uM5ti6
 VuqQIh5W/c1fIz249PdhuyDvVXF2tjgTbzRm7ob9+ZvCBtYU4E7ID0agfxHwFml8sKbMraAAPGt
 JRISn5BvTm9uSjqwso+PogqEiQ+ehe4xGx3ZfnVA4avE4tYlf2AWRjrFJNuXT0D855rMiW/NBps
 MqNKzddOQC4XHlTkDFoZP2FQSC6pIoma1LAtrXIxSgteuiQaE2DsjEfAPCJ84DPWPhlWCjVdHQr
 lfsKz8amPZ0xr78jpdB4CeYat1+eTzd4DNAl2NkqcNwLZQ3/Hih0J92+Zqbub3J0R87bJOYYNNn
 iJgncClKKS+qRtQRrbg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX+BTLBaZLpuvC
 JxXdRggxSZU7guUVZtgIE2X+cSAXhnrACV6eAoHZXOeaDwevmE9tYIHCVHwC2AklaKrzWT7z5OU
 X/ggFIvCMAw/1t496PqS6BG7VmGnYEY=
X-Proofpoint-ORIG-GUID: c5TQUSEEFybRsWAY1tWSX6hZ33bjowjK
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b27da8e cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=BOiWjFaveL4j9mBvZPIA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: c5TQUSEEFybRsWAY1tWSX6hZ33bjowjK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200040

The DP controller selects peripheral-update mode for PPS and SDP packets,
but DPU requests a peripheral flush only during encoder enable and only for
YUV420. RGB DSC therefore misses the flush, and clearing pending masks also
drops the request for later frame commits.

Issue an additional request from the common physical-encoder flush path and
derive it from the committed encoder DSC state and connector mode. This
covers DP DSC and YUV420 on every frame commit, including MST connectors,
while preserving the existing enable-time request and leaving DSI and
writeback unchanged.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0d1f9a982cba..62b061f6379b 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -14,6 +14,7 @@
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_crtc.h>
+#include <drm/drm_edid.h>
 #include <drm/drm_file.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_framebuffer.h>
@@ -272,6 +273,19 @@ bool dpu_encoder_needs_periph_flush(struct dpu_encoder_phys *phys_enc)
 	       msm_dp_needs_periph_flush(priv->kms->dp[disp_info->h_tile_instance[0]], mode);
 }
 
+static bool dpu_encoder_needs_commit_periph_flush(struct dpu_encoder_phys *phys_enc)
+{
+	struct dpu_encoder_virt *dpu_enc = to_dpu_encoder_virt(phys_enc->parent);
+
+	if (!phys_enc->hw_intf || phys_enc->hw_intf->cap->type != INTF_DP)
+		return false;
+
+	return dpu_enc->dsc ||
+		(dpu_enc->connector &&
+		 drm_mode_is_420_only(&dpu_enc->connector->display_info,
+				      &phys_enc->cached_mode));
+}
+
 /**
  * dpu_encoder_is_widebus_enabled - return bool value if widebus is enabled
  * @drm_enc:    Pointer to previously created drm encoder structure
@@ -1688,6 +1702,10 @@ static void _dpu_encoder_trigger_flush(struct drm_encoder *drm_enc,
 		return;
 	}
 
+	/* DP PPS and SDP updates need a peripheral flush on each commit. */
+	if (ctl->ops.update_pending_flush_periph &&
+	    dpu_encoder_needs_commit_periph_flush(phys))
+		ctl->ops.update_pending_flush_periph(ctl, phys->hw_intf->idx);
 
 	if (extra_flush_bits && ctl->ops.update_pending_flush)
 		ctl->ops.update_pending_flush(ctl, extra_flush_bits);

-- 
2.34.1

