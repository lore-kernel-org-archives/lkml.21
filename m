Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773963;
	b=2vP4BHMGZyubEDjmSDGGXBO0V4LG1dLQW1osbltdLv9/p82vNgSAhwNDgyXqJTLPRE7A
	 B3/0Ep/GZitHZfANyPCyEPsHEOz1eOH+HwIFC4ZpBFpv9VLiUIoCbp6Cxnz72cf9vSf0G
	 e0VvpUhHissedEIcoRn+KOlPWCYyyYYcdowBRPyWpUZ0GjJp5bRom4301QLeZhCIEUyJO
	 vhpMumXshTarrH3Op2Dgk4NLcs1XbhLufBkIbYT3sKAOywxSgUBAQxtJWEp7RB/QtPAKL
	 Mm6ragEgIFpai64fTwS7TXGu2BUF7XnkiIW/SL/8+ywat31DIMV2l0pVIQCWu53fWVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773963;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w50yIkAz3JSWhIl7KCAWVBlOhjBZ8LA11Xa2CN1uNlY=;
	b=PNqSjVfheP/2S3elScpEgjjiTlyLRWxFlwDrnDErjUkQyNKW7HQ1k5ISbUJkNAlmoNEW
	 LnN1dcHnVDNGLtZJbopFFYSBYyPTkYHttj8q0FOZmWg2M2vQP3N3UGj+avz02YzCqikaZ
	 OwbBN1Id+ijw/7uwZJQn391APtocrM/9wL+v6/OhNLTemkNMBYTmtCkCEd7uIkdsTGzUN
	 rE9x8qWyzUOGeua9jsLMUVqdAABLvXdXYYrw1Ww+JzKwh1tmmimauIoiCbAO65rfKdM3h
	 PMdO8W6ss7kyKwG7vtHH4++vdtdc9hRzsrp9cEij3Dq7KIDqZPNCCgNV7Il1RNN+2ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p8+ADOIp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ZDEYkj/5";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AB1606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43AB1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p8+ADOIp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDEYkj/5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pM682784701
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w50yIkAz3JSWhIl7KCAWVBlOhjBZ8LA11Xa2CN1uNlY=; b=p8+ADOIpWzVzJ7KK
	FQbhSQcc6dGuVCnMjSz2tPoMQzBrk8M1MSru0GxNSSftjGIgwpZTBzL0ula0UKJP
	hsNKO4arvzweGFfljmya14aHbb4bJFEiZ4WuZL3TuN3oO9CQmAbJhcYZfuS8CPKV
	vPTvgOq8vqfZ/o20W8PBtWaFbREnm14zDriSbkASmGhUzFNNculze2tU8nzn2PH1
	+Xa/l+er1Et7ej6Sy6QF6/5kEy7/ku/6fkMkMNtubMvKTXT19Mqkq/ckt8mziGRl
	8RbVSu01LTtGKKb1vY3zGyzfF1RW8+AXfkl9zDOFtOllkZ+ma1HffXYeiBwqf6bJ
	r5nI4Q==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8k2gc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:22 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso1323996a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:39:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773961; x=1798378761; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w50yIkAz3JSWhIl7KCAWVBlOhjBZ8LA11Xa2CN1uNlY=;
        b=ZDEYkj/5N7lU+J9mTegvYsuRHIGiIPQ3VQ3RgVOTu+NQttRPYGPpIQ4T4FJrvvz3Q1
         sxY2IS4T0CG63MrOMfIBCNJ/CDQ4jcsATAoWTdENJk7qkTz6UfAx+AiORtMRUXVQ6f3Z
         pYFd3j0zlEn0Aadm4Ou5YD7Wl4L0RA89B0FFzX0fIKLtHdJlZndOWVsVf/wOZCjwZe9S
         lI3SwR/Uk9kE91/afDa5Ce6vzxvE167+eFzrqK7c36yqTFGMI4B0fQhDY8Ttzvz5XwSr
         bgo/UAmS0tNi/aSNCwBwYSgcUqvWA29nS3D2QroENNVKTMbL/oxUMSiC2gAtf7YVynZt
         6yxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773961; x=1798378761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w50yIkAz3JSWhIl7KCAWVBlOhjBZ8LA11Xa2CN1uNlY=;
        b=vKfZk4fdbmFR0vclIL15Vr2TWnhGAn+cDFosKvM5HgmjHmyBkd08p2E33QCKfM1U6Z
         KiWYzulraZiTacnFFq4vRyem0hLWDxs+ExxNauRqHkw8Y9TZoW5CFC6eCVPkSB7MTfbK
         PUiXwRj5+QDu5B04KxOAGB1z8RgUStYkPga1LVkjfxaFAwW7ClO/vgbI7Y9zMiOZduSW
         ZNVCgf5/0LFlqtrH8scgntNOaJCLI6kwSUekeWeJV3tCA6vo/YRgKIKK919VI6+IYlte
         lUD60GVxFnbwQZNQ96ECBvHbrNp5riQKMnEcS9/YWiHM1jQw0mt6LwCXrTfersazfc6L
         IOlw==
X-Forwarded-Encrypted: i=1; AL+hErGWjSxjf+o0AK5NE+uXaktnMthmgBmyyuWAoBVarbCI6P/ELRERWg7v93XcLU3HR/JAiN5b43mJ+lfY/pg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGU5tHhDVoy3tVMuhgCn/T9V3zb7eWtrw/FNLx6SLwi023KFYFD
	7xxjx/LdzdXJV+w/cLjgVfkA++3AwMa2UOccp0GFgXKzbNHU/vNJyytCwvhH+AEIaD+386jXAyO
	WV9Wns2p89ozH4dkqeU6wAAkL20zYLQVLad42cWSb4qARX/hbhEtl0BUAr6Bt8N5pRZA=
X-Gm-Gg: AZFdTZd+xLyn184bob3T3edQVYaOCv1ANO3W3qzkoOY2jpnD8nZ+56dzszPiShw2VQc
	ohxdCjr2p7ZxPGwH39L6whqOIby4BGny5Nf8E5DcqFXjBT1opV+XuwybAbsa2SjZJYfJ7mTtIE1
	H4a9B5lgOw5peO4F+WKTmFaIKgRThtu15XOrtOIg0GQkv4Hb1DoUdOrSgGYeSxEb5M9RxTt7f2F
	/17Oz+3FT07De1QUooxD/JNx6K9jewIVsqP+LCHutC0A2Zp9W+eCfCo04qGFcFStDKcYRmoY6wy
	qVpXvkcdV/+xqccvTbhtuYOQSh9OV3i2r536ysKBMwE/OmYT7ZgcRfCf5P/fDksP9vwFXzl4bHx
	IxNnuOoWClmri/so0Y1vClZqzNd9Yyydx+LIkhpzo6yGog6tD31fWT89Rj2L1xhufxMcBq05Abz
	S3NKD/WU6FgEUIJU+ukSs+
X-Received: by 2002:a17:90b:3b91:b0:3b0:9310:b255 with SMTP id 98e67ed59e1d1-3b9b421ca12mr2649212a91.36.1797773961054;
        Sun, 20 Dec 2026 05:39:21 -0800 (PST)
X-Received: by 2002:a17:90b:3b91:b0:3b0:9310:b255 with SMTP id 98e67ed59e1d1-3b9b421ca12mr2649194a91.36.1797773960433;
        Sun, 20 Dec 2026 05:39:20 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:20 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:22 +0530
Subject: [PATCH v2 11/15] drm/msm/dp: sequence FEC and DSC with stream
 startup and teardown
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-11-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=14602;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=bN4501kJBCQqRATSWKAg7flci8Yda2cAFQduCaVDUWs=;
 b=y2w6bjmOvgGxVsKFd6PIToGfLn8K5ZLEa0qfOBxa8iDpm4juy0v26b3l/sAa+QjWaPBK/cYOf
 SE50L92Vh8IAPqpjl6wsXY9KnhK2xVO+kWw9zZq8FT/T3hMdmWrRz7I
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-ORIG-GUID: vQQoKhND6iuM347dw_A7qQRVxJqEA4Cp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXxeRV6QeRWM9D
 U9erwOSU9ziOhiWjQ323wNrrJvgtWPmGaIWu/USczasRmKgBdS4bUPw7R39jDoR9vdSwCVxDc11
 KxBabLfXW/3L2zbyR/ihWO22TCPuiMo=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b27da8a cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=CySUubjk-8vkoNEj0HIA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: vQQoKhND6iuM347dw_A7qQRVxJqEA4Cp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX4qnhZF3r9ygV
 BjFUnh+vR0cAZTd9uixBfzOWwqzxAJ/GT4qSEGO92mIESMZgQnB2a83T00H7jihHIFzQNf7t2Ws
 9nU6aPMxScIOFtFmFheC3kRT9bsqXLuhrcALEyIe/lzL1B0dXuO4L1AyYCiJiJQUfEhMOBnTbsM
 JrWtO2rpUFDjG/wJfnrPFfBR4Q4UD5dhN9G3knMd3X2fakBdtXqdEQZxhd/0UkkfoRIkzh0N8mt
 yDY5eJKOsFXJ697hi+Smdlh360vGbLcdgzlpg5+v7G9Tz6AzZPTvIKZXmM9R/S8CN+cnortBh8m
 30+sFB/0bZlc6S+XXXHZlub9U27Nb8WM/VnOspAODeAVUIfyK9Qud6QV9SZR4bTPvvqKchsWYpg
 BNNbmsAAHOUzWg0HW6wyuBCiIZKif+NqGcKOEcZXqRLxMOEpE0mduBxAmD2W+8W3oxXT0GF5bwe
 LUaTNiGJNeS8RXXlRoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

A compressed DP stream requires FEC readiness before link training, source
FEC after video starts, and sink decompression only after the sink detects
FEC. The current stream path instead clears source DSC programming and
never performs the FEC sequence, so a checked DSC mode cannot reach the
sink.

Advertise sink FEC readiness before training. Program the source PPS, DTO
and compressed transport depth before calculating transfer units, then
start source FEC after SEND_VIDEO and any MST payload update before
waiting for READY_FOR_VIDEO. The compressed path cannot depend on that
indication,
because its DTO is configured to operate without it. Poll for sink FEC
detection and enable sink decompression only after it succeeds.

Track FEC readiness and enablement separately. FEC belongs to the shared
physical link in MST mode, so keep it active while payload streams come
and go and stop it only during main-link teardown. Account for the MST FEC
payload fraction in rate-governor calculations.

Recheck the committed DSC mode against the trained link parameters to catch
rate or lane fallback. Propagate retraining and stream-start failures, and
tear down source and sink DSC/FEC state on failures, link maintenance,
disable and unplug.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 174 +++++++++++++++++++++++++++++++++---
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |   2 +
 drivers/gpu/drm/msm/dp/dp_display.c |   5 ++
 drivers/gpu/drm/msm/dp/dp_display.h |   1 +
 drivers/gpu/drm/msm/dp/dp_reg.h     |   2 +
 5 files changed, 173 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index de0aabdda68b..e8b563e66668 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -122,6 +122,8 @@ struct msm_dp_vc_tu_mapping_table {
 };
 
 struct msm_dp_ctrl_private {
+	bool fec_ready;
+	bool fec_enabled;
 	struct msm_dp_ctrl msm_dp_ctrl;
 	struct drm_device *drm_dev;
 	struct device *dev;
@@ -631,6 +633,8 @@ static void msm_dp_ctrl_config_ctrl_streams(struct msm_dp_ctrl_private *ctrl,
 
 	tbd = msm_dp_link_get_test_bits_depth(ctrl->link,
 					      msm_dp_panel->msm_dp_mode.bpp);
+	if (msm_dp_panel->msm_dp_mode.dsc_enabled)
+		tbd = DP_TEST_BIT_DEPTH_8 >> DP_TEST_BIT_DEPTH_SHIFT;
 
 	config |= tbd << DP_CONFIGURATION_CTRL_BPC_SHIFT;
 
@@ -1954,6 +1958,88 @@ static int msm_dp_ctrl_link_train(struct msm_dp_ctrl_private *ctrl,
 	return ret;
 }
 
+static void msm_dp_ctrl_stop_fec(struct msm_dp_ctrl_private *ctrl)
+{
+	u32 value;
+
+	value = msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
+	if (value & DP_MAINLINK_CTRL_FEC_ENABLE) {
+		value &= ~DP_MAINLINK_CTRL_FEC_ENABLE;
+		msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, value);
+		msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
+		usleep_range(1000, 1100);
+	}
+
+	value &= ~DP_MAINLINK_CTRL_FEC_SEQ_MODE;
+	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, value);
+	if (ctrl->fec_ready)
+		drm_dp_dpcd_write_byte(ctrl->aux, DP_FEC_CONFIGURATION, 0);
+
+	ctrl->fec_ready = false;
+	ctrl->fec_enabled = false;
+}
+
+void msm_dp_ctrl_stop_dsc(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel)
+{
+	struct msm_dp_ctrl_private *ctrl =
+		container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+
+	if (panel->msm_dp_mode.dsc_enabled)
+		msm_dp_panel_config_dsc(panel, false, ctrl->mst_mode);
+
+	/* MST owns per-port decompression and keeps FEC until link teardown. */
+	if (msm_dp_ctrl->mst_fec ||
+	    (!ctrl->fec_ready && !panel->msm_dp_mode.dsc_enabled))
+		return;
+
+	drm_dp_dpcd_write_byte(ctrl->aux, DP_DSC_ENABLE, 0);
+	msm_dp_ctrl_stop_fec(ctrl);
+}
+
+static int msm_dp_ctrl_start_fec(struct msm_dp_ctrl_private *ctrl,
+				 struct msm_dp_panel *panel)
+{
+	u32 value;
+	u8 status = 0;
+	int ret, i;
+
+	if ((!panel->msm_dp_mode.dsc_enabled && !ctrl->msm_dp_ctrl.mst_fec) ||
+	    ctrl->fec_enabled)
+		return 0;
+
+	ret = drm_dp_dpcd_write_byte(ctrl->aux, DP_FEC_STATUS,
+				     DP_FEC_DECODE_EN_DETECTED |
+				     DP_FEC_DECODE_DIS_DETECTED);
+	if (ret < 0)
+		return ret;
+
+	value = msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
+	value |= DP_MAINLINK_CTRL_FEC_ENABLE | DP_MAINLINK_CTRL_FEC_SEQ_MODE;
+
+	/* Retry after a possible collision between FEC enable and video blanking. */
+	for (i = 0; i < 3; i++) {
+		msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, value);
+		usleep_range(900, 1000);
+		ret = drm_dp_dpcd_read_byte(ctrl->aux, DP_FEC_STATUS, &status);
+		if (ret < 0)
+			return ret;
+		if (!(status & DP_FEC_DECODE_EN_DETECTED))
+			continue;
+
+		ctrl->fec_enabled = true;
+		if (ctrl->msm_dp_ctrl.mst_fec)
+			return 0;
+
+		ret = drm_dp_dpcd_write_byte(ctrl->aux, DP_DSC_ENABLE,
+					     DP_DECOMPRESSION_EN);
+		if (ret < 0)
+			return ret;
+		return 0;
+	}
+
+	return -ETIMEDOUT;
+}
+
 static int msm_dp_ctrl_setup_main_link(struct msm_dp_ctrl_private *ctrl,
 			struct msm_dp_panel *panel,
 			int *training_step)
@@ -1966,6 +2052,15 @@ static int msm_dp_ctrl_setup_main_link(struct msm_dp_ctrl_private *ctrl,
 	if (ctrl->link->sink_request & DP_TEST_LINK_PHY_TEST_PATTERN)
 		return ret;
 
+	if (panel->msm_dp_mode.dsc_enabled || ctrl->msm_dp_ctrl.mst_fec) {
+		ret = drm_dp_dpcd_write_byte(ctrl->aux, DP_FEC_CONFIGURATION,
+					     DP_FEC_READY);
+		if (ret < 0)
+			return ret;
+		ctrl->fec_ready = true;
+		ctrl->fec_enabled = false;
+	}
+
 	/*
 	 * As part of previous calls, DP controller state might have
 	 * transitioned to PUSH_IDLE. In order to start transmitting
@@ -2263,6 +2358,8 @@ static int msm_dp_ctrl_deinitialize_mainlink(struct msm_dp_ctrl_private *ctrl,
 
 	phy = ctrl->phy;
 
+	msm_dp_ctrl_stop_dsc(&ctrl->msm_dp_ctrl, panel);
+	msm_dp_ctrl_stop_fec(ctrl);
 	msm_dp_ctrl_mainlink_disable(ctrl);
 
 	msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
@@ -2295,10 +2392,29 @@ static int msm_dp_ctrl_link_maintenance(struct msm_dp_ctrl_private *ctrl,
 
 	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
 
+	if (panel->msm_dp_mode.dsc_enabled &&
+	    !msm_dp_dsc_fits_link(&panel->msm_dp_mode,
+				  ctrl->link->link_params.rate,
+				  ctrl->link->link_params.num_lanes)) {
+		ret = -ENOSPC;
+		goto end;
+	}
+
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
+	if (panel->msm_dp_mode.dsc_enabled || ctrl->msm_dp_ctrl.mst_fec) {
+		ret = msm_dp_ctrl_start_fec(ctrl, panel);
+		if (ret)
+			goto end;
+	}
+
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
 end:
+	if (ret && panel->msm_dp_mode.dsc_enabled) {
+		msm_dp_ctrl_push_idle(&ctrl->msm_dp_ctrl);
+		msm_dp_ctrl_stop_dsc(&ctrl->msm_dp_ctrl, panel);
+		drm_connector_set_link_status_property(panel->connector, DRM_MODE_LINK_STATUS_BAD);
+	}
 	return ret;
 }
 
@@ -2812,7 +2928,7 @@ static void msm_dp_ctrl_mst_calculate_rg(struct msm_dp_ctrl_private *ctrl,
 	u64 pclk = panel->msm_dp_mode.drm_mode.clock;
 	u64 lclk = 0;
 	u64 lanes = ctrl->link->link_params.num_lanes;
-	u64 bpp = panel->msm_dp_mode.bpp;
+	u64 bpp = msm_dp_mode_bpp_x16(&panel->msm_dp_mode, lanes);
 	u64 pbn = slots[panel->stream_id].pbn;
 	u64 numerator, denominator, temp, temp1, scaled_target_sc;
 	u32 x_int = 0, y_frac_enum = 0;
@@ -2821,8 +2937,12 @@ static void msm_dp_ctrl_mst_calculate_rg(struct msm_dp_ctrl_private *ctrl,
 	lclk = ctrl->link->link_params.rate;
 
 	/* min_slot_cnt */
-	numerator = pclk * bpp * 64 * 1000;
-	denominator = lclk * lanes * 8 * 1000;
+	numerator = pclk * bpp * 64;
+	denominator = lclk * lanes * 8 * 16;
+	if (ctrl->msm_dp_ctrl.mst_fec) {
+		numerator *= MSM_DP_MST_FEC_PAYLOAD_DEN;
+		denominator *= MSM_DP_MST_FEC_PAYLOAD_NUM;
+	}
 	min_slot_cnt = drm_fixp_from_fraction(numerator, denominator);
 
 	/* max_slot_cnt */
@@ -2908,8 +3028,11 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 		}
 	}
 
-	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl))
-		msm_dp_ctrl_link_retrain(ctrl, panel);
+	if (force_link_train || !msm_dp_ctrl_channel_eq_ok(ctrl)) {
+		ret = msm_dp_ctrl_link_retrain(ctrl, panel);
+		if (ret)
+			return ret;
+	}
 
 	/* stop txing train pattern to end link training */
 	msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
@@ -2931,6 +3054,21 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 
 	ctrl->mst_mode = mst_active;
+	if (mst_active && (panel->link_info.rate != ctrl->link->link_params.rate ||
+			   panel->link_info.num_lanes != ctrl->link->link_params.num_lanes)) {
+		drm_err(ctrl->drm_dev, "MST link changed after bandwidth allocation\n");
+		ret = -ENOSPC;
+		goto stop_dsc;
+	}
+
+	if (panel->msm_dp_mode.dsc_enabled &&
+	    (!msm_dp_ctrl->wide_bus_en ||
+	     !msm_dp_dsc_fits_link(&panel->msm_dp_mode,
+				   ctrl->link->link_params.rate,
+				   ctrl->link->link_params.num_lanes))) {
+		ret = -ENOSPC;
+		goto stop_dsc;
+	}
 
 	pixel_rate = panel->msm_dp_mode.drm_mode.clock;
 
@@ -2941,7 +3079,7 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	ret = msm_dp_ctrl_on_pixel_clk(ctrl, pixel_rate, panel->stream_id);
 	if (ret)
-		return ret;
+		goto stop_dsc;
 
 	/*
 	 * Set up transfer unit values and set controller state to send
@@ -2959,7 +3097,7 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 	msm_dp_ctrl_config_msa(ctrl, panel,
 		ctrl->link->link_params.rate);
 
-	msm_dp_panel_clear_dsc_dto(panel);
+	msm_dp_panel_config_dsc(panel, panel->msm_dp_mode.dsc_enabled, mst_active);
 
 	if (!ctrl->mst_mode)
 		msm_dp_ctrl_setup_tr_unit(ctrl, panel);
@@ -2970,21 +3108,33 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	ret = msm_dp_ctrl_mst_send_act(msm_dp_ctrl, panel);
 	if (ret)
-		goto err_pclk;
+		goto stop_stream;
+
+	if (panel->msm_dp_mode.dsc_enabled || msm_dp_ctrl->mst_fec) {
+		ret = msm_dp_ctrl_start_fec(ctrl, panel);
+		if (ret)
+			goto stop_stream;
+	}
 
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
 	if (ret)
-		goto err_pclk;
+		goto stop_stream;
 
 	mainlink_ready = msm_dp_ctrl_mainlink_ready(ctrl);
 	drm_dbg_dp(ctrl->drm_dev,
 		"mainlink %s\n", mainlink_ready ? "READY" : "NOT READY");
 
-	return ret;
+	return 0;
 
-err_pclk:
+stop_stream:
+	msm_dp_ctrl_push_vcpf(msm_dp_ctrl, panel);
+	msm_dp_ctrl_stop_dsc(msm_dp_ctrl, panel);
 	msm_dp_ctrl_off_pixel_clk(msm_dp_ctrl, panel->stream_id);
 	return ret;
+
+stop_dsc:
+	msm_dp_ctrl_stop_dsc(msm_dp_ctrl, panel);
+	return ret;
 }
 
 void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl)
@@ -3009,6 +3159,8 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 	phy = ctrl->phy;
 
+	msm_dp_ctrl_stop_dsc(msm_dp_ctrl, panel);
+	msm_dp_ctrl_stop_fec(ctrl);
 	msm_dp_ctrl_mainlink_disable(ctrl);
 	msm_dp_ctrl_mst_config(ctrl, false);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 8db5f714519d..a4d06fcc9506 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -12,6 +12,7 @@
 
 struct msm_dp_ctrl {
 	bool wide_bus_en;
+	bool mst_fec;
 };
 
 struct phy;
@@ -26,6 +27,7 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			  struct msm_dp_panel *panel);
 void msm_dp_ctrl_off_pixel_clk(struct msm_dp_ctrl *msm_dp_ctrl, enum msm_dp_stream_id stream_id);
+void msm_dp_ctrl_stop_dsc(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel);
 void msm_dp_ctrl_push_idle(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_push_vcpf(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel);
 irqreturn_t msm_dp_ctrl_isr(struct msm_dp_ctrl *msm_dp_ctrl,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 98c5d0b36400..e88972d5c213 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -747,6 +747,7 @@ int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 		return -ENOTCONN;
 
 	/* Serialized by modeset lock or mst_lock. */
+	dp->ctrl->mst_fec = msm_dp_display->mst_active && msm_dp_display->mst_fec;
 	if (msm_dp_display->link_ready)
 		return 0;
 
@@ -854,6 +855,7 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 	msm_dp_display->active_stream_mask &= ~BIT(msm_dp_panel->stream_id);
 
 	msm_dp_panel_disable_vsc_sdp(msm_dp_panel);
+	msm_dp_ctrl_stop_dsc(dp->ctrl, msm_dp_panel);
 
 	msm_dp_ctrl_off_pixel_clk(dp->ctrl, msm_dp_panel->stream_id);
 
@@ -1937,6 +1939,7 @@ int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 {
 	int rc;
 	struct msm_dp_display_private *dp;
+	struct drm_connector *connector = msm_dp_panel->connector;
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
@@ -1946,6 +1949,8 @@ int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 	rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
 	if (rc) {
 		DRM_ERROR("DP display enable failed, rc=%d\n", rc);
+		drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_BAD);
+		msm_dp_display_unprepare(msm_dp_display);
 		return rc;
 	}
 
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index d086a0010e06..b3b1a47de2e7 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -21,6 +21,7 @@ struct msm_dp {
 	bool audio_enabled;
 	u32 active_stream_mask;
 	bool mst_active;
+	bool mst_fec;
 	bool link_ready;
 	unsigned int connector_type;
 	bool is_edp;
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 2e3403bb0d5d..ba8afc1017b4 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -139,6 +139,8 @@
 #define DP_MAINLINK_FB_BOUNDARY_SEL		(0x02000000)
 #define DP_MAINLINK_CTRL_ECF_MODE		BIT(26)
 #define DP_MAINLINK_CTRL_MST_ACTIVE		BIT(8)
+#define DP_MAINLINK_CTRL_FEC_ENABLE		BIT(12)
+#define DP_MAINLINK_CTRL_FEC_SEQ_MODE		BIT(22)
 #define DP_MAINLINK_CTRL_MST_EN			(DP_MAINLINK_CTRL_ECF_MODE | \
 						DP_MAINLINK_CTRL_MST_ACTIVE)
 

-- 
2.34.1

