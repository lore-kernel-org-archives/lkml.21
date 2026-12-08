Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727970;
	b=zL13ULtyzKvPcFU0dqL9KkmDNa2lYNMxgWLVqSt5MTvg/uO1jpsZNYq99C0iYOSLYkeh
	 fKzfKtxxLiuRX8XLMlIm1vBtmkM+ZfWwb/SEhI342g9r/49h8/oaeESeMJkqUi9ygYsEf
	 iD9xhUMSyWgFy8aBsQnDwTRSXT8ZAldtal1dtIMlsg8327VC398UtdBZiR2AzGhDrvuPz
	 mXFrYK7woPerLeGHmJ7gBvQxLam+UkcCxBE5SvXsr4STLiQdN1qiFbll9DGrESmeslFPT
	 qpKFCufeGw+f1sRRfwA1XjKUrOR6yvzlQ59t+dXMrOa1rBckjGtKKm1Lm1v6lPmlYFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727970;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4mTvcZOuReSB/e48V7CkVa334bL2qVjYBaxhQXnFiZ0=;
	b=4Nm9+rpFq9Q9fx6yg43vVyPaReUrLiembF+XFks1IpqTBELOoPY6iWqWofnc6Cl85ts0
	 rzKFL+yn5uxvHbuYcNJT2zDwa/C6It/fHmeZ8lHcyU4KGj0thmqnNQT4O03R7n74v7i2Y
	 LNDe+GKXJD7BvQcq2aYhFlYK7kEpfqEHHcGIAbLOlBr5hinjmYe5fC7DQI9x2wasTzxYO
	 1jg/QDAm7sXTCNGg7gyAESZYWkFzkW7OhyLAp0hdXObHpWRKHfHgGYPPiqCpWNz7FPPds
	 f+sJPB24uPNYVud0eKC4Pk33VasHyJ8CEkWZgUf8BJGvhhPhCI5eGHyOHhfua/zVguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DIHsZeZC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmnSjr0x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631D7606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 631D7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DIHsZeZC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmnSjr0x
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88GcKU135896
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:06:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4mTvcZOuReSB/e48V7CkVa334bL2qVjYBaxhQXnFiZ0=; b=DIHsZeZCaq6k/ueg
	gz0GRzEWbcq3kQ1zTUKuPKxqPlS7hemk7q70rXZv7+ciy0ObaT8Tn9I2U2pxRdn0
	vafVKFwPCnnQ36PAKH5s0QYH6UwIjXfH0XktDG32bhQNGcc1nQCroIySPTp+rb+F
	/T2XvK2bkPra2lHJGhZPWTgdHsFcwYnbGkw10ksAQwjC5qW68pGL6vejsVDt28nD
	YBBwucBUc7F+yVthDrMUzA6pyPPxYYdiYObtLyOOwzmCV24j/R9DxZnDV2LLyj1i
	Kt1+3lHyLaYxJqCpqSllYMva0xrOHcMWkSE1AdxXkOXxcfPYYYE1msU6yXkcQJr9
	SR2iHw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890k06-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:06:09 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a7d3639f5so701342985a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727969; x=1797332769; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4mTvcZOuReSB/e48V7CkVa334bL2qVjYBaxhQXnFiZ0=;
        b=WmnSjr0xYJajMI6xYu0Oob+owsdbCCnsI2h2sNwzSVmdlcNDM6aNbbFSQ9qam0drWS
         NrYSRNHvF9EUKTNpY9lAKa6OYIbqoNJ6l+IY+0VZkEXhBAU5alj7KpblyBTD1hbHygQm
         LVPOEb7QmrXZPWAD5gBjDx/NweS7EIY/tS/Gb5EpuLOKBvt9FPUxUBGbspEI/aWgxLfr
         f6qSFzyC3stwUjToxVEpF8eJ2JBio8dJd2iobnDD8WKNoUfLdbYmScQ/EIPEqqZDeF7Y
         0HOcyokIxQLPvuR2p+BOyxGMQfBmqMCN7MvjeFpEbp7yUowAr8rgL06p1G/3i6FD2tY+
         IJVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727969; x=1797332769;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4mTvcZOuReSB/e48V7CkVa334bL2qVjYBaxhQXnFiZ0=;
        b=1+vNb6QUPblDn1QEEgkZaV0WFYD1DT5ORG8yQaHKQsZ90RYCaw+RY4nlGqm680Of6z
         pozM3cqIgYuMZ21Q7eP3zCOyMtMitPa0FmiuGWHYiQiF9FR7DbRrzIawGVCv7cMyG2Tt
         P+R5UucI+Mi/fgtGqd+9q4XocTmEYgGFGYQGsfmPDIokp4WD9uOx5b7an3Ztcad+/uXm
         2vLww0f47Qt7x187BB4iNxLfiV2o1P8qCuxvytGKJxBYNIMQwPgE4gxm4IdUDdafVJsK
         ycRCMiydqsBHydRab5zNB8S1kuIZmhT90ODDRjqvc0kSNSh8nDwGPqVG3jgNcFs76hyx
         bWrA==
X-Forwarded-Encrypted: i=1; AL+hErFbC72xkxfLTx2bFr5UnQlaMvwakSZyBVogEPu5sri4lm298ieYYv0K/RNTl/byzSIMuvnkGuBntXVnbpw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+JJJhokHqDdDabbrcytV/VJ3XY3pj/MbZs6FeFvDKft4eDsReP
	qlslpqjiYU4jI+B0/FSWPXcq9NrZALzduQucrmvynYOTIvKHproBiDRi3WremqeiNPaqOYUrZIO
	8n02A+J26d6lPCjPLWcZppP2Gf3QmYsM9rgPLl50zkNlXOaPTHnoR+kPc612ChBCdl4CR/lnhNo
	0=
X-Gm-Gg: AZFdTZcfhvmKaWDJUpW/j5+o0aUUhVVpO9ZCRuGAkOCIQ7qZU5rCFC1koP5cu75Qp1F
	DvXZ9ECZJD+IIPV77G+aExBvtMldpEGBVVZ/U4jejvbI2hvgWSnUusZScqJ3TJ3De2WpuvTRrjR
	rpHnszmAOVD/So+w+OSiGj+wBgrbTk7UwxTSMfkFny0og1iuNt6LQ+tKGZMrAc/2KP+DXbUmXZy
	Fmy4N0GbctO3yiCr20amHgl1uXKG1ER0y+I/W4VNXlrH0/dndSCaOijk0dCynw7VocpIKvzm4br
	FG1pLz3tLVjNwXAIlxxw6gmuTC9yQBQwCz1JU2Rf4upPfn0tm81puDwt71x6Gc4O/p4Vp0QYLiA
	Xz9eaHW4wiQCaLc4BPandzfZUdjtaTlEgK0eLmGlpyfFvIwxPHyPvJ66UF4VGtVCQCe5eN3OqZ7
	fkg8/tjGb2nxv4bqUuBjtRdAg6x+pnAeLSXDgB
X-Received: by 2002:a05:620a:6a04:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94a8268f80bmr2068101385a.7.1796727968719;
        Tue, 08 Dec 2026 03:06:08 -0800 (PST)
X-Received: by 2002:a05:620a:6a04:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94a8268f80bmr2068098385a.7.1796727968270;
        Tue, 08 Dec 2026 03:06:08 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:08 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:29 +0800
Subject: [PATCH v10 05/31] drm/msm/dp: always program
 MST_FIFO_CONSTANT_FILL for MST use cases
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
Message-Id: <20261208-msm-dp-mst-v10-5-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2537;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=krH77Vgb86MrAA5y8yfq4+EvtBvRsTDFF0FX6uIdE4w=;
 b=wP+7AmLOTqI4ml4jcGXbN6iTKDqvK4A8qXj5R0z5hIRRFbU2sW2an6rpoROFiY1Gt5KVRniSI
 1HsrsYtse8JBu6iUqLOr+SXT0xQDExw9ornRI2Tzsw7B7r6/Ry8ffz7
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: _HaIvM4nmLT8jSMhKEKQPpAUyEppCPlm
X-Proofpoint-ORIG-GUID: _HaIvM4nmLT8jSMhKEKQPpAUyEppCPlm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwjjiIt2Gh7Lp
 oQ2iTbNMfeWrpcbCFvjtjiw1ITaO+5lpWxerMI6Bjw2YsPvPieIqPDHDu0gEHWqgZGsi3jwGFbo
 vjBsjhcVDIWi0NHw4CsXaVN+gHZ/BZGUcPcKD560QrciU8eqNQjzfA9/lDFwnl+3WPB1y2Fwwqr
 /JPi2mzc9nuMMavxYG3eChzwTdWIiaP6dUDkkkQHC0zJMtBuXxtvBWHekDTGcJl4GKNEOmotE1G
 +N217DxHsTPxhnGlTRRduaYvurK3UuUN0+MYIluNhKSE8X4uvWCP9+Rr6CuDjI4n9huArMZqKes
 sgqOhfCoOlYf/KrXyhSbXdQJJ+Bigbg2gu/unHUUtldMf4pHf5cJCayU1Zpc48yIAmRgcrXG6g1
 DDlwkwbNEararxsRCT3LxptyliBE4Wn+BM882r7etlKs0B/V/14QuWDeM8QkC83+3Vme2iyXojN
 YwntZh6vf8PH4QmVRbA==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17e4a1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=_o_Q1azn2oY438DeJ5EA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX2r9oL8GHtmJ7
 ORREcPQJyfpHuLr+tvSI8nJFWk2b+NZ6wYH0SUnj4++ioBOUihRcmq1d71wl/9KyYjzWUhEliSJ
 S3aploOkMm2gRyeWGTXV9lLXa9nF4Pw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

As per the hardware programming guide, MST_FIFO_CONSTANT_FILL must
always be programmed when operating in MST mode. Ensure the register
is configured accordingly.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c  |  2 ++
 drivers/gpu/drm/msm/dp/dp_panel.c | 12 ++++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  2 ++
 3 files changed, 16 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 9946d48b0ddf..33645eceb5bc 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -584,6 +584,8 @@ static void msm_dp_ctrl_configure_source_params(struct msm_dp_ctrl_private *ctrl
 	msm_dp_ctrl_config_misc1_misc0(ctrl, panel);
 
 	msm_dp_panel_timing_cfg(panel, ctrl->msm_dp_ctrl.wide_bus_en);
+
+	msm_dp_panel_mst_async_fifo(panel, ctrl->mst_mode);
 }
 
 /*
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 7f89532a331a..8592166573e1 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -741,6 +741,18 @@ int msm_dp_panel_timing_cfg(struct msm_dp_panel *msm_dp_panel, bool wide_bus_en)
 	return 0;
 }
 
+void msm_dp_panel_mst_async_fifo(struct msm_dp_panel *msm_dp_panel, bool mst_en)
+{
+	struct msm_dp_panel_private *panel;
+
+	panel = container_of(msm_dp_panel, struct msm_dp_panel_private, msm_dp_panel);
+
+	if (mst_en)
+		msm_dp_write_pn(panel, MMSS_DP_ASYNC_FIFO_CONFIG, 0x01);
+	else
+		msm_dp_write_pn(panel, MMSS_DP_ASYNC_FIFO_CONFIG, 0x00);
+}
+
 int msm_dp_panel_init_panel_info(struct msm_dp_panel *msm_dp_panel,
 				 const struct drm_display_mode *adjusted_mode,
 				 u32 bpp)
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index dc046fec24fc..04938b9d2091 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -72,6 +72,8 @@ void msm_dp_panel_clear_dsc_dto(struct msm_dp_panel *msm_dp_panel);
 void msm_dp_panel_enable_vsc_sdp(struct msm_dp_panel *msm_dp_panel, struct dp_sdp *vsc_sdp);
 void msm_dp_panel_disable_vsc_sdp(struct msm_dp_panel *msm_dp_panel);
 
+void msm_dp_panel_mst_async_fifo(struct msm_dp_panel *msm_dp_panel, bool mst_en);
+
 /**
  * is_link_rate_valid() - validates the link rate
  * @bw_code: link rate requested by the sink

-- 
2.43.0

