Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655688;
	b=S+TYuoPU1rGH72LJ6fUq56enpxuj/3fJ2S1/6dHpOFLPwgU9FZUCEQQHDiSoG/ZMesNY
	 qmqsLXo9Ip47I6ehtgHHDVDotSowRGmdbkJQWmKBPW1BC3kxoNiAGU1efu/STuHNv8luq
	 1gUCgl96Wj0QpdWMv6Vx07NOTmdvKZUND4Z06XYmMK5UjtWGEoZgu4SKlkcVSYgjQ3ZRa
	 umocOgwk8Zn9Ho8iBbs2OBl6haor0TR698eAyAP0YWGslvMVowaQXmC+cxxgP4MEbDkQa
	 V9s0BH2JtSJ9iJ87If4MDAPtxzcrVa0B7iQd4BQE+RhcyG3ZNQ57Fu+Pw1dfh25HREA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655688;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/z/HtKu0G434Urs/p4GaAG4wvRosE68gTAWtKDDlIus=;
	b=5CslFZhOgwY8zEX8t7w7wYOcncQ5A1AL52jZEJBFKav/9H3OaxaDicWDJLY9PnESA/7r
	 jNtRAGAJbuooXynaDBs5c3Jb2Km8rBF+1nJttU8hv7AX5ySt52dzmBwX7hXK4hy4qfqu/
	 7AChiCvoDxSzaJ/AUkBz4u9022plGqQmrsz01YxuHBH/TCWtbfKKSVIOijujsOdu/Bwkb
	 KhjSxckupE56rdy/MLTD0a/VU1zGqasy+lSV+1PuB2jZXSuZwbxDCFf0ZNdAvh//xTAwz
	 yu7Jmpk367OJh/U32gFd2laEMwzZtn+N8vwds1m9ChKp4mb2pFXEoLeEg+8wVTTkyaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpNDLt7q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lqa18KQg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1D2606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1D2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jpNDLt7q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lqa18KQg
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUIQ1NQ802520
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/z/HtKu0G434Urs/p4GaAG4wvRosE68gTAWtKDDlIus=; b=jpNDLt7qGAxYySSd
	h7SsbkQMxMOk1bha0zwVujbVMpuyaDAy8xFIkf7wXTgowUsvJJkQ/cZcT/jGNCcN
	kogD8im7hCrRbm5Dui0LTRNYribWx4HopSfr4OkP+hBa4GjicWj93taw7mSGUNah
	2IJnfzRGJ58kYDCMZrjGwJo9upkVGjhTEzk680Lhffe8T0ztiztYcZgIW644CK8W
	vE6xoGVQRcFRu7FAq7YXu7GAMrIPjJUvSVUYxwo3QSdITPhIoP2iWcz1fLdkKNBr
	wt6CAQUt+HU2LPMr7HxkyeWntNOLN5/Slg1uKa5IP5BtXP0CB874FhBOO3qJTQ+b
	PIAcpA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6rn96-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 18:34:46 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f58b5fe292so75971145ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798655686; x=1799260486; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/z/HtKu0G434Urs/p4GaAG4wvRosE68gTAWtKDDlIus=;
        b=Lqa18KQgW+x2kzSitx4vlJRS1Efq89muKf4T1bo/ebl2t5YOzt0bxXbIf9loMeLW2Y
         mPsS1H7QysGhpxbCwlGJtP+EiJ932EZlyruvbmPDXSIWHNyjQY4nCNzleURhvi/3Cpfh
         DDkR5cCCVsQFMVdyD2ZKJMWwTXZ4Hl3ruS7WM6rE04mUxJLUM8m/GgumD34GRZfwIo35
         AkfQbfNDJMTXNrddVhZQBc/TEISboDKXnCUmpCFzzHBE3KxU/TxL52iWFLLKeRluQJVA
         k//58YivF8yt3lfG4dboRxL6wnTiI2UQUJGkOkc5wbYMJPy67s+D0jOU3Sp6v9jelwxi
         LD6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798655686; x=1799260486;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/z/HtKu0G434Urs/p4GaAG4wvRosE68gTAWtKDDlIus=;
        b=jzy24FSzkRCn4u5co96R+tDoF7ATBLq6v2gU0TxW6R9d9IqsAQonNvsuHcI7r3crx+
         KGK0lmdHBvOb4SLn+vP1LfbX1oXBwTJee66YPdjP83kBmdjvl6xZMUiZLGmWBwY+SNIi
         D5XYCUchRBMm3WhSdFNzOhH8ovsqwcUwEkOTrWN5u5G+CPmuddieiqij8Sl4pX0RNynR
         lCWOr2tAvrocOCU9R8U3k6b+Pvp/109+LQ1gFzAmFR0jVdUrCJoKi+kYPPzEy7J7ZhXB
         CE9Kiu71DTJQCW0fQee2u3g9tZ27VWIyvvGOvCFNwOETWBk41elKnUzKESf9rq63MxeK
         I7fQ==
X-Forwarded-Encrypted: i=1; AL+hErGlk384VWfxr5Jk44+ArnHYDG8P1ph5jiSTOa1k15qeW3+T+xqfK6fpLWo2FYRLwxcqYEdxVculjT3fXfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKt6hZGjD6RrTo9iydOMVxA/3Wtqp2VDgP4gsldDw3TnMO+xCj
	Is6yc2GE9GKjJuDJN3QEyFKcUlBD2OSvsqI53Ag6HuqlL271O5bZeHMAJHvKyqaqdKMdTFRH1hy
	UoksjlsMvOv7MMq/Tgj0qDQqYcmARrOp6nuZ9+nldqkZlMY6bo45c5VBCU/V2oOJEXSAmKpkboq
	0=
X-Gm-Gg: AZFdTZfldvLaOhxm76GaGJEj4IECBf99ZKuyR2U0hQCJZv1b73JUYupnqmEhHxaeMcE
	B0R1OvBrXV5JDqm2hXiIUTr9o42rRZZDfKShSxEot8eaTOJzP1uRN1Aq4v0nOKiRRCNsGZqrEp4
	tc48t9NbQM2WizUNLIMh1RMVmCJqHqTCmmD41OVdaNbfxyK68uVDc3zX8Qzd2/AV2NEpb8opb3p
	2BGxz5plKO2osyahyBHqDi8bnVD6XIythwTjxB114OtID9+JSVnIWMA+msp9RnvcjWSaF+W0M6n
	4ABwPiwFX7CIjN7KHEDJKZJnotPF7s4gmFUEwblx0v1n9gYi31mOj0GEsNsYM4xtEOX66YLcZI6
	NYw4miYmtnT5UaUbojgm0mdBXHwJ2oikLu2KEaG3lqz+7omYsirXjp7+9kXb9Dvp/Ee6i9ZDzkz
	dbQYLi/04+EgwlD1arIoL5
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr178488615ad.2.1798655686175;
        Wed, 30 Dec 2026 10:34:46 -0800 (PST)
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr178488015ad.2.1798655684491;
        Wed, 30 Dec 2026 10:34:44 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm224339825ad.28.2026.12.30.10.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:34:44 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 00:03:48 +0530
Subject: [PATCH v3 12/15] drm/msm/dpu: flush DP DSC peripherals at each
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
Message-Id: <20261231-dp-dsc-v2-on-mst-v10-v3-12-3fb43c2cd6d8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798655622; l=3457;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=nlKmmFoQO4mXX5Z6vQxbuMsEQTuGY7mFX5RpRToxfi8=;
 b=SvIoTMmY6jsLvrFYxshfmad4dhXBsfJ62ntas7yk7fdwYBn8vLVIRBOBiYO5F3KZFxBieQ+7t
 s1dfPG/2G3AASEqzFhojz7XKIMIa8SxjpfOnEYU1mMoKmKMEfBVLsjm
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-ORIG-GUID: 8AtlXgWFPu8AFjzNudrWToxDcpYSXoMM
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b354ec7 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=nyl-YvoIB6f7iU2oFLwA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXye5rIwBo5Da1
 t2wiuT0WGNG5U6cm9S7raR7Anz4R66BF7UQZ4W901XdBcyLqbCAT8zSegdCNh0u43RgYvG/0cRr
 s0GgsUwBPGVfAmR+Da0yGIHcpvNjgVs=
X-Proofpoint-GUID: 8AtlXgWFPu8AFjzNudrWToxDcpYSXoMM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA3MSBTYWx0ZWRfXzeMCdCCha2Q8
 l7uOEKD0QV26sdEZoZY4N7H9jFinKEeKekGao2Of0dHdSdpjJCGpl6XvcU9C242lHaWmEj8XROX
 vBgC8YWsx0+AxT0tjMudZLZ7zEr3u2VHZ22WD1Q0YgmIvkZubl7LnEpv53MUfF6OA9vVwxHoMn8
 47mi70SDC6XkUFVsyVCwCLq4QXhJOf7AQl5F43ZV3V3U/XiFLsBD2Zyit24xGiCXrPaarckhnLi
 ynvndLKygqAdkVjL1Y27CkL9zp1VTGgcNb5Dxbgu9HweXDWl1Nhkx79MbraJd0MeuL28Lg1RB2h
 ZH4RHg+odAJbup6wRSpHNRg2QOjmM0m5EaUOYRZwBpG4jQNuhqIBra7VNb/wojOVlD/yXgLTEaM
 uZ9A5JddDY6WVITtG54AeV1URczQQUxpMM/dJxt8zoqnZeDmp0n0FlqdpNYvIMy/o2uw5Djvevu
 VK9VEkCgfPDdy8zYw+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300071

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
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 0862fe6f277c..e0ebfa00178b 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -14,6 +14,7 @@
 
 #include <drm/drm_atomic.h>
 #include <drm/drm_crtc.h>
+#include <drm/drm_edid.h>
 #include <drm/drm_file.h>
 #include <drm/drm_probe_helper.h>
 #include <drm/drm_framebuffer.h>
@@ -219,6 +220,14 @@ struct dpu_encoder_virt {
 	struct drm_dsc_config *dsc;
 	struct drm_dsc_config dp_dsc;
 	u32 dp_dsc_extra_pclk;
+
+	/*
+	 * Whether DP peripheral flush is needed for this commit. Latched once
+	 * in atomic_enable() so _dpu_encoder_trigger_flush() doesn't have to
+	 * re-derive it from dsc/connector state on every frame while holding
+	 * enc_spinlock with IRQs disabled.
+	 */
+	bool needs_periph_flush;
 };
 
 #define to_dpu_encoder_virt(x) container_of(x, struct dpu_encoder_virt, base)
@@ -272,6 +281,18 @@ bool dpu_encoder_needs_periph_flush(struct dpu_encoder_phys *phys_enc)
 	       msm_dp_needs_periph_flush(priv->kms->dp[disp_info->h_tile_instance[0]], mode);
 }
 
+/*
+ * dpu_encoder_derive_needs_periph_flush - compute whether DP PPS/SDP updates
+ *	need a peripheral flush on each commit, for caching in atomic_enable()
+ */
+static bool dpu_encoder_derive_needs_periph_flush(struct dpu_encoder_virt *dpu_enc,
+						   const struct drm_display_mode *mode)
+{
+	return dpu_enc->dsc ||
+		(dpu_enc->connector &&
+		 drm_mode_is_420_only(&dpu_enc->connector->display_info, mode));
+}
+
 /**
  * dpu_encoder_is_widebus_enabled - return bool value if widebus is enabled
  * @drm_enc:    Pointer to previously created drm encoder structure
@@ -1388,6 +1409,8 @@ static void dpu_encoder_virt_atomic_enable(struct drm_encoder *drm_enc,
 
 	cur_mode = &dpu_enc->base.crtc->state->adjusted_mode;
 
+	dpu_enc->needs_periph_flush = dpu_encoder_derive_needs_periph_flush(dpu_enc, cur_mode);
+
 	dpu_enc->wide_bus_en = dpu_encoder_is_widebus_enabled(drm_enc);
 
 	trace_dpu_enc_enable(DRMID(drm_enc), cur_mode->hdisplay,
@@ -1691,6 +1714,11 @@ static void _dpu_encoder_trigger_flush(struct drm_encoder *drm_enc,
 		return;
 	}
 
+	/* DP PPS and SDP updates need a peripheral flush on each commit. */
+	if (ctl->ops.update_pending_flush_periph &&
+	    phys->hw_intf && phys->hw_intf->cap->type == INTF_DP &&
+	    dpu_enc->needs_periph_flush)
+		ctl->ops.update_pending_flush_periph(ctl, phys->hw_intf->idx);
 
 	if (extra_flush_bits && ctl->ops.update_pending_flush)
 		ctl->ops.update_pending_flush(ctl, extra_flush_bits);

-- 
2.34.1

