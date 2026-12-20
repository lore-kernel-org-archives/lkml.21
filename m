Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773985;
	b=gxehPbVlw8MCiokRdsrdKEO8JwUpCsZI4ivra2V2j85HBJ/8euaZpODmwb0eVaresdLu
	 KNUYrqL7tfo4tnAGsR6Ok1QfgaU0I6YGVV4W7LkhBcNHBw66pQSFAsXXAQQ+uNiLMFVIe
	 BYt3ss7xm06QmBhyVlp1AE3B7K6WJUGhdHa0E/MWAcbA7kSXx+8ANAkHDbrzQbmJTsy/m
	 fQUFZYky2iLDyyuSICd7gfchFawKJCTe/swvDCD0bA138HU1AtrDRiF2aC2/gAVZuXR1m
	 c6fs2ZxeGkwqjauIJ3OlaGzKo/M6UaBW8CdYmYusYNzIQ5BfFSVp+GniJrto/0fnuag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773985;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=w9xjbyvpFFQf5R1tseorBRsthRilYyk6gBUaFI/m4dQ=;
	b=e+SKoI5kwjcz/UAnBqvLuOG2gSWugk7bhJ/NyNKC3ConlByah938XCsSi/BHL725PSjw
	 OQtJKLZiTZpg168C6RWXfpoQHqkPCXZE80I3/fiwCtau0XUkiEHjH0OTUKkRQySEg/TXP
	 KhXcbQc4CTzAfameOGZljZpgQgD78nLq1/gTlI9QUdafp/K23thKJH89eNV6uhAVRH4Dv
	 QMm0r+ot7TZkXyKTR91EflvhbkioBG2h7BHaUenxltki3SvGANZcuWMazsByHBtVP6S2I
	 JjnEGEfigVa6iWQ7yxILC8JOsBTAbXMEVZj2He6ln6/ucsspnPPwyE+upsNSO+LoySw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oe88YN4m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSgQEJ1I;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F283D606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F283D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Oe88YN4m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSgQEJ1I
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9plAj152283
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w9xjbyvpFFQf5R1tseorBRsthRilYyk6gBUaFI/m4dQ=; b=Oe88YN4mrao+slje
	iOFBgK0WlcfW7HTC+MKuFdODjZWBWikMQGSZ7ngC6GI2EZzeeILCgVAFsFP+mqhy
	SzRWc1mBML2X44WPrIkj3ACuA55I3rOxTeBbWcQr884yu4pK5t3JySYHkkfhgBWg
	/rLyRKyFyoMrxoTuXANyCoYEnrdQxw1NBGYxc2+JXi8hB8ZSTeHdYqdEfElGwC/4
	0fF/Di169NICvSzJ1tABcmwD0qirxjkvhEgYURbNnDVXUmELfqJvu/P/e2fPBjED
	N+VprxOQtWzZNZuY9LxRLPUNCgzVFLmP6CxHvzOZMEZ3+OZF2Xx4WxWp/TdW7pHE
	JQsVqg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hu7mu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:42 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so22845a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:39:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773982; x=1798378782; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w9xjbyvpFFQf5R1tseorBRsthRilYyk6gBUaFI/m4dQ=;
        b=iSgQEJ1IGVFFGHsSk5aFGO4H6sJLk/GA+9fq+weO/nOt0xJML7wXsRcIn4L9coUGzb
         BhlO/2WDgIGKzjAtz6t8amLaqrzPpqCAK59CqyzEqEbIwYWeZCVl8BcN2k0DDpptURvC
         LVxSSxRWTTfZ+bi2Jl/6uz5ryQ9pwr3BQEJZubsuNAH63DE/HV4Z1uOFyoZ3nLFsI186
         BIErxmiW26za4XX41oerhL1Cuoftz42OdFllcN5Q68eCAeEEWC92SyvD9cKlLUBGubx0
         J5JtoLbzd7A8HN1FuwjAw/+Z15Sffm8T1EzRqsysF2T+kh1Q0qOM3bTzrwV/Ri4cikl0
         61rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773982; x=1798378782;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w9xjbyvpFFQf5R1tseorBRsthRilYyk6gBUaFI/m4dQ=;
        b=zou31EHm0T5kyVubzX08Mz6OI9ZQcA4U2kxtPb6wZe0ndIcQKI7MIMMFt19JZouYUJ
         nE5Jfpd/1P+d5UrVefwM4qwNvTcynR6HnivnKbfo1UmyrwC7d0Unoo/PieNbm+1WfxFa
         oMgQwX8tRA65kYjlfkiEAPo6zhZvdejrkidXqfkvk0iecpjG9KrI+0Idpt+idmP7yFny
         kxBkQHEs+n3Zrxvgtqkhlc54Kf9B29KjybCpLlSAfj/bDJ9FHct6p+4MblSs7E5nLPeW
         r2w79mq+zuc4VrxtyeAZQdiVpm8EekO0pmesNAH55mT6u62fXnjD7qHJ1cRT1O8ON/c/
         UO7Q==
X-Forwarded-Encrypted: i=1; AL+hErF1vc4Py0Nwl1JTU6wSbYVrlI5YNYVwJdmHrzCwQGQTR0qe+gsE1HusWTN7HQMvjcdk5c8rbfoiO6R0y8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIs8jHkmvAONQH130Ja5XUvwOM/PrNlS2VpN96UbTx5baOYZMC
	XqgwyehDdI10TQo4n5wTgdkRgUQf5DEHwiz39BT8nvpTJQJKAFdXxj3hqne2QVz+2aMXx0yQPmX
	rJk9egLZwuxjR6sLc55WRjCOnSKUbWzXUl01G4vtDLBTi4DKs5ErOlSjx54NiSZEGlB+/5cad1S
	A=
X-Gm-Gg: AZFdTZd2BMPy1pYxA7dO6g1rEtBWDrZ0SKbWWZbndAesbp8RwySJjLREvhkmL61FjLn
	xd9rX7JevutwYz+3FpQpqQQW5oXizd1N+0Cxtw4wnwgqMBYhfH8WSHTUNQuXstQ6eFNU7ZDM+Yy
	gAFHS/ySXTbsTQOX0yhuBVbmGutytgstGbe1QOEyggBRgfWgp+DbAOdcxwfHJXDR9hBrmRo108h
	HY/HEzmLyrCdYnFSvYOz1v+xpvWc3ROC8BKsuK4mBm7Wrn/ZAL6wzFybkoHb6nEex3JiX53aFlM
	riu0o8Hr1n49m4EMLpfnqS8Xs/I4LKIt45IKTZ1ZgVJjHWyU2aEfPcZ71eAjZfIQSljMEqJvUKQ
	v68hFbQfYw1xgin6p/CCaiCsLL6okfr8z2/eLuV7XmDesdstwfkqsT6Je2WW6ZgnqKBXAUjglKA
	30UYoG1jmONNMzLjMHh6dy
X-Received: by 2002:a17:90b:1c0d:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b9b41e8349mr2607530a91.30.1797773981745;
        Sun, 20 Dec 2026 05:39:41 -0800 (PST)
X-Received: by 2002:a17:90b:1c0d:b0:3ac:9ed8:f301 with SMTP id 98e67ed59e1d1-3b9b41e8349mr2607518a91.30.1797773981305;
        Sun, 20 Dec 2026 05:39:41 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:40 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:26 +0530
Subject: [PATCH v2 15/15] drm/msm/dp: clear MST DSC state before AUX
 teardown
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-15-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=3886;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=NOCq+kAY0u/vNEq1nQpjCl9me/yjXq/2mqRwMPKrXck=;
 b=Wdm/sQ9yi+aum80B1KPPcKf7NuRiRd2SQ4kOTwwiiK6d+XDnyxollStWaBh00fatoEhSYV3dH
 /hRV82IrMmbDP6xVTlQwojnBA+ss1Jg7hWvoHBCCQfyJ3v2Av9UaSJJ
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: J4Su28OEwVs6qMmwBWblwGRSUNRI-lcB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX89IdLNEfTRLA
 S0Jg2uco35xaRghXHAHrc8XOraGKnUMJ0LanBu9kAyWrrgQdCBAi8Sf/IfoSLxGqx2enVWSh6Hz
 NKLeZZwUIbzfxlJhnrq5tBI4gCP1XYI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXzcWEQJxWWRZ4
 AZTu8cyP+/cTs7CVD8Ogs+z3SYeMmJDK13EJyROqfPbM0B1W2ZajK2lF4ey+JLkIlILFakfUrYh
 Wn8uusIlwXKZk6hHmaw9sp2vlcS88WGXmfCuzup9WUftAchAReh2M168BDM4lp3yzKVyW2eTx0q
 ivEOFzxhXKfv6IkLKkv7vaMLezxylmfJH+9/TZmzwIag/UAhWbML5GEXOeHnpoSl9lKBEyMmz0y
 oEVvweKAIqAxV8m0tbEGD58dDg0UibKcew3ZJrpzkiHWjHY405IpEAovBn29Dvj6dp1vCaHdq7m
 d+oJqc15gWUI4BsLPAvZjxnucTmC9hG7AzoK5CjKh0rRi7rIEmjTOhObTeY+YK/LlMnTJOfX6+K
 v+XcfHYxCt+Vrsjn1lMSNG8g/u6xhI4xr1WS7jHTtf0e0lZsAOGdRQW7ZcXaAWV0y34Re/GlEk1
 p9xJwslWj39gLVrOkCw==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b27da9e cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=EWRvevhUv4CkYwD6IvcA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: J4Su28OEwVs6qMmwBWblwGRSUNRI-lcB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

MST topology disable and HPD unplug need AUX transactions to clear branch
decompression and pass-through state. Disable the MST topology before
turning off AUX transfers, clear cached DSC state while AUX is still
available, and avoid redundant DP_DSC_ENABLE writes.

Keep physical branch decompression enabled while individual streams are
modeset and clear it only during full MST teardown.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 18 ++++++++++--------
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 14 +++++++++++---
 2 files changed, 21 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index e45ba1b10091..057783cae4ea 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -508,19 +508,26 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 
 	dp->panel->video_test = false;
 
-	msm_dp_aux_enable_xfers(dp->aux, false);
-
 	drm_dbg_dp(dp->drm_dev, "Before, type=%d sink_count=%d\n",
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
-	if (!dp->plugged)
+	if (!dp->plugged) {
+		msm_dp_aux_enable_xfers(dp->aux, false);
 		return 0;
+	}
 
 	/* Don't forget modes for eDP */
 	if (!dp->msm_dp_display.is_edp)
 		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
 
+	if (dp->msm_dp_display.mst_active) {
+		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
+		dp->msm_dp_display.mst_active = false;
+	}
+
+	msm_dp_aux_enable_xfers(dp->aux, false);
+
 	/* triggered by irq_hdp with sink_count = 0 */
 	if (dp->link->sink_count == 0 || !dp->msm_dp_display.link_ready)
 		msm_dp_display_host_phy_exit(dp);
@@ -535,11 +542,6 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 						 dp->panel->dpcd,
 						 dp->panel->downstream_ports);
 
-	if (dp->msm_dp_display.mst_active) {
-		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
-		dp->msm_dp_display.mst_active = false;
-	}
-
 	/* signal the disconnect event early to ensure proper teardown */
 	msm_dp_display_handle_plugged_change(&dp->msm_dp_display, false);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index e054a00de5a4..3bd81810a6d3 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -609,18 +609,22 @@ static bool msm_dp_mst_aux_in_use(struct msm_dp_mst *mst,
 
 static int msm_dp_mst_dsc_update(struct drm_dp_aux *aux, u8 flag, bool enable)
 {
-	u8 value;
+	u8 old, value;
 	int ret;
 
-	ret = drm_dp_dpcd_read_byte(aux, DP_DSC_ENABLE, &value);
+	ret = drm_dp_dpcd_read_byte(aux, DP_DSC_ENABLE, &old);
 	if (ret)
 		return ret;
 
+	value = old;
 	if (enable)
 		value |= flag;
 	else
 		value &= ~flag;
 
+	if (value == old)
+		return 0;
+
 	return drm_dp_dpcd_write_byte(aux, DP_DSC_ENABLE, value);
 }
 
@@ -663,7 +667,8 @@ static int msm_dp_mst_set_decompression(struct msm_dp_mst *mst,
 		enc->dsc_enabled = true;
 	} else {
 		enc->dsc_enabled = false;
-		if (!msm_dp_mst_aux_in_use(mst, aux, false))
+		/* Keep physical branch decompression on until link teardown. */
+		if (aux != mst->dp_aux && !msm_dp_mst_aux_in_use(mst, aux, false))
 			ret = msm_dp_mst_dsc_update(aux, DP_DECOMPRESSION_EN, false);
 		if (passthrough && !msm_dp_mst_aux_in_use(mst, passthrough, true)) {
 			int passthrough_ret;
@@ -1130,6 +1135,9 @@ int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state)
 	int rc;
 	bool mst_fec;
 
+	if (!state)
+		msm_dp_mst_clear_dsc_state(mst);
+
 	mst_fec = state && drm_dp_sink_supports_fec(mst->panel->fec_capability) &&
 		dp_display->dsc_caps.num_encoders &&
 		msm_dp_wide_bus_available(dp_display);

-- 
2.34.1

