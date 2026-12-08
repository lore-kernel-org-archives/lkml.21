Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727954;
	b=zlQSte7oRdBp9bJOPXCNHBZtbJap0LamIXd4AXz7FI1EE5LbjN0ZBwqONci8/XXiogRK
	 6rEli12NJN94ISV0jyTMJjz59ckQywsK8iereGDMnMKGhQQwKJUnPm3bDCYQlJyJLT6zj
	 CEtQMxoveFzlPcnH9KTOQPqWnn7np2eG+XLwZpSWF10BivzoLSwTFn1fFcNkw95iUIYzi
	 E3PKplFeBRQnAhaq16VEq4m5Fbv0rHon3rXahUctV/lTEDh1G1GMHFRC8RNuRVat93rOB
	 QBh2nnDjKtJRHXuVSWTZOaAaZz9qT6N89/RycYr1f9XY4uOEYyvzoOxSo58+Oz+JAng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727954;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OUqAYJeMz8zCtReYM7jusMzZPD2Sd+Ykg0C/G/22YD4=;
	b=3+z0qJ69ZVXhqrImdPL4sh5Am9vyA1i4oY+tHBfXrZYFnECFyluB1lrSAmEhp+HJ/dID
	 0Jkxc2qG0cARbmrrFqo5OeqlNrTW6IFaBGubtKOSg8pKaaoM381cjQruTs9N6B7j5nOMZ
	 xwMLelhG7lgxDIxMUAsYgJ22xr3j6mNk200HMuJ3AMzMvs5DvtMYvnqFEpFfDQ2bAAboq
	 trDdyVkpZOENSa0TmrSFicpQ9Mj9A8N5zahHl/5HryVofj4MYsIvgfefX2MFkgnVvFDWR
	 cZzzqpVG8oSQz2vNVRMu+WmpgvJKtraIOpS7d9YQBx09EB0c8/PWRHo6fnnukg7i5Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U5sSmyLa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PnHsXGFE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D35606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05D35606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U5sSmyLa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PnHsXGFE
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8610A92547747
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:05:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OUqAYJeMz8zCtReYM7jusMzZPD2Sd+Ykg0C/G/22YD4=; b=U5sSmyLa3j+ztMM1
	LJMab/UXsrmB7JlzdvJmJXmbegtO6fUCQBrdYwOQQ1jLgdFnGbkLXIfo77vyCLKc
	V9gSBwdNGIxRh6izVzMuLUg1GAnS3SMfIl58YFr0cDn6Wm1L2SQ/bJeH+m5+vYAV
	w5ZbN4SHZ+jU+4budQr3Sm11gs/UC4mpokK09xjrux/tktC4f/YlfhAMCM/Wx88K
	+DpV2Com03Tjk44xyCccPAjXWHTmRP+WRaqVhtXeshR7nJ50XoYYtdpOw4RH1J/a
	cTchw/ENVnwitipvu2koSjIIXzS+cZpINwu5Ad4rABADr53lGS6mU0QUvujsjMnA
	gqUbYw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3bapb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:05:52 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so623574485a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:05:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727952; x=1797332752; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OUqAYJeMz8zCtReYM7jusMzZPD2Sd+Ykg0C/G/22YD4=;
        b=PnHsXGFEpVK4v7tXhY4PtAJ2lmgzVEZmnkYJk//q4uJKsoWopnApTVP7LPvwrXmBv3
         GDz6Z64pzOP1Xzq+8p+bPQN4fwFnwuC3Yo8UOxsf8075N+R775cjXKPuqRhjeewM0l4K
         ksu+1GScmaYKTmPzFOISrmLiGqm06xQdADvMYQCfGzyv16C06Y8uhRpcqpuYdHreZO6P
         j4jJpzUyTy3OSevKsbIFHMAT8qcUBhfHa7XpRlaQeFxMIRUReIQh2kJfjenpfe4J9FvS
         E3gXg2gJ0r/CreNNKPFtXPYdGZkjZSMRthqLpyrZl6DeXdVCtFIvb5dvLyEFZM7fnE5S
         CKhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727952; x=1797332752;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OUqAYJeMz8zCtReYM7jusMzZPD2Sd+Ykg0C/G/22YD4=;
        b=EWCFeR3UrP7o/Fv0xWFKuR1rP/JJDovWQJC5gsSmtq+siveNdQFW3KMUBy6UEjF1Eo
         JcGHE/8tPBnUE+yqD0trqphI7VsrGneFST76N8jSmWPoL8IW4EFNXV19eCrPwWfQ29dR
         fQJQCYQLKIKMo26M4emD5bHd8+RKOjk/nV9j9reAW3ssABhdGee3KNOVFGOMq2jObppl
         bUsSIzOfkGdUnf+krrX7XNCODQUC13oYQMlUVEm8vQIOUqj/rPYf26CU6IUzwZYutTZd
         ZUzYSkRG63XBYH94j+yByeJd/mAzjAfFxbjzinXy2gO+yci+xc+kcHCFpMdo2WdvjcN3
         wLxA==
X-Forwarded-Encrypted: i=1; AL+hErFmRuOVtrJHvyhusrjsqcgxSygJYf7lr78de89DdoC1gY59XF27PsPZ2cIRIpLv6qDZzjlIWUENQbTgJFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9tKGuqar6PxnThPzv3vg2+usecr7B/cMsiqB6NnuyJwePkiusF
	NZ+duNKrjLencfC6hbppONXExRHOPU+u6WByqG9bMNtrLjyYlJI1nfKp4PbIJ70RqU2LTho+1IK
	yWbG3zXl/G7ZxaJBtRwL9oQkvUGRCFvUBTOkTyr+J862TIVu7gm+Da4kP6lEu8cw4K8chzKJ5dA
	E=
X-Gm-Gg: AZFdTZc8ZgiQ3+ev5qcckMAxLz+RRhEDImM8TX5COOms+ewyHR/9DSybk5Q4htAFD5T
	zAxMr5JgXo1UgTl63aZQkGAmfvx/fe2dLhPmF9xZxZXI0T5NhM5uPID7uyj3wZ2v2yAQxBBeOvQ
	26vNg/0Oyru6kxcV1Rj//KmZbrud5EC5YwxGcWJvNiVuO4praDtwqgs7k3W9C0Rt9FtIcRZDOwc
	8LfKuRlputotkP39GC2VEdkQnnfqZSkNkI5doVNqRwCXYjEusP9puy0I0bA3223rgyvnhiJ3Wrz
	9vRXKpeW3pz09lDutXt4IVIUhuQ+kL10DrFvdhKQoDTxHHedtJShXkrI8QgDEAzSPpwksbaCrC/
	sPl/snDmTfprqrQzG1xfycbvX/kxZkfBqducK9Vvanb2mpe5c92udarYwlnvr0tZ3+JPd/DSIiE
	bM6JxDRYemCNZCaP1klIDQATmpzcx116kSSaZS
X-Received: by 2002:a05:620a:404b:b0:949:5c62:e774 with SMTP id af79cd13be357-94a827e2a6fmr2024822185a.24.1796727951871;
        Tue, 08 Dec 2026 03:05:51 -0800 (PST)
X-Received: by 2002:a05:620a:404b:b0:949:5c62:e774 with SMTP id af79cd13be357-94a827e2a6fmr2024816985a.24.1796727951175;
        Tue, 08 Dec 2026 03:05:51 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:05:50 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:26 +0800
Subject: [PATCH v10 02/31] drm/msm/dp: add support to send ACT packets for
 MST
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
Message-Id: <20261208-msm-dp-mst-v10-2-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=7119;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=mn5Ha5FCRO1tqXNu2G5k4VeFMtN3zgN5HEGU8gqWcMs=;
 b=AGkV5hnvnAhNV32y7sYs6ptcxpNf0Gi6UGE5Js+3HqH7erAKuRqbuqNHkMylEVC0BjkzCDf5V
 dUfqiGRola2BW3PgVGNphu5+E6He5pMeEe23utQv7M3Twj0gO67rEwi
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX4rtV0XdCqBp9
 f7mur+o3mucIap/r/QGBlfFe8j7V0HkUgOsEhtbcOUV83cOV9BObtcL96OG+MjKgGccQf766Vzq
 uN9XnzkIch6/lLIHShu0IuNy8/OXPLRyPmA/Vy+IFoRCbvQfTp51gmLta9qaDee/PMCmn0bvLEE
 L/9W94Map8G3z2xgmpRF7zdoxMvh/lSjFU0RwNFAjkDmSODauaG4fE4q/XhX+cLQshYILFPDHRL
 uk5l4HrZtMgTXN+06g7v2sDvRXFUW6Kto04PdtjZOC7cxuJXYtb7Hy/SX7WdED9kptSJIal02oT
 MINUuPj6w2z6jPtJ69mD7A7oxyov72+qNSXzkfPn5HIQi/PT4h0CRkZ0ysyhvLFUqY1ZmKStrNz
 4hRlmF/1xDPdDnaGFBokA7NUiLUKHvbezo9aFSDpKQXtx4wXvyiKeFrjBVBZBMa6bHQWKDz73Rf
 m0x979KBQovi+gA2Yrw==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17e490 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=F2S7ry5v5sxRTjZyeP4A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: HUgJ2OdwJ992BbF-o0RLWJUbfqXqEPou
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXxY0PSdc1cDr6
 bLEDHs1Md/cnSP3BN06kvHG3scYM6jlRuLPiT1tK7OtDV/Og7QpiW1ki15jzJk0swrCXLQ6XohN
 FfZ9dwNB308IG/WIyXPELwVdq1p9J7o=
X-Proofpoint-GUID: HUgJ2OdwJ992BbF-o0RLWJUbfqXqEPou
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

Whenever virtual channel slot allocation changes, the DP
source must send the action control trigger sequence to notify
the sink about the same. This would be applicable during the
start and stop of the pixel stream. Add the infrastructure
to be able to send ACT packets for the DP controller when
operating in MST mode.

Add REG_DP_MST_ACT, the ACT trigger register used by this sequence.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c    | 50 +++++++++++++++++++++++++++++++++++--
 drivers/gpu/drm/msm/dp/dp_ctrl.h    |  5 +++-
 drivers/gpu/drm/msm/dp/dp_display.c |  3 ++-
 drivers/gpu/drm/msm/dp/dp_display.h |  1 +
 drivers/gpu/drm/msm/dp/dp_reg.h     |  1 +
 5 files changed, 56 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 185d2dd55feb6..86b6e79913e3c 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -142,6 +142,7 @@ struct msm_dp_ctrl_private {
 	bool core_clks_on;
 	bool link_clks_on;
 	bool stream_clks_on[DP_STREAM_MAX];
+	bool mst_mode;
 };
 
 static inline u32 msm_dp_read_ahb(const struct msm_dp_ctrl_private *ctrl, u32 offset)
@@ -244,6 +245,37 @@ static int msm_dp_aux_link_configure(struct drm_dp_aux *aux,
 	return err;
 }
 
+int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
+			     struct msm_dp_panel *panel)
+{
+	struct msm_dp_ctrl_private *ctrl;
+	const struct drm_display_mode *mode;
+	u32 frame_time_ms;
+
+	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
+
+	if (!ctrl->mst_mode)
+		return 0;
+
+	mode = &panel->msm_dp_mode.drm_mode;
+	frame_time_ms = DIV_ROUND_UP_ULL((u64)mode->htotal * mode->vtotal,
+					 mode->clock) + 1;
+
+	msm_dp_write_link(ctrl, REG_DP_MST_ACT, 0x1);
+	/* make sure ACT signal is performed */
+	wmb();
+
+	msleep(frame_time_ms);
+
+	/* Hardware clears this bit after sending 4 ACT headers */
+	if (msm_dp_read_link(ctrl, REG_DP_MST_ACT)) {
+		drm_dbg_dp(ctrl->drm_dev, "MST ACT trigger complete failed\n");
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 /*
  * NOTE: resetting DP controller will also clear any pending HPD related interrupts
  */
@@ -2623,7 +2655,8 @@ int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 	return ret;
 }
 
-int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel)
+int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel,
+			  bool mst_active)
 {
 	int ret = 0;
 	bool mainlink_ready = false;
@@ -2635,6 +2668,8 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	ctrl = container_of(msm_dp_ctrl, struct msm_dp_ctrl_private, msm_dp_ctrl);
 
+	ctrl->mst_mode = mst_active;
+
 	pixel_rate = panel->msm_dp_mode.drm_mode.clock;
 
 	if (msm_dp_ctrl->wide_bus_en || panel->msm_dp_mode.out_fmt_is_yuv_420)
@@ -2666,15 +2701,23 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_write_link(ctrl, REG_DP_STATE_CTRL, DP_STATE_CTRL_SEND_VIDEO);
 
+	ret = msm_dp_ctrl_mst_send_act(msm_dp_ctrl, panel);
+	if (ret)
+		goto err_pclk;
+
 	ret = msm_dp_ctrl_wait4video_ready(ctrl);
 	if (ret)
-		return ret;
+		goto err_pclk;
 
 	mainlink_ready = msm_dp_ctrl_mainlink_ready(ctrl);
 	drm_dbg_dp(ctrl->drm_dev,
 		"mainlink %s\n", mainlink_ready ? "READY" : "NOT READY");
 
 	return ret;
+
+err_pclk:
+	msm_dp_ctrl_off_pixel_clk(msm_dp_ctrl, panel->stream_id);
+	return ret;
 }
 
 void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl)
@@ -2703,6 +2746,8 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 
 	msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
 
+	ctrl->mst_mode = false;
+
 	msm_dp_ctrl_link_clk_disable(&ctrl->msm_dp_ctrl);
 
 	phy_power_off(phy);
@@ -2884,6 +2929,7 @@ struct msm_dp_ctrl *msm_dp_ctrl_get(struct device *dev, struct msm_dp_link *link
 	ctrl->link_base = link_base;
 	ctrl->mst2link_base = mst2link_base;
 	ctrl->mst3link_base = mst3link_base;
+	ctrl->mst_mode = false;
 
 	ret = msm_dp_ctrl_clk_init(&ctrl->msm_dp_ctrl);
 	if (ret) {
diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.h b/drivers/gpu/drm/msm/dp/dp_ctrl.h
index 80d9258501b49..41a69447001cd 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.h
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.h
@@ -18,7 +18,8 @@ struct phy;
 
 int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
 			struct msm_dp_panel *panel);
-int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel);
+int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *panel,
+			  bool mst_active);
 int msm_dp_ctrl_prepare_stream_on(struct msm_dp_ctrl *msm_dp_ctrl,
 				  struct msm_dp_panel *panel,
 				  bool force_link_train);
@@ -59,4 +60,6 @@ void msm_dp_ctrl_disable_irq(struct msm_dp_ctrl *msm_dp_ctrl);
 void msm_dp_ctrl_reinit_phy(struct msm_dp_ctrl *msm_dp_ctrl);
 bool msm_dp_ctrl_stream_clks_on(struct msm_dp_ctrl *dp_ctrl,
 				enum msm_dp_stream_id stream_id);
+int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
+			     struct msm_dp_panel *panel);
 #endif /* _DP_CTRL_H_ */
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index ce96e69049d23..15fdd4180af49 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -679,7 +679,7 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 		return 0;
 	}
 
-	rc = msm_dp_ctrl_on_stream(dp->ctrl, msm_dp_panel);
+	rc = msm_dp_ctrl_on_stream(dp->ctrl, msm_dp_panel, msm_dp_display->mst_active);
 	if (!rc)
 		msm_dp_display->power_on = true;
 
@@ -1525,6 +1525,7 @@ void msm_dp_display_atomic_disable(struct msm_dp *dp)
 		return;
 
 	msm_dp_ctrl_push_idle(msm_dp_display->ctrl);
+	msm_dp_ctrl_mst_send_act(msm_dp_display->ctrl, msm_dp_display->panel);
 }
 
 static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 83117e7619f31..472429d092009 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -19,6 +19,7 @@ struct msm_dp {
 	struct drm_bridge *bridge;
 	bool audio_enabled;
 	bool power_on;
+	bool mst_active;
 	unsigned int connector_type;
 	bool is_edp;
 
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 265da58e064cc..9263e61c794c8 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -330,6 +330,7 @@
 #define MMSS_DP1_SDP_CFG3			(0x000004e8)
 #define REG_DP_DP0_RG				(0x000004f8)
 #define REG_DP_DP1_RG				(0x000004fc)
+#define REG_DP_MST_ACT				(0x00000500)
 
 #define MMSS_DP_BIST_ENABLE			(0x00000000)
 #define DP_BIST_ENABLE_DPBIST_EN		(0x00000001)

-- 
2.43.0

