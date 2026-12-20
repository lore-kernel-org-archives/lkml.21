Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773953;
	b=Eo3Zsd/4hA6Lpt+6jS7Lt1qa8YsEk8pfhOy6q8uSKinJp7WGDscWNqNtqaGMQB0xzoDC
	 r+mHDnqB5QC+eahYjxXhUAZnTUL9nizV+ltQFHOF5yW73ANkSGUUPzXISlJPjYMzYUoId
	 xkjuMESkjw/EdBz2LRDCJBnBy2sNHH+fXYtBwU+wuO4X1WvUKuYdJMy0EpS1t/zFiZhOw
	 yNvAILfgWl9YXIw90ty+XJ6Zj7VPHj56I8AaPqn2+NiZqSKaJ7w0MFEgPk7QdJjHY8oGz
	 zn4d4SiAFxEzJheQZ+3kMDZxPlVhS8rIU5F8Twsv60cg3C9+crNaaR81SbHMrnXNDBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773953;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x8ESw4GeVIyX3wG/luUVH9OWS0eSo9qiE0WUUTHGpQg=;
	b=A2Sp0DajneMRfOVuBx7c0UNRhXRIxFPhZPaPBFq8ULjcCY7/t+HS9ENjhTEQaVcpfPnx
	 sCLBJzQbMYexXXDuN9vrQhcp4m5dCtfR7rQ4g1FtH2LOg+CBFccj4ISxvbz1sFasBfj5z
	 2EkWL0cGMNwC01r5SndF7eaUXrGbiz+xGlrm2D/qtFKwDp+j1m2ItOyH2OKmLQk8/OMXP
	 X38XytgdechZ0merX3JT/5fHiM/UwAIs98uDsQAo4oXaeuzw7WR8fDgUu0WRBxnkY6lY/
	 HuhXjU+K3H+O3wc/xjULiAzeknPMpW9B0z8b7CzrQk7ttDVkw38FYP9BNN3Vvdt3b/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZeeKUjLK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e18sqd48;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B60606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B60606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZeeKUjLK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e18sqd48
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9plCX2785500
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x8ESw4GeVIyX3wG/luUVH9OWS0eSo9qiE0WUUTHGpQg=; b=ZeeKUjLKpmuHHTlV
	ttbLfqV1UwIOUk4gitkp5bOTsfbOzTLYN/pDfN/BMqAdZ0tWN0AgJXue0/p3XbIB
	kzvMn+osl4rqIlcKeJieMPoAH3TaG+2wVbpmpiC3uPMWxQ7Jhh8MMXDelwJdVYtc
	MFbTMjrTn9/Dcp+3chnW6aawlK3F/9qd888lMn4IKkdQXGJB+Up3przzPAhASuPR
	ISSgHt8LEAMNK+dP1o1ddiJxdYM//19/GAkM8MPMy3n+vFK2BRycWX/CUbM8XTCv
	XwW/taPpMMWCFyiNdEuwkv0E3bh6SFbrgeMDKWCdtKloj3IsJpYDDJAurgwhvV67
	Y3LDcA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8k2fh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:12 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so761086a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:39:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773951; x=1798378751; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8ESw4GeVIyX3wG/luUVH9OWS0eSo9qiE0WUUTHGpQg=;
        b=e18sqd48HPxmplC+NRUWLNn4J1ftOWRBBNH9jF8uX2IaHWFFOk41U725grm083hZzk
         9k5fQA6QKl+fbV3tEqyUV36/OH6TcTZystDritmzXorKfa2eWn+ur/bfG/mmCxaPngRs
         9aIQ/FJoVuDTYuSkzLxQ7q/EsO5wljSEh08JRpk60YiUW8tiRkqyhMpE1fpcvEx+21Tr
         Nx2s70qyW7DAFFjnystsa5gL2RuXvZNMl6Vdg3l/Lhk9wMqsdLe+CYAQN8yL7WHeDpIK
         S+FpiHdPzcAo9LPFAcmud+Bn9cH6/gBukIfTwb8goMWNAGTpHDiC2ohxvHIdJN4fyqnu
         nHNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773951; x=1798378751;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8ESw4GeVIyX3wG/luUVH9OWS0eSo9qiE0WUUTHGpQg=;
        b=AH5Te4YzGa2gnOg6FOFWWKQezJVfX4fZJVD7nayrGDvCmhzK/VuzEkvt1ggTcBYYBn
         Pn7HPsohkV85wCTnuN9xLJxVUifUbHJdg4mKktfawmX1rzBI0Ucry1nELWnudMAESRoi
         RPH+DPKOFEk9oM5tUNJjy4qVjWULlNdlOmSag7RzYekxp0ZnnH2/o/9xYvchOKOEGd80
         yt/7rHWsRuLMb7slMVd0QIXWzE/FO297iZDkqEYRzSLypBsj41vro8h1aZas4FIx5Kri
         6XKQEbYO05IUSBOFOlypUMa/USTjSpNAEx4qYqJ2H5nnXhghUT0FlSsq7rOnXQEwNtWa
         DCTw==
X-Forwarded-Encrypted: i=1; AL+hErE2ERHGYKZpNiyDizTYjNybK5vy7t89JIkN7+oBFY1XxTd5eMzXKzhrGAcCmdWOSq2O3f7I3oEA3zjkaEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOEvaU5opaZCVPAIwyWVj4NrwXr3HjLhclcohJnk50aVGJ6B44
	I0scwgJHpqRdv7/2RYIr6w1b2k5bWN7XGoXJFLfWLXcw+IBN06boE4MeVqhQ9u6ZC6hpX3/3yKG
	Fn/4P1LNSfcgPLZHayoe6g9MD0+7TMajRj4IGVzGylp9xQJeoztTo462AO1dNins6ezY=
X-Gm-Gg: AZFdTZetAWhcG+Pk34TZ+he+UzL/XYbySaxiyxpIUaQhb4I7/nNgNp44QJeDo09q4fe
	HpML08Z1jvGnKGpFc91QnthQKHai1elsfgxuVRQ3uqcnoEDqefSWT0xakNwWZ+RzznXtStuCHEs
	20fFOIH7YjkZLCLHCoDCbACAcnqD0aXTSlTy39l/qHEJmHKi9eg5kPOLDRcfx8o2oR/2eTPNXp6
	9EZi8BTg1Ll+XE89leQw25shArhieZZZwgg3CmomztXAflVIEiBn3QEm0GPFWUsxA+7ChNRbpVS
	0W32BejF/Ux0BvmQuEdcqeWpQcl94+QMEZrZ5aeeeWXJm4K0l3JssUe7cdximtQVOHD4ToOYSZ9
	RcZVnN0y3Hor6vhLwtHaCHTmqK+dikrK9wtsIrEOPow5POAfYAzWDqC3tb7PzfwqDkl7Is76YJD
	n2SPCPKtuCMFqqpvT6HGr4
X-Received: by 2002:a17:90a:ec83:b0:3b0:9deb:d994 with SMTP id 98e67ed59e1d1-3b9b435031dmr3339008a91.64.1797773951016;
        Sun, 20 Dec 2026 05:39:11 -0800 (PST)
X-Received: by 2002:a17:90a:ec83:b0:3b0:9deb:d994 with SMTP id 98e67ed59e1d1-3b9b435031dmr3338983a91.64.1797773950483;
        Sun, 20 Dec 2026 05:39:10 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:10 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:20 +0530
Subject: [PATCH v2 09/15] drm/msm/dpu: derive DP DSC state from the atomic
 commit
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-9-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=9189;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=ps7N/DarIvc4at8ncnohUbQnFs7s939+JICn2JiiMHQ=;
 b=3dbCb0phH8Lq5CF4jsqOCNzQ2c2aeaSgOrsDN/kX5UdTshcSYPz3+BNCw4wZFSetxWtZGZG5H
 XNcWTf5A0JaCidiTT+A5DjbmUTEV9Q33hKubph8V9qJPQRmmP+UH4j0
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-ORIG-GUID: EmFHVWVkfiw84lEKW7LZUCD7s-l1Ijz7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX/cN3iqYAvTCB
 6c01yrHTkeiv2rSGxIkegcQDG7wjlurKewCgBKghkqDIAcb5lYQtjAFqAclBn8r/1W3T/wlb9Ce
 8QjtMZoWfOmxpdt5KitGbObYjNml/Eo=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b27da80 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=cYsjZ1nsm8wvG_yOLOgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: EmFHVWVkfiw84lEKW7LZUCD7s-l1Ijz7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXylI0lZj01pMi
 hi6OfzfMqdTGe6v2aLb5DX5YZHmHT8wBBRZ7isZX18Px90tH5fVDKA2QvBQXEPQ4h7x7dJQbe66
 N8KqlNSwx2V1N2qFHhw1iZmHUUeJb0xZtkWoi3sPmrdHTNYsM7QFNODiLyo310tP09sjN1TL27m
 Lfu14mnJXG/ybXfSS5vhU8tQzP3Uvv42q2gUplbEPzSovyOP4JSatYB8D+X8RO5Egkzx7U/5LTb
 rirnc/5UzcqyBTuwK89T/gkvdCWfwD55udLEHzZPBcFbmgW86cVtg1EvL6fLmDB9vNvd3xuwIjP
 gQ2VF+rXimRrtcHluUom6oVrXZq/E1jS4MZL12Yd3+GR6A7oRatJ/v3FsQM1wujZXxMUu8JGYxu
 qS/fOg2EfJdMYZTkgiPUuN/rS06N2xrGZqyBohlES09k9SXzpTWGVdq3ZWBRR5l7/M+GHgvHi8f
 mJurqEx7DusxcNF4mZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

DPU topology reservation and encoder enable must use the same DP DSC
selection. Derive a caller-owned DP mode from the connector and CRTC state
in the atomic commit. This avoids private bridge state used only to cache
that result.

Use the derived mode when reserving DSC blocks and when publishing the mode
to the active DP panel. At atomic enable, copy the DSC configuration into
encoder-owned storage because the transaction and the enabled encoder have
different lifetimes.

Keep the existing panel-owned DSC pointer for DSI.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 29 +++++++++++++++++-
 drivers/gpu/drm/msm/dp/dp_display.c         | 46 +++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_display.h         |  4 +++
 drivers/gpu/drm/msm/dp/dp_drm.c             | 28 ++++++++++++++++++
 drivers/gpu/drm/msm/msm_drv.h               | 14 +++++++++
 5 files changed, 120 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index edf30d7d3d16..7d3893cf6cb7 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -170,6 +170,8 @@ enum dpu_enc_rc_states {
  * @idle_timeout:		idle timeout duration in milliseconds
  * @wide_bus_en:		wide bus is enabled on this interface
  * @dsc:			drm_dsc_config pointer, for DSC-enabled encoders
+ * @dp_dsc:			Committed DP configuration owned by this encoder
+ * @dp_dsc_extra_pclk:		DP DTO tail in source wide-bus pixel clocks
  */
 struct dpu_encoder_virt {
 	struct drm_encoder base;
@@ -215,6 +217,8 @@ struct dpu_encoder_virt {
 
 	/* DSC configuration */
 	struct drm_dsc_config *dsc;
+	struct drm_dsc_config dp_dsc;
+	u32 dp_dsc_extra_pclk;
 };
 
 #define to_dpu_encoder_virt(x) container_of(x, struct dpu_encoder_virt, base)
@@ -649,6 +653,8 @@ struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc)
 
 	if (dpu_enc->disp_info.intf_type == INTF_DSI)
 		return msm_dsi_get_dsc_config(priv->kms->dsi[index]);
+	if (dpu_enc->disp_info.intf_type == INTF_DP)
+		return dpu_enc->dsc;
 
 	return NULL;
 }
@@ -674,6 +680,13 @@ void dpu_encoder_update_topology(struct drm_encoder *drm_enc,
 			topology->num_intf++;
 
 	dsc = dpu_encoder_get_dsc_config(drm_enc);
+	if (disp_info->intf_type == INTF_DP) {
+		unsigned int index = disp_info->h_tile_instance[0];
+
+		msm_dp_get_dsc_config(priv->kms->dp[index], drm_enc, state, NULL,
+				      &topology->num_dsc, NULL);
+		dsc = NULL;
+	}
 
 	/* We only support 2 DSC mode (with 2 LM and 1 INTF) */
 	if (dsc) {
@@ -1341,12 +1354,26 @@ static void dpu_encoder_virt_atomic_enable(struct drm_encoder *drm_enc,
 	struct drm_display_mode *cur_mode = NULL;
 
 	dpu_enc = to_dpu_encoder_virt(drm_enc);
-	dpu_enc->dsc = dpu_encoder_get_dsc_config(drm_enc);
 
 	atomic_set(&dpu_enc->frame_done_timeout_cnt, 0);
 
 	mutex_lock(&dpu_enc->enc_lock);
 
+	if (dpu_enc->disp_info.intf_type == INTF_DP) {
+		struct msm_drm_private *priv = drm_enc->dev->dev_private;
+		unsigned int index = dpu_enc->disp_info.h_tile_instance[0];
+
+		if (msm_dp_get_dsc_config(priv->kms->dp[index],
+					  drm_enc, state, &dpu_enc->dp_dsc,
+					  NULL, &dpu_enc->dp_dsc_extra_pclk)) {
+			dpu_enc->dsc = &dpu_enc->dp_dsc;
+		} else {
+			dpu_enc->dsc = NULL;
+		}
+	} else {
+		dpu_enc->dsc = dpu_encoder_get_dsc_config(drm_enc);
+	}
+
 	dpu_enc->commit_done_timedout = false;
 
 	dpu_enc->connector = drm_atomic_get_new_connector_for_encoder(state, drm_enc);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c47173133ad5..98c5d0b36400 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1847,6 +1847,34 @@ int msm_dp_modeset_init(struct msm_dp *msm_dp_display, struct drm_device *dev,
 	return 0;
 }
 
+int msm_dp_display_get_atomic_mode(struct msm_dp *dp,
+				   struct drm_atomic_commit *state,
+				   struct drm_encoder *encoder,
+				   struct msm_dp_display_mode *dp_mode)
+{
+	struct drm_connector_state *conn_state;
+	struct drm_connector *connector;
+	struct drm_crtc_state *crtc_state;
+	struct drm_crtc *crtc;
+
+	if (!dp || !state || !encoder || !dp_mode)
+		return -EINVAL;
+
+	connector = drm_atomic_get_new_connector_for_encoder(state, encoder);
+	crtc = drm_atomic_get_new_crtc_for_encoder(state, encoder);
+	if (!connector || !crtc)
+		return -EINVAL;
+
+	conn_state = drm_atomic_get_new_connector_state(state, connector);
+	crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
+	if (!conn_state || !crtc_state)
+		return -EINVAL;
+
+	return msm_dp_display_build_mode(dp, &connector->display_info,
+					 &crtc_state->adjusted_mode,
+					 conn_state->max_bpc, dp_mode);
+}
+
 int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 				   struct drm_atomic_commit *state,
 				   struct drm_encoder *drm_encoder,
@@ -1855,6 +1883,24 @@ int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
 {
 	struct drm_crtc *crtc;
 	struct drm_crtc_state *crtc_state;
+	struct msm_dp_display_mode mode;
+	struct msm_dp_display_private *dp;
+	int ret;
+
+	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+
+	if (!msm_dp_display->is_edp &&
+	    drm_encoder == msm_dp_display->bridge->encoder) {
+		ret = msm_dp_display_get_atomic_mode(msm_dp_display,
+						     state, drm_encoder, &mode);
+		if (ret)
+			return ret;
+
+		msm_dp_panel->msm_dp_mode = mode;
+		dp->ctrl->wide_bus_en = dp->wide_bus_supported &&
+			!mode.out_fmt_is_yuv_420;
+		return 0;
+	}
 
 	crtc = drm_atomic_get_new_crtc_for_encoder(state, drm_encoder);
 	if (!crtc)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 89a52b3f0897..d086a0010e06 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -38,6 +38,10 @@ int msm_dp_display_init_mode(struct msm_dp *dp, const struct drm_display_info *i
 int msm_dp_display_build_mode(struct msm_dp *dp, const struct drm_display_info *info,
 			      const struct drm_display_mode *mode, unsigned int max_bpc,
 			      struct msm_dp_display_mode *dp_mode);
+int msm_dp_display_get_atomic_mode(struct msm_dp *dp,
+				   struct drm_atomic_commit *state,
+				   struct drm_encoder *encoder,
+				   struct msm_dp_display_mode *dp_mode);
 
 int msm_dp_display_get_modes(struct msm_dp *msm_dp_display);
 bool msm_dp_display_check_video_test(struct msm_dp *msm_dp_display);
diff --git a/drivers/gpu/drm/msm/dp/dp_drm.c b/drivers/gpu/drm/msm/dp/dp_drm.c
index 7636da6ae2a6..cef3eb3f2888 100644
--- a/drivers/gpu/drm/msm/dp/dp_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_drm.c
@@ -101,6 +101,34 @@ void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width
 	dp->dsc_caps.max_input_width = max_input_width;
 }
 
+bool
+msm_dp_get_dsc_config(struct msm_dp *dp, struct drm_encoder *encoder,
+		      struct drm_atomic_commit *state,
+		      struct drm_dsc_config *dsc, u32 *num_encoders,
+		      u32 *extra_pclk)
+{
+	struct msm_dp_display_mode mode;
+
+	if (num_encoders)
+		*num_encoders = 0;
+	if (extra_pclk)
+		*extra_pclk = 0;
+	if (!dp || dp->is_edp || !dp->bridge || dp->bridge->encoder != encoder)
+		return false;
+	if (msm_dp_display_get_atomic_mode(dp, state, encoder, &mode) ||
+	    !mode.dsc_enabled)
+		return false;
+
+	if (dsc)
+		*dsc = mode.dsc;
+	if (num_encoders)
+		*num_encoders = mode.dsc_num_encoders;
+	if (extra_pclk)
+		*extra_pclk = mode.dsc_extra_pclk;
+
+	return true;
+}
+
 static const struct drm_bridge_funcs msm_dp_bridge_ops = {
 	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
 	.atomic_destroy_state   = drm_atomic_helper_bridge_destroy_state,
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 14ac477b8f6f..8d65a800065a 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -351,6 +351,11 @@ static inline const char *msm_dsi_get_te_source(struct msm_dsi *msm_dsi)
 struct msm_dp;
 #ifdef CONFIG_DRM_MSM_DP
 void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders, u16 max_input_width);
+bool
+msm_dp_get_dsc_config(struct msm_dp *dp, struct drm_encoder *encoder,
+		      struct drm_atomic_commit *state,
+		      struct drm_dsc_config *dsc, u32 *num_encoders,
+		      u32 *extra_pclk);
 int __init msm_dp_register(void);
 void __exit msm_dp_unregister(void);
 int msm_dp_modeset_init(struct msm_dp *dp_display, struct drm_device *dev,
@@ -380,6 +385,15 @@ static inline void msm_dp_set_dsc_caps(struct msm_dp *dp, u8 num_encoders,
 {
 }
 
+static inline bool
+msm_dp_get_dsc_config(struct msm_dp *dp, struct drm_encoder *encoder,
+		      struct drm_atomic_commit *state,
+		      struct drm_dsc_config *dsc, u32 *num_encoders,
+		      u32 *extra_pclk)
+{
+	return false;
+}
+
 static inline int __init msm_dp_register(void)
 {
 	return -EINVAL;

-- 
2.34.1

