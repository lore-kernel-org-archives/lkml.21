Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773934;
	b=ightWZFxw4YRpUxzglV/9/+Au/XtDNJ0xe5W3Pk6FbRMIUWDU+T3aV6/NRSGF3WVE6PF
	 fWErCOMeraiXQV9URSULaEkcuPLiqvjQwKfQH4OLIaP/nZvth6GXsbGOq8MszR+oqU2dc
	 i8CQTufmo8TNNaJQqqV9bNaSj/BCfMZ11iOrCOjQ4fuKfk8FUdc2DqzHi9WRZLIAJTdrZ
	 0XJFYLJgRJ37x+iPkZk56Quehn/a0NkzkJpS55n1BzjSuOoGklFOFRF3pXqK61PC3m1jI
	 0XVVYUpNoynCwQG2Mmsz0girVNinxVbwzIfTnjniqEb+8X02B6mTa0ta22354QE++YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773934;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+JfAezPwb/baBz9g9aHfhDhBlKmImRM35x0k9Vf9y0Q=;
	b=xGopd6xJaK6vF61Fl9EO5EQtwt3yr+fYhO58I+MXUiAgwRBf8vO0KMuAcf5piA9WR4KP
	 tUwKwRaF5UysUQTkwWQryxfNaDMIER4fNl26ZHIs2AwYoKgmjEasSdgfd6WcqEq0TiTsb
	 mrQbaQidqG2IxBoY3LhEd8OJdv/40k6H58nbuvTQyBLUbTq5cV4PWiscgrcYDPzuVDBOg
	 qtCN2Elu3c5O1kIyb+NhAh1GYLIDkJ5Gp0VVQU6dvd6tCHGO0SV/CWfx/jhXGpnC+oOyd
	 VRdtS7jJi9s6qIBWUBv2UeNweZZwz7q6sHQTK8GHjE/6GO490AGx0jjGbW/YVu372jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7reppZD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4GsSKO9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0AF606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F0AF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c7reppZD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i4GsSKO9
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9rukw156656
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+JfAezPwb/baBz9g9aHfhDhBlKmImRM35x0k9Vf9y0Q=; b=c7reppZDKRcrxxnJ
	Zk2PcU71pctXieOBYcT76+IrHhQKJGRfxLTER8zLWaEDpULaN9E9WYVqSRS3/DR7
	hGKGIaWiXGp4GShuqlGqQ3CMN0wv/KUP7rE3PcR0Az29D2Za7qM5qUINrDlfp3dR
	ROVLU6hDaYKKoE0r8OGk4pRSLKJDHaFdGE039qDyU5cIsQ5hqw+OojFjODITnUMQ
	hSc43gL5gfP+NNgFVJd/hsbCI1cVrvSpGD1M0GsAA/lA3rXJBparyCxT+yJ9Rjhv
	MsdB15UkRhI74ssnJQBIR/z4wYjq7JUt5ww+KQAaCnDq65WQEYaRcm6Gy4Qr4aEz
	HtClqA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hu7j2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:52 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce412136b8dso1036201a12.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:38:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773931; x=1798378731; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+JfAezPwb/baBz9g9aHfhDhBlKmImRM35x0k9Vf9y0Q=;
        b=i4GsSKO9lQq0QP45y+WvvCWWnJ132+CBzcmXYXDSZOa8Hl8H9aQ1J+/BTip8A/wFum
         ph6cvuwO3B+94iPSAScaXsz9sbFHN18edMgd3iI7HP8i8AI3h+4uQWJo9yCkzxZv9oXB
         qHOMdweGsw+A0NPNh2iKWnGvWSE79HNV/DHcQgGpzpjnMO0rYm1mDg2Me5vIi7hMKtoO
         xvxmj+08Yw1/+Ae3CD3Vdja5aUHu1IDHIMRABqBnYiprWo5bs4fDq4HoWpCZshgScVco
         Mz9tknSPJrwQjj88Mbe6ogNPnXcmEhihman+1E8f+q0ZcoIEeTWBwIOs9OmZvdV2+xVy
         nPIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773931; x=1798378731;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+JfAezPwb/baBz9g9aHfhDhBlKmImRM35x0k9Vf9y0Q=;
        b=jvV2ZZpPlsQWzJu8yeEkizMdt9fMgfFasM+coH6izt5+AY2N6K6IkJqaUu4UkSJmdc
         d5VPlLpIMfftHGI2hIbTRMkXTP4R+SnV/LtpvM2HEzklw7KiP53oBYG6iAGJEyewuC5D
         vNC/+wBCyREBjhxU2WdRXC1E7g8mMtjM9m+BB9YBuzGaIeiakGcpcZQ8Iwyb59v7YVt+
         RaDENZrkjndgTWOsrrSYPHI5C46/RJxTmenr2i19MExVZTOYuolUb2lXW8blVA5vLTPa
         iSaU3Tw7saRKP3ta6m49aK4Gvgy9YIW5brrjfKGwgJ090NkjaF9HUb2Rw176fPBjdZI0
         eTFA==
X-Forwarded-Encrypted: i=1; AL+hErHDa0I/KH8Z0fO4wdyAdEE3L87zHl+uRNt/m90INl06gW/vEDvh4GQ1V+QS6y1x5iqYJT7DM2CAF69/H1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uExZ8GjD5wR1DvGJnQb7rh9nM7BdBJRhH1/qEMdGG0CGStczo5z
	fKZxZLvqdtQB2VYSpo2YJ7210mfpycydf6ENwTz8rJPgfmLfIAdPM7mJ+WcQZ7/mR1Tgkneq1u+
	6V4nvx8ELJviV67lKRYIg5qtAwVJuVQJIjJWWSoCAHduvwdAy0wd2O1AnYbOvkOLJo2g=
X-Gm-Gg: AZFdTZctBMZA6ERjQONaEaxeo0/Jbx/m66aRR7pYqmiRnso1uk5D5+3f959b14ANZbM
	4yFbWPCZLTAG4c+kUASApd6JdXPC+2BCjjkSUknGuYOjMNAVAD8K6TTX9KWwaKKRD/UdhwjuXZ7
	Ap/itzVABp3zUb4V/sBm/PH8QotEX7MpOkOb4mUSeBImzzVCzxzUagGQqNCu4EZryVWbl0VftMu
	PIpF1K6lfA4mtx/35JxaOaEImawzylHZfXrYhs7zNbB8EeUAJRIptwCKIRwtHPa0nhf4tXJ9rna
	PNPQd572IOJcCtO7qujlr9+WM2kqpmA3cJVae0vogUnZV3eKFaC5QZ7UwHdw92CU+DxJa5CozPn
	TJdEroA9PoK3rs28BTS2djbK7nnBJ8e3Y1bojx8hpGLiH6I3MLQKrcy54GgCHHzMWCCnLp9jLQF
	mVOiMZt3tCuUwrW9kHdjX/
X-Received: by 2002:a17:90b:5805:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b9b4058d63mr2758433a91.29.1797773930864;
        Sun, 20 Dec 2026 05:38:50 -0800 (PST)
X-Received: by 2002:a17:90b:5805:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b9b4058d63mr2758413a91.29.1797773930304;
        Sun, 20 Dec 2026 05:38:50 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:38:49 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:16 +0530
Subject: [PATCH v2 05/15] drm/msm/dp: program the DSC PPS and data transfer
 offset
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-5-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=11916;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=6ifKUssOk4488rKnKuS/mU8Z6Pu/RCVzRtMQmWoi0wA=;
 b=dfr2GRLI0uEfbcvmznLvlRYVhj7FWRfmFz8YY0J/HoZW9ttrqFVIYhRcrnRyYAAoIG4MAdD23
 WEdqnbesiw7B5zQzio+xkwCNWs7iWCIeMjntgedymVpvps0lpGIKY8u
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-GUID: gH5tGb9gBABTE7CmRK0PACs24IC4t_-u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX7yN9CN5PIcGK
 UmtYOrHNcDzy83Qw2YINh+dF+3GP+JG+tKgTxa5ULzhEypgKJqYh7ty4qP9x4knsvd3UjEtufC7
 pFan1fIIMU8iOfcXuXq2+3+Gu+ZXxqs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX66eO0XYML4Wf
 Yq5CDQzyHCd5ocDElCgchqya+AEpcC0L5BsBWaHyTHXcc1tABbF9BLAy+fjF0SJExveemJWvrov
 7flrfep2VbkVtuH5sHLVikCwwKwMHNPmgajo69vPhStCNum+wPf0g8GgFCNoJXAQd6ZEXvOl1yA
 IQdZU9qVpVy8mGNm5KqCt6To6fFDyioHxwWu+rrBefG/Y7q9Eo3EFDVb4VeEB6nDfiV9fRDo2J0
 HJvL1iNC/ZJCI3MYFBDBVRHDaXCMOW/sgweQ7kwq4MTpHe7nCYhhp13Jqq1HQLa9A5+Cfb0sw8t
 agDBjXghiS719aBTcns2uZMo83VG15P0KC0E5oBCqCHJhIXtJK/aSzbJsmtQlNTRlnq8wDUZcmI
 ifbkkqNBVZ0eM1paDPT97JsiOB421/M2A5Q1TY8vqtGfK24iUNl2PKKrslWxPoxMlihJrMazQyr
 i7IsjDBdxkw1gGYawwg==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b27da6c cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=hFOM_8lWpOLbg10dqvwA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: gH5tGb9gBABTE7CmRK0PACs24IC4t_-u
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

DSC requires the DP controller to send a picture parameter set and pace
the compressed stream with the DSC data transfer offset.

Add helpers to pack and program the DSC PPS, configure the DSC DTO and
compression control registers from the checked display mode, and clear
the DTO/compression state when DSC is disabled. Route the DSC register
accesses through the selected stream register bank so the same helper can
be used for SST and MST streams.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 135 +++++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/msm/dp/dp_panel.h |   2 +-
 drivers/gpu/drm/msm/dp/dp_reg.h   |  23 +++++++
 drivers/gpu/drm/msm/dp/dp_utils.c |  28 ++++----
 drivers/gpu/drm/msm/dp/dp_utils.h |   1 +
 5 files changed, 174 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 883521229e76..56ceb09077f9 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -8,15 +8,25 @@
 #include "dp_utils.h"
 
 #include <drm/drm_connector.h>
+#include <drm/display/drm_dsc_helper.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_of.h>
 #include <drm/drm_print.h>
 
 #include <linux/io.h>
 #include <linux/types.h>
-#include <asm/byteorder.h>
+#include <linux/unaligned.h>
 
 #define DP_INTF_CONFIG_DATABUS_WIDEN     BIT(4)
+#define DP_COMPRESSION_EOL_BYTE_ALIGNMENT	3
+#define DP_PPS_REGISTER_BYTES			4
+#define DP_DSC_PPS_PAYLOAD_BYTES		88
+#define DP_DSC_PPS_PAYLOAD_REGS			(DP_DSC_PPS_PAYLOAD_BYTES / \
+						 DP_PPS_REGISTER_BYTES)
+#define DP_DSC_PPS_PARITY_BYTES			(((DP_DSC_PPS_PAYLOAD_REGS + \
+						   DP_PPS_REGISTER_BYTES - 1) / \
+						  DP_PPS_REGISTER_BYTES) * \
+						 DP_PPS_REGISTER_BYTES)
 
 struct msm_dp_panel_private {
 	struct device *dev;
@@ -37,8 +47,14 @@ u32 msm_dp_stream_reg(enum msm_dp_stream_id id, u32 reg)
 
 	if (id == DP_STREAM_0)
 		return reg;
+	if (is_s1 && reg >= REG_DP_COMPRESSION_MODE_CTRL &&
+	    reg < DP_PPS_PPS_0_3 + DP_DSC_PPS_PAYLOAD_BYTES)
+		return reg + REG_DP1_COMPRESSION_MODE_CTRL -
+			REG_DP_COMPRESSION_MODE_CTRL;
 
 	switch (reg) {
+	case MMSS_DP_FLUSH:
+		return is_s1 ? MMSS_DP1_FLUSH : reg;
 	case REG_DP_STATE_CTRL:
 		return is_s1 ? REG_DP_STATE_CTRL : REG_DP_MSTLINK_STATE_CTRL;
 	case REG_DP_CONFIGURATION_CTRL:
@@ -552,12 +568,125 @@ void msm_dp_panel_tpg_config(struct msm_dp_panel *msm_dp_panel, bool enable)
 	msm_dp_panel_tpg_enable(msm_dp_panel, &panel->msm_dp_panel.msm_dp_mode.drm_mode);
 }
 
-void msm_dp_panel_clear_dsc_dto(struct msm_dp_panel *msm_dp_panel)
+static void msm_dp_panel_write_dsc_pps(struct msm_dp_panel_private *panel,
+				       const struct msm_dp_display_mode *mode)
+{
+	struct drm_dsc_picture_parameter_set pps;
+	struct dp_sdp_header header;
+	u8 header_parity[DP_PPS_REGISTER_BYTES];
+	u8 parity[DP_DSC_PPS_PARITY_BYTES] = {};
+	unsigned int i;
+
+	drm_dsc_pps_payload_pack(&pps, &mode->dsc);
+	/* RGB uses PPS bytes 0..87; native 4:2:0/4:2:2 is not supported here. */
+	drm_dsc_dp_pps_header_init(&header);
+	for (i = 0; i < ARRAY_SIZE(header_parity); i++)
+		header_parity[i] = msm_dp_utils_calculate_parity(((u8 *)&header)[i]);
+	msm_dp_write_link(panel, DP_PPS_HB_0_3, get_unaligned_le32(&header));
+	msm_dp_write_link(panel, DP_PPS_PB_0_3, get_unaligned_le32(header_parity));
+	for (i = 0; i < DP_DSC_PPS_PAYLOAD_REGS; i++) {
+		u32 word = get_unaligned_le32((u8 *)&pps + i * DP_PPS_REGISTER_BYTES);
+
+		parity[i] = msm_dp_utils_calculate_parity32(word);
+		msm_dp_write_link(panel, DP_PPS_PPS_0_3 + i * DP_PPS_REGISTER_BYTES,
+				  word);
+	}
+	for (i = 0; i < ARRAY_SIZE(parity) / DP_PPS_REGISTER_BYTES; i++)
+		msm_dp_write_link(panel,
+				  DP_PPS_PB_4_7 + i * DP_PPS_REGISTER_BYTES,
+				  get_unaligned_le32(parity +
+						     i * DP_PPS_REGISTER_BYTES));
+}
+
+static bool msm_dp_panel_build_dsc_config(const struct msm_dp_display_mode *mode, bool mst,
+					  u32 *dto, u32 *compression)
+{
+	static const u8 mst_be_in_lane[] = { 8, 1, 1, 1, 2, 2, 2, 4, 4, 4, 8, 8 };
+	u32 eol_bytes, slice_count;
+	u8 be_in_lane;
+
+	switch (mode->dsc.slice_count) {
+	case 1:
+		slice_count = DP_COMPRESSION_SLICES_PER_LINE_1;
+		break;
+	case 2:
+		slice_count = DP_COMPRESSION_SLICES_PER_LINE_2;
+		break;
+	case 4:
+		slice_count = DP_COMPRESSION_SLICES_PER_LINE_4;
+		break;
+	default:
+		WARN_ON_ONCE(1);
+		return false;
+	}
+
+	eol_bytes = roundup(mode->dsc_bytes_per_line,
+			    DP_COMPRESSION_EOL_BYTE_ALIGNMENT) -
+		    mode->dsc_bytes_per_line;
+	if (WARN_ON_ONCE(!FIELD_FIT(DP_DSC_DTO_NUMERATOR, mode->dsc_dto_n) ||
+			 !FIELD_FIT(DP_DSC_DTO_DENOMINATOR, mode->dsc_dto_d) ||
+			 !FIELD_FIT(DP_COMPRESSION_BYTE_COUNT,
+				    mode->dsc.slice_chunk_size) ||
+			 !FIELD_FIT(DP_COMPRESSION_EOL_BYTES, eol_bytes)))
+		return false;
+
+	/* MST byte-enable rotates over a 12-byte VC payload group. */
+	be_in_lane = mst ? mst_be_in_lane[mode->dsc_bytes_per_line % 12] :
+		DP_COMPRESSION_BE_IN_LANE_SST;
+
+	*dto = DP_DSC_DTO_EN | DP_DSC_DTO_EN_WO_READY_FOR_VIDEO |
+		FIELD_PREP(DP_DSC_DTO_NUMERATOR, mode->dsc_dto_n) |
+		FIELD_PREP(DP_DSC_DTO_DENOMINATOR, mode->dsc_dto_d);
+	*compression = DP_COMPRESSION_EN |
+		FIELD_PREP(DP_COMPRESSION_SLICES_PER_LINE, slice_count) |
+		FIELD_PREP(DP_COMPRESSION_BYTE_COUNT,
+			   mode->dsc.slice_chunk_size) |
+		FIELD_PREP(DP_COMPRESSION_EOL_BYTES, eol_bytes) |
+		FIELD_PREP(DP_COMPRESSION_BE_IN_LANE, be_in_lane);
+
+	return true;
+}
+
+static void msm_dp_panel_disable_dsc(struct msm_dp_panel_private *panel)
+{
+	u32 flush = msm_dp_read_link(panel, MMSS_DP_FLUSH);
+
+	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO, 0);
+	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO_COUNT, 0);
+	msm_dp_write_link(panel, REG_DP_COMPRESSION_MODE_CTRL, 0);
+	msm_dp_write_link(panel, MMSS_DP_FLUSH, flush & ~DP_FLUSH_PPS);
+}
+
+void msm_dp_panel_config_dsc(struct msm_dp_panel *msm_dp_panel, bool enable, bool mst)
 {
 	struct msm_dp_panel_private *panel =
 		container_of(msm_dp_panel, struct msm_dp_panel_private, msm_dp_panel);
+	const struct msm_dp_display_mode *mode = &msm_dp_panel->msm_dp_mode;
+	u32 compression, dto, flush;
+
+	if (!enable) {
+		msm_dp_panel_disable_dsc(panel);
+		return;
+	}
+	if (WARN_ON_ONCE(msm_dp_panel->stream_id > DP_STREAM_1))
+		return;
+
+	if (WARN_ON_ONCE(!mode->dsc_enabled || !mode->dsc_pclk_per_line ||
+			 !mode->dsc.slice_count || !mode->dsc_dto_n ||
+			 !mode->dsc_dto_d) ||
+	    !msm_dp_panel_build_dsc_config(mode, mst, &dto, &compression))
+		return;
+
+	flush = msm_dp_read_link(panel, MMSS_DP_FLUSH);
+	msm_dp_panel_write_dsc_pps(panel, mode);
+
+	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO_COUNT, mode->dsc_pclk_per_line - 1);
+	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO, dto);
+	msm_dp_write_link(panel, REG_DP_COMPRESSION_MODE_CTRL, compression);
 
-	msm_dp_write_pn(panel, MMSS_DP_DSC_DTO, 0x0);
+	/* Repeat PPS each frame so a reconnected sink can recover. */
+	msm_dp_write_link(panel, MMSS_DP_FLUSH,
+			  (flush & ~DP_FLUSH_LAST_PPS) | DP_FLUSH_PPS);
 }
 
 static void msm_dp_panel_send_vsc_sdp(struct msm_dp_panel_private *panel, struct dp_sdp *vsc_sdp)
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index f26e989ced3a..b397fc26af80 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -84,7 +84,7 @@ void msm_dp_panel_handle_sink_request(struct msm_dp_panel *msm_dp_panel,
 				      const struct drm_edid *drm_edid);
 void msm_dp_panel_tpg_config(struct msm_dp_panel *msm_dp_panel, bool enable);
 
-void msm_dp_panel_clear_dsc_dto(struct msm_dp_panel *msm_dp_panel);
+void msm_dp_panel_config_dsc(struct msm_dp_panel *msm_dp_panel, bool enable, bool mst);
 
 void msm_dp_panel_enable_vsc_sdp(struct msm_dp_panel *msm_dp_panel, struct dp_sdp *vsc_sdp);
 void msm_dp_panel_disable_vsc_sdp(struct msm_dp_panel *msm_dp_panel);
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index a82261c7a19b..2e3403bb0d5d 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -242,6 +242,20 @@
 #define MMSS_DP_PSR_CRC_B			(0x00000158)
 
 #define REG_DP_COMPRESSION_MODE_CTRL		(0x00000180)
+#define DP_COMPRESSION_EN			BIT(0)
+#define DP_COMPRESSION_EOL_BYTES			GENMASK(4, 3)
+#define DP_COMPRESSION_SLICES_PER_LINE		GENMASK(6, 5)
+#define DP_COMPRESSION_SLICES_PER_LINE_1		0
+#define DP_COMPRESSION_SLICES_PER_LINE_2		1
+#define DP_COMPRESSION_SLICES_PER_LINE_4		3
+#define DP_COMPRESSION_BE_IN_LANE			GENMASK(13, 10)
+#define DP_COMPRESSION_BE_IN_LANE_SST		10
+#define DP_COMPRESSION_BYTE_COUNT			GENMASK(31, 16)
+#define DP_PPS_HB_0_3				(0x00000184)
+#define DP_PPS_PB_0_3				(0x00000188)
+#define DP_PPS_PB_4_7				(0x0000018c)
+#define DP_PPS_PPS_0_3				(0x000001a8)
+#define REG_DP1_COMPRESSION_MODE_CTRL		(0x00000560)
 
 #define MMSS_DP_AUDIO_CFG			(0x00000200)
 #define MMSS_DP_AUDIO_STATUS			(0x00000204)
@@ -320,6 +334,10 @@
 #define MMSS_DP_VSCEXT_7			(0x000002EC)
 #define MMSS_DP_VSCEXT_8			(0x000002F0)
 #define MMSS_DP_VSCEXT_9			(0x000002F4)
+#define MMSS_DP_FLUSH				(0x000002f8)
+#define MMSS_DP1_FLUSH				(0x000002fc)
+#define DP_FLUSH_PPS				BIT(0)
+#define DP_FLUSH_LAST_PPS				BIT(2)
 
 /* Stream 1 (DP1) registers, relative to link_base. */
 #define REG_DP1_CONFIGURATION_CTRL		(0x00000400)
@@ -377,6 +395,11 @@
 
 #define MMSS_DP_TPG_MAIN_CONTROL		(0x00000060)
 #define MMSS_DP_DSC_DTO				(0x0000007C)
+#define DP_DSC_DTO_EN				BIT(0)
+#define DP_DSC_DTO_EN_WO_READY_FOR_VIDEO		BIT(3)
+#define DP_DSC_DTO_NUMERATOR			GENMASK(14, 8)
+#define DP_DSC_DTO_DENOMINATOR			GENMASK(22, 16)
+#define MMSS_DP_DSC_DTO_COUNT			(0x00000084)
 #define DP_TPG_CHECKERED_RECT_PATTERN		(0x00000100)
 
 #define MMSS_DP_TPG_VIDEO_CONFIG		(0x00000064)
diff --git a/drivers/gpu/drm/msm/dp/dp_utils.c b/drivers/gpu/drm/msm/dp/dp_utils.c
index 4a5ebb0c33b8..e1ceb02d4edf 100644
--- a/drivers/gpu/drm/msm/dp/dp_utils.c
+++ b/drivers/gpu/drm/msm/dp/dp_utils.c
@@ -51,27 +51,33 @@ u8 msm_dp_utils_get_g1_value(u8 data)
 	return ret_data;
 }
 
-u8 msm_dp_utils_calculate_parity(u32 data)
+static u8 msm_dp_utils_calculate_parity_nibbles(u32 data, u8 nibbles)
 {
 	u8 x0 = 0;
 	u8 x1 = 0;
 	u8 ci = 0;
-	u8 iData = 0;
-	u8 i = 0;
-	u8 parity_byte;
-	u8 num_byte = (data & 0xFF00) > 0 ? 8 : 2;
-
-	for (i = 0; i < num_byte; i++) {
-		iData = (data >> i * 4) & 0xF;
+	u8 data_nibble;
+	u8 i;
 
-		ci = iData ^ x1;
+	for (i = 0; i < nibbles; i++) {
+		data_nibble = (data >> i * 4) & 0xf;
+		ci = data_nibble ^ x1;
 		x1 = x0 ^ msm_dp_utils_get_g1_value(ci);
 		x0 = msm_dp_utils_get_g0_value(ci);
 	}
 
-	parity_byte = x1 | (x0 << 4);
+	return x1 | (x0 << 4);
+}
 
-	return parity_byte;
+u8 msm_dp_utils_calculate_parity(u32 data)
+{
+	return msm_dp_utils_calculate_parity_nibbles(data, (data & 0xff00) ? 8 : 2);
+}
+
+u8 msm_dp_utils_calculate_parity32(u32 data)
+{
+	/* PPS payload words always contain four bytes, including zero bytes. */
+	return msm_dp_utils_calculate_parity_nibbles(data, 8);
 }
 
 void msm_dp_utils_pack_sdp_header(struct dp_sdp_header *sdp_header, u32 header_buff[2])
diff --git a/drivers/gpu/drm/msm/dp/dp_utils.h b/drivers/gpu/drm/msm/dp/dp_utils.h
index 2e4f98a863c4..0ae71a5fd45a 100644
--- a/drivers/gpu/drm/msm/dp/dp_utils.h
+++ b/drivers/gpu/drm/msm/dp/dp_utils.h
@@ -31,6 +31,7 @@
 u8 msm_dp_utils_get_g0_value(u8 data);
 u8 msm_dp_utils_get_g1_value(u8 data);
 u8 msm_dp_utils_calculate_parity(u32 data);
+u8 msm_dp_utils_calculate_parity32(u32 data);
 void msm_dp_utils_pack_sdp_header(struct dp_sdp_header *sdp_header, u32 header_buff[2]);
 
 #endif /* _DP_UTILS_H_ */

-- 
2.34.1

