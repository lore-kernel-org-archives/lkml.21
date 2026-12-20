Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773958;
	b=kS7L/MQfrieDgJWWLaITB1cvErq4gGLXsWE/fp0DLy7sfmelFKIgK3oNA3veQe7TuLry
	 xte+FHa7EDuShI0O8zGmC58J6OOUVflc3tLpqxvxNxg3r6IBt1R2IdWG+Baz3JTSYJMF5
	 OqQ6q20KdWDuNk5MP4CTKE16wxQL6L3wMsYDNldLGFpIKKRRb+mFjVc9eEQPggOMAWYZI
	 0Jhlv6ZgoRUiWbDGNPnFQgrDt6zMcZf2zgcwvipaylTDArQzRYVXlyzSWtb8a5eqpgMeq
	 Kt1Bkf1UNiot22UXSeoKeoCrHg5XeTOafApDQhzyTSPMsru343tSBJzkbbV9XuZ8eJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773958;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GtbE9Z8pIoj+darngLMOj5PHvynlwWZKaVXySkKF+SI=;
	b=hcZA074DzqPHahRHt50J8KjQ5CzusaO/7qQ5Ei6lIBCzokuCptUnYG5+nKaDqi5Q2pFB
	 Zqk1PFzdY7GxBzWM3E8aK1F4nN229MDR5Bq7TQjCCEhTmZVQp0lbFZkFy9XgobDEUDy5B
	 8PdfZgyyoHcBT6reylZ95NgO4fXabHF+kBpu3/hjQ2n/Myb8xtwoATxUMDQ+7axZWwbTM
	 TciQuRI8bms80MtNsnTVjZ7bXZ7u7n6ltOXKvv3x8OFlYnaPuJQtOVT+dI7gTJGE9h/eM
	 djSL/6rSPEoP0FwEcjiWINJcJkWo+xXfMeuHdAERx4D3de7Cjk1xxLTJhq+4w2X+XoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=px7B48Kf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUiz7d+u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B1F6606A335
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B1F6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=px7B48Kf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUiz7d+u
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pFKr760912
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GtbE9Z8pIoj+darngLMOj5PHvynlwWZKaVXySkKF+SI=; b=px7B48KfoNHQwHoY
	kmepfvlVseggSVy5rZopRsyC00pXoXEAaP5als/mqBnB52cZD3C8wyHC6mba+Ni0
	AG0X6aSzbs+s79+LGMP577PxBS4c6bTdE2zVfYUG5qKPEVWE5wp0Aq1GibF8qvET
	h09S+hDE0sDXXraEJCCU6FPdbJz6mcX1QRiDTKlnUM6XCu6Nv7Bg79aL/6cDjVF/
	bYnkq8O2J4hdROG2G51hfkBBi3fkBfwwCPFm8u3QNEM0Rxo/+/cywBmnmahqp6O1
	PUKDsvzVRjYZ0FfVllkuqEaccsaGShWcauU//awlpSonama1WFg0XgPZVDqI7gF7
	IWcM0g==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgyk6kt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:16 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so2365147b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773956; x=1798378756; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GtbE9Z8pIoj+darngLMOj5PHvynlwWZKaVXySkKF+SI=;
        b=ZUiz7d+uWPW4U7aibz3CxqBk58zN2lUNaHBQTMDf1caVDzgY2f+9GbWjVdinW2g4sV
         2OACyEcpvvwmRiu5xwkcLnsYp1247tKHCZ8FPgpAJawcLAgAOAq3FhcmVJfFNZGM/gSM
         DX9JV/JdH1b5dpk94tZ7QHPbXpQzCYkmOo17/bMguky/quGaYSvhc5EtFrXJuRAI2Q/5
         q+gvyRenz4PZY/nPZKgt8+/sEtCfmv9j3Ie/kkJLMyXg6DP4PI8M36hufN5QqychGAO/
         NJD5eLtKDVY8qJoJOetXUQ7ixk6z7PvnH8OZtuGf2O1fPD0ECdmpiWBrzAr/xxJaaU84
         2abw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773956; x=1798378756;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GtbE9Z8pIoj+darngLMOj5PHvynlwWZKaVXySkKF+SI=;
        b=Cg6i8jBfufh80w+RevM3jjKhpC5CbK3875A1TtOvlYbUSQVqjYG2ATy9b+2JutK5Vo
         cOEENUx04cbwQKu/mP0XMCYnkFaUsLrQnk13xwdZMXhiD9xjacx7xTzVH5V7oU80XW3g
         VivKGDwvIwuB10QGf+yoJbLdNeFwQ4TV5DdSfNe4RYb1bZwzFJg6odphEXCRwbi60+/j
         /7tFbeImDYmPtPEAj1ZswbcWRuVusUjtkWQi8BYODvDs1qbLVh7Tc1sLA0UN88kp78Iq
         hARW+atQ9nWjuVeJMyvFAXrSmtN9bL4kuajPnpaoUwfwGXSzhomuLBZUw7YJ5erTNLU/
         feCg==
X-Forwarded-Encrypted: i=1; AL+hErGv4zshB/AlGkOUhqCVAvYhTDVhZoCRDKhtIpBm6TKwTRQovZKWJ2rjbb52BCfzaCCm2Iq5VOMbpDkrGJA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaigug/e3htRXz6nm6kf06y1fAdJQ07zOtI6E9yB3IQdgMnTNA
	+u6pXLuBV8OVrX6eAem7Jtntc4J8zJzCUQpLwDN5g5lupe0lA+DCMWZ0TL/usx/AXNGrYLtWxtw
	6I2hQsUO4Gjvu09sgLpkYn9s4bPkn/Cn14VKyxLmVtoVhYr7aXu8W9/f+YZxBzBWowkU=
X-Gm-Gg: AZFdTZfUia1vdxZRWd78I/ljDkwDyJtcYWWUgg2f0+IWVqYVeRnlGTeWzs8Y4xPvJSr
	UCFxwaj/rSiDuZaArNbOqKFtlErrRSeRqxJSCr9zSrAvEm/+QzAblDKHqkpIRCQ2aBaY/l3DqIF
	5fdQ/cB/01JwqOQy5Jou6iFmzTGoAw8mulpWbsxhosfsmjKa/gq71pndsd2sIoD5dJx4JmKizay
	9knAxv2gAHL7zE1rA4Kn1QxtSlH0WpRoEKOz4xdk3vPhEpQ1N69TSZS8wILJN+r3doPykl4RSEW
	679iZ/kSsZwhZ6p8FLZTncRu3GyKtrtY6Kypd0Z7d51iLV4k9otWlRZlFvqCnKdXBQvIRcz1CiE
	cvlVJvav1LCul2xto8IbXJjBGruTlSY9OxHj0uCQ/ilFppmxvREhSiVoNcOvgDsu0VK/g6Hj3Tc
	A0w1SVLCdmI07gN/IoDj4w
X-Received: by 2002:a17:90b:3d81:b0:3bb:7f33:58e3 with SMTP id 98e67ed59e1d1-3bb7f335a7bmr430014a91.40.1797773955878;
        Sun, 20 Dec 2026 05:39:15 -0800 (PST)
X-Received: by 2002:a17:90b:3d81:b0:3bb:7f33:58e3 with SMTP id 98e67ed59e1d1-3bb7f335a7bmr430003a91.40.1797773955415;
        Sun, 20 Dec 2026 05:39:15 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:15 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:21 +0530
Subject: [PATCH v2 10/15] drm/msm/dpu: program DP DSC compressed interface
 timing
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-10-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=5506;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=ktk5Kw9KwFezuEs7WCqzEQFq0J2qo6FWh9iOv+a20WY=;
 b=xMZud7/vt9idTAO/WXHpHAk/iTftkQeB5muXUW8oWvgSoYRP3fhV4ww6Bq87sEQwYBthuXz39
 X6NG5EZXeO8BNZ0Rc1tf+i1CBre4POOLeFm7M0mHq2Qv5Pks49fYcb6
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX5Q3INFj9DLZW
 LF83Hlub1RQAGEUwVmWZsPzoYsJQfGBrUFRRTjeDVT2hcNBlG96RVw247aZpt85H2EVE5nP8SDu
 zA7QGcPRThb0+H/3mC+hKkztFD7yZkI=
X-Proofpoint-GUID: H1VRHQptFVBRKtc4uBf8q6yTQDdEgWab
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX3kh1bFy2X2cE
 kbJ5HwPyU6bBBNTOO1aDLhwp8Dnv6O7h9/+Qh2WstwegV6urqzTffGSSeCZOC0DkqLWM2tEx0aY
 YDsrwDU0pEB+ryKZOiwb5noZxx415bIiq4XECeoaVPz0R02FCRzqltA/dnmh2PndbokTheAfN7B
 f6AII+1YpVWbYCexb2ojSolUem0/UN5IzQSsTpEM07S5RDLkF2DFFPt/6hVocVr1yqFtTYQG7Nk
 60cdWccCKI/3PDAf7Wh4spoi5LXYlGCbDHV1LdJkjVmPdhpLP3KEQvbvosfqcA7UI4C97AoYdUv
 DCY1tYvcU9StYxjYE7yx0CRtqdmc0QmxJEwFcdfMe+1bE7F4A1yKsB6gVuG3AxpSJFLgshYrsJg
 O8NvqjdVxeBuzH9VFoFe42m+fQCO8tk8tqQqPMHdlUg1v8KIH4t2dMhQMuAUEcxLHyRjBLt9MNa
 zbxxJ9TEAly5sKCnCXw==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b27da84 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=V02tk8DqIKndp1TTvKsA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: H1VRHQptFVBRKtc4uBf8q6yTQDdEgWab
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200040

Pass the selected compressed bytes per line and DTO tail clocks from the
encoder-owned DP configuration to the DPU interface timing block.

The values use different units. The data-valid window is derived from the
slice chunk size and count, then converted to interface clocks by the
wide-bus rule. The DTO tail is already in source wide-bus pixel clocks, so
add it to the width and back porch without byte conversion. Use the
adjusted width when calculating the horizontal total.

Enable DCE compression data-window programming for DP on supported DPU 7+
hardware. DP DSC has no border, so program the active-data window from the
same byte-derived value as the display-data window. This keeps both windows
consistent with the DP DTO count.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c          |  5 +++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h     |  1 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c | 12 +++++++++++-
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c          | 12 +++++++-----
 4 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
index 7d3893cf6cb7..0d1f9a982cba 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
@@ -659,6 +659,11 @@ struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc)
 	return NULL;
 }
 
+u32 dpu_encoder_get_dsc_extra_pclk(struct drm_encoder *drm_enc)
+{
+	return to_dpu_encoder_virt(drm_enc)->dp_dsc_extra_pclk;
+}
+
 void dpu_encoder_update_topology(struct drm_encoder *drm_enc,
 				 struct msm_display_topology *topology,
 				 struct drm_atomic_commit *state,
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
index 61b22d949454..845e456fed8f 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
@@ -314,6 +314,7 @@ unsigned int dpu_encoder_helper_get_cwb_mask(struct dpu_encoder_phys *phys_enc);
 unsigned int dpu_encoder_helper_get_dsc(struct dpu_encoder_phys *phys_enc);
 
 struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc);
+u32 dpu_encoder_get_dsc_extra_pclk(struct drm_encoder *drm_enc);
 
 u32 dpu_encoder_get_drm_fmt(struct dpu_encoder_phys *phys_enc);
 
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
index 2ac517db50fc..74518f8ff055 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_vid.c
@@ -122,6 +122,16 @@ static void drm_mode_to_intf_timing_params(
 		timing->hsync_pulse_width = timing->hsync_pulse_width >> 1;
 	}
 
+	if (phys_enc->hw_intf->cap->type == INTF_DP && timing->compression_en) {
+		struct drm_dsc_config *dsc = dpu_encoder_get_dsc_config(phys_enc->parent);
+		u32 extra_pclk = dpu_encoder_get_dsc_extra_pclk(phys_enc->parent);
+
+		/* The tail is in source wide-bus clocks, not compressed bytes. */
+		timing->width += extra_pclk;
+		timing->h_back_porch += extra_pclk;
+		timing->dce_bytes_per_line = dsc->slice_chunk_size * dsc->slice_count;
+	}
+
 	/*
 	 * for DSI, if compression is enabled, then divide the horizonal active
 	 * timing parameters by compression ratio. bits of 3 components(R/G/B)
@@ -143,7 +153,7 @@ static void drm_mode_to_intf_timing_params(
 
 static u32 get_horizontal_total(const struct dpu_hw_intf_timing_params *timing)
 {
-	u32 active = timing->xres;
+	u32 active = timing->width;
 	u32 inactive =
 	    timing->h_back_porch + timing->h_front_porch +
 	    timing->hsync_pulse_width;
diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
index ac82b69aedf6..d9b4f37c27dc 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_intf.c
@@ -185,10 +185,10 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 	 * For compressed stream, data validity window needs to be adjusted for
 	 * compression ratio and then further halved.
 	 *
-	 * For the compression mode in DP case, the p->width is already
-	 * adjusted in drm_mode_to_intf_timing_params().
+	 * DP horizontal timings are already in wide-bus clocks. Compressed
+	 * data still occupies only the byte-count window within that period.
 	 */
-	if (p->compression_en && !dp_intf) {
+	if (p->compression_en) {
 		if (p->wide_bus_en)
 			data_width = DIV_ROUND_UP(p->dce_bytes_per_line, 6);
 		else
@@ -197,8 +197,7 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 		data_width = p->width >> 1;
 	}
 
-	/* TODO: handle DSC+DP case, we only handle DSC+DSI case so far */
-	if (p->compression_en && !dp_intf &&
+	if (p->compression_en &&
 	    intf->mdss_ver->core_major_ver >= 7)
 		intf_cfg2 |= INTF_CFG2_DCE_DATA_COMPRESS;
 
@@ -219,6 +218,9 @@ static void dpu_hw_intf_setup_timing_engine(struct dpu_hw_intf *intf,
 
 		active_hctl = (active_h_end << 16) | active_h_start;
 		display_hctl = active_hctl;
+		/* DP DSC has no border; both data windows carry the DTO count. */
+		if (p->compression_en)
+			active_data_hctl = display_data_hctl;
 
 		intf_cfg |= INTF_CFG_ACTIVE_H_EN | INTF_CFG_ACTIVE_V_EN;
 	}

-- 
2.34.1

