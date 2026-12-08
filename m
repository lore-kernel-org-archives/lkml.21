Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727993;
	b=c7y6FL0C8XQF8GE0esULWx0c2jxVrCG0p3rPAio53vlDocztMrx16k6Xv6RWNjAibtKt
	 d/SjaJ4VvbhwrD3Csv/VKteh+XFSd2nUKeglplwZHyyWjppcI10BYjU6WOCUi42USK3Vt
	 tUN/maM7XjdvGKtEzQEuKafxsgy6bBTV/yfrl/K5inybHyZApOu38YBs7c5wLyaqGdmvL
	 IQH620mpZb3wlHfrtJuAOM0Y718T8xXLV/M3IC+7A92DO/Q07CgDgANqfI9AUxQTvnmgQ
	 yRmadV9e8oDV6JehYuAVotbMdPkGCPNP4VB5SCpxHZjyVhxH1Ldd1GH4lKcAg9KABCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=47lll8p9MKS2HHm7XAAlIWX3CkEijEh1b991KxJpDIg=;
	b=P+9bG0CwS+G7zYjllMIZvVz6Pf8LEqodLiyKczb6DnRhBHAP3w9I50nhAttEwxG23Ukk
	 kRdGnjeJOl8POgk5E1YMVmyGbLNteZzBrLrjexV4f/EaFeDh/4PtFQn87PIniZi5JpJD7
	 bpfDLLXsoIZuISgtzV548r03jCOz6tKnFprYRKsK/9QICNopCg8RNvW81JY4qFYzDRteK
	 Ke+1jsVPp8EFfAinrqEeeZq7x1UkDVNuXcDmH8vz7If8pJKtI0g2dblV9jkUPI7gXZyDq
	 +x7+VxhBNxGsywH0KKR7NCa1ykdrGE0VREzgaqkdD/iQV+sk2QiCSwMLs2juwk/iG5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLtRPdxq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EvsCEnwW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8B5606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8B5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bLtRPdxq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EvsCEnwW
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B866U4t4098312
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:06:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	47lll8p9MKS2HHm7XAAlIWX3CkEijEh1b991KxJpDIg=; b=bLtRPdxqaIkwX7RN
	1RiFOsPQyOYtPyTrVhnSiPiPak4CO/hXeE5FVauf8DJeLZ/KHNS0zSDVcc7nc8x2
	n17TwkXGT5kJPUbTGM2gUd0Sieh/egigHej2tYQnSD1ZbT4XynDblREQFkrflnmr
	BiH9GoALkeEf/yzC3YWJBdblGAXha551UN1k+NbyUy5+Bc9CPOM6HDqxWdEiKuQS
	aBpFEDkG1O6A7VGHWS5Ym/T2S3ahGzImlqjDMt7zLTjhKoOG1Fr1+kZKJacPtoW/
	0vgre94V0hzj3yzFaoA+maJStv3ABZ3CUo0iRcrbbfyBM0bw1wgOqi9PuFuRjoQs
	RIsQRQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fjm0a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:06:31 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495c71055bso154053885a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727991; x=1797332791; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=47lll8p9MKS2HHm7XAAlIWX3CkEijEh1b991KxJpDIg=;
        b=EvsCEnwWZWlxKEr8NmRKUg6Qw0JPo0nxbGkCqjot3KcG68FEEyKJyLUv0cIts+ehK0
         iZKrG5E5Twb4Bzsx+5S8gF9CWR/GQkC3x6rzRGsgOa+qae/4FrletGTxA4ODaw/gEowp
         BAwhXiJnCLSjX8xvB4hHs5OYZAZBHBTrUYxVZcuxTz28NGKVS96/4aAYFl28BeNIooA5
         4Xf0jNhgj72t/Bm7MlIzRUdHaC9jSFS5/9Y5bzkPpyEThkZ4MvZW5expn+iPhhZSyQf+
         kz8WRcg5GuWzyg9O9czYe7FPL+A9CLqmrmQ1v55Q7xf+YAxZrPe5hY2J8uUAWrdXZo9q
         Cfkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727991; x=1797332791;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=47lll8p9MKS2HHm7XAAlIWX3CkEijEh1b991KxJpDIg=;
        b=LBj9xg+tCnhowdf97hd8NvYdBzkLB85pzC71U3+4CHZPOzlM5wCZreKG3gpTVwpusP
         FKTAkiJp59Pt26yKClWL7qEZq4Uf2hsjmLieoA/54sG97MFoH/U19atfTDc4UIetFb40
         1f8ylgmKWYlw1EW95tNnO16034q1NjOmcLwR7qndQQXryGXXAWCdO06O8oUl7evWO9ul
         U3+ukG3aIzem+QYqFgOfLyoStYX/t9t0DQH4E3z21vhnCZ7SOm6Ye+mRqm/bQbgZbQpG
         S2kUiQsVh0qah1nFktM+sfp7uv8Xgvi24mTapss3eDwOzWirW8AfNoACpjUrqeLEehDy
         gF/w==
X-Forwarded-Encrypted: i=1; AL+hErEbRRBimVVICtl7tbAOBPxs+7B8QxRC19sBndlxpUDLwzR/KKzOq9h0WW/gFoSB/XkldApAiEE63LWOLjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+U08iv7vXf8Z789ZCWFoCY/zQwjki8z4oiiPCzfZlCccstwBJ6
	BKy1gRZSFc2Dm3U9cZum+jLdLYC/bKz6Qg3wokDyKoRVCKv7Bjur/0P8/d78toeZurz/arNv+9p
	QAHhUBmJM5XEYBZiGfIgyvROepfXtatLnazuSrIZcPsRxDTMIocJPj/q0TS2zHs3J6jrQZfyzDD
	I=
X-Gm-Gg: AZFdTZfg7xwlv08KEX8unM3croU8Zh3x80JQmbHOhh13vbFVjTmIpUKMQH4ZRD/m4UH
	hNwCatxXj4bYYJ2GgyUZLIwVCLU6g3oEuYbMZbGt2RJGKdNjcJxTtSkWRiQyWfzmMZewJuuOvnh
	NaYy+o93X2BEDctpK5um8mMEsXnoKLaRgTMj6S6oCyS6VFiIlpcgTHmqaPQrWWKjEHGn2nacCi1
	ew/GwMKZuQ/KuxBbE3ZSKw3aodeaj5Y22nhWogI0fHa1lGncoWZ8sggBuVm7jl7jNNon6oJgdH7
	/MaT+/Gn4/yJRcTDmPZaxapFwvfxfc8l2WQxCrruOdfK5++Xj2KpUdt/WugND6Xnwzcf/uwiDO/
	qYtpwXtJvd75Ny2k+aFFlTItXQZOpJ6egGUbQFyIIL05vGBhJTcrsvqFfwiEhfCap5QRXDKy5Br
	aBifmkFfBGCDvHC/PDDn9nTlMQXY4lBse/g3j4
X-Received: by 2002:a05:620a:6c0a:b0:94a:889:5a33 with SMTP id af79cd13be357-94a827c22cbmr1991986885a.30.1796727990665;
        Tue, 08 Dec 2026 03:06:30 -0800 (PST)
X-Received: by 2002:a05:620a:6c0a:b0:94a:889:5a33 with SMTP id af79cd13be357-94a827c22cbmr1991983785a.30.1796727990244;
        Tue, 08 Dec 2026 03:06:30 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:30 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:33 +0800
Subject: [PATCH v10 09/31] drm/msm/dp: factor out _helper variants of
 bridge ops accepting a panel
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
Message-Id: <20261208-msm-dp-mst-v10-9-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=9551;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=WINT/UZJA83dELAEzkIxp0I6lBoLtzm/XCr8I+anDOA=;
 b=an+qcA65T/adJ3bCpi8ZTL/ZFhhJC7Ln1XO8ELDJFW2cCqVswC8khX+XqDJhXDiZgZUGnNaS6
 N5S5z7/0AHWAOkFycx0fngWkuyD+W8Nz3eF7ovFBObK8obAbdfByi5D
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-GUID: vbVgMBgcw8S7XSrd0ZMAvYNMiyquHH2P
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17e4b7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=10mNmtCk2Ocqn4x3vjYA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXxrHQnOdlCxB0
 Rq3S3CuKi+uorBsjxrQwmzV7m+BIuQ7ubWNx0p0wk0FD7DWys+g7Q4+22rFdGHU62/2F90o17ea
 Zv4z6hECdedOqUgks1uc2FDIoND8VT4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX6yDb4+YliYYN
 PayUXRjFF+yzKs07Iv12mIsWtYuaRuNvZhWgbUi6McEoT6ncFb2qTsxG787Wry3yTfC7r23uCBH
 jLC5dIZu1CU4mdwcGRKfLPFxBaMjeQ+y+5vCBclFL9Jbi9caW/1S3hpHk3LXkGfW0SCPLekN3Ou
 J8VodCoy75GUta2sPSpu8JtGn8TFCxq86nb0l/Bmi+9I2lIUhhrfdkiC3XNpS9KmQxQzSugtSiH
 mv7WjKJ0ilZAPG5TBULdzRgdDr7acPWaw/5/xCU8D+f/t91V423elM+1ZlmL3twGq/1fKlcwUOo
 mYplCVK6T7BOIm3Kn703ZtQKyMc4cPsr5rVda124thJMmXkKE5iLULQVDqUEapMFYQdFo8rUfJJ
 fajc9iZ/M0MfIvztrr/L7FhpkCNbxhfmD6SXcQ62pf+r37YJJpwyW8MFD3ELh96RepFf2LPzzrt
 E35Sct+uGftaNBg2KLA==
X-Proofpoint-ORIG-GUID: vbVgMBgcw8S7XSrd0ZMAvYNMiyquHH2P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

The atomic bridge callbacks (set_mode / enable / disable /
post_disable) on dp_display currently hard-code dp->panel. For
DP MST every stream has its own msm_dp_panel that the MST
encoder owns, so the same enable/disable sequence needs to be
invokable against an arbitrary panel.

Introduce *_helper variants that take struct msm_dp_panel * and
reduce the existing atomic_* callbacks to thin wrappers that
pass dp->panel. No SST-path behaviour change.

Also drop the static qualifier from msm_dp_display_prepare_link()
and msm_dp_display_unprepare() and change them to take
struct msm_dp * so the upcoming MST encoder code can drive
link-level prepare/unprepare uniformly through the public API.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 111 +++++++++++++++++++++++++-----------
 drivers/gpu/drm/msm/dp/dp_display.h |  14 +++++
 2 files changed, 91 insertions(+), 34 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 0a88df2bc184..27811304be4b 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -632,12 +632,14 @@ static int msm_dp_display_set_mode(struct msm_dp *msm_dp_display,
 	return 0;
 }
 
-static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
+int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display)
 {
-	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
+	struct msm_dp_display_private *dp;
 	int rc = 0;
 	bool force_link_train = false;
 
+	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
 
 	if (msm_dp_display->is_edp)
@@ -1457,60 +1459,81 @@ int msm_dp_modeset_init(struct msm_dp *msm_dp_display, struct drm_device *dev,
 	return 0;
 }
 
-void msm_dp_display_atomic_pre_enable(struct msm_dp *msm_dp_display,
-				      struct drm_atomic_commit *state)
+int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
+				   struct drm_atomic_commit *state,
+				   struct drm_encoder *drm_encoder,
+				   struct msm_dp_panel *msm_dp_panel)
 {
-	struct msm_dp_display_private *dp;
 	struct drm_crtc *crtc;
 	struct drm_crtc_state *crtc_state;
 
-	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
-
-	crtc = drm_atomic_get_new_crtc_for_encoder(state, msm_dp_display->bridge->encoder);
+	crtc = drm_atomic_get_new_crtc_for_encoder(state, drm_encoder);
 	if (!crtc)
-		return;
+		return 0;
 	crtc_state = drm_atomic_get_new_crtc_state(state, crtc);
 
-	/*
-	 * The DPU encoder's .atomic_enable() reads the mode's YUV420 / wide bus
-	 * state and runs before the bridge's .atomic_enable(), so the mode must
-	 * be programmed here, in .atomic_pre_enable().
-	 */
-	msm_dp_display_set_mode(msm_dp_display, &crtc_state->adjusted_mode, dp->panel);
+	return msm_dp_display_set_mode(msm_dp_display, &crtc_state->adjusted_mode, msm_dp_panel);
 }
 
-void msm_dp_display_atomic_enable(struct msm_dp *msm_dp_display,
-				  struct drm_atomic_commit *state)
+void msm_dp_display_atomic_pre_enable(struct msm_dp *msm_dp_display,
+				      struct drm_atomic_commit *state)
 {
 	int rc = 0;
 	struct msm_dp_display_private *dp;
 
 	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
-	rc = msm_dp_display_prepare_link(dp);
+	rc = msm_dp_display_set_mode_helper(msm_dp_display, state,
+					    msm_dp_display->bridge->encoder, dp->panel);
 	if (rc) {
-		DRM_ERROR("DP display prepare failed, rc=%d\n", rc);
+		DRM_ERROR("Failed to perform a mode set, rc=%d\n", rc);
 		return;
 	}
 
-	rc = msm_dp_display_enable(dp, dp->panel, NULL);
+	rc = msm_dp_display_prepare_link(msm_dp_display);
+	if (rc)
+		DRM_ERROR("DP display prepare failed, rc=%d\n", rc);
+}
+
+void msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
+				  struct msm_dp_panel *msm_dp_panel,
+				  const struct msm_dp_mst_slot_info *slots)
+{
+	int rc = 0;
+	struct msm_dp_display_private *dp;
+
+	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+
+	rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
 	if (rc)
 		DRM_ERROR("DP display enable failed, rc=%d\n", rc);
 
 	rc = msm_dp_display_post_enable(msm_dp_display);
 	if (rc) {
 		DRM_ERROR("DP display post enable failed, rc=%d\n", rc);
-		msm_dp_display_disable(dp, dp->panel);
+		msm_dp_display_disable(dp, msm_dp_panel);
 	}
 
 	drm_dbg_dp(msm_dp_display->drm_dev, "type=%d Done\n", msm_dp_display->connector_type);
 }
 
-void msm_dp_display_atomic_disable(struct msm_dp *dp)
+void msm_dp_display_atomic_enable(struct msm_dp *msm_dp_display,
+				  struct drm_atomic_commit *state)
 {
-	struct msm_dp_display_private *msm_dp_display;
+	struct msm_dp_display_private *dp;
 
-	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
+	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+
+	msm_dp_display_enable_helper(msm_dp_display, dp->panel, NULL);
+}
+
+void msm_dp_display_disable_helper(struct msm_dp *msm_dp_display,
+				   struct msm_dp_panel *msm_dp_panel,
+				   const struct msm_dp_mst_slot_info *slots)
+{
+	struct msm_dp_display_private *dp;
+
+	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
 	/*
 	 * If .atomic_enable() bailed out - link training failure is the common
@@ -1524,17 +1547,28 @@ void msm_dp_display_atomic_disable(struct msm_dp *dp)
 	 * TrustZone-level SOCCP/ADSP force-stop and a silent SoC reset.
 	 * There is nothing to push idle, so leave it alone.
 	 */
-	if (!dp->active_stream_mask)
+	if (!(msm_dp_display->active_stream_mask & BIT(msm_dp_panel->stream_id)))
 		return;
 
-	msm_dp_ctrl_push_vcpf(msm_dp_display->ctrl, msm_dp_display->panel);
-	msm_dp_ctrl_mst_timeslot_setup(msm_dp_display->ctrl, NULL);
-	msm_dp_ctrl_mst_send_act(msm_dp_display->ctrl, msm_dp_display->panel);
+	msm_dp_ctrl_push_vcpf(dp->ctrl, msm_dp_panel);
+	msm_dp_ctrl_mst_timeslot_setup(dp->ctrl, slots);
+	msm_dp_ctrl_mst_send_act(dp->ctrl, msm_dp_panel);
 }
 
-static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
+void msm_dp_display_atomic_disable(struct msm_dp *dp)
 {
-	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
+	struct msm_dp_display_private *msm_dp_display;
+
+	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
+
+	msm_dp_display_disable_helper(dp, msm_dp_display->panel, NULL);
+}
+
+void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
+{
+	struct msm_dp_display_private *dp;
+
+	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
 
 	if (msm_dp_display->active_stream_mask) {
 		drm_dbg_dp(dp->drm_dev, "stream still active, return\n");
@@ -1554,11 +1588,9 @@ static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
 		msm_dp_display_host_phy_exit(dp);
 
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
-
-	drm_dbg_dp(dp->drm_dev, "type=%d Done\n", msm_dp_display->connector_type);
 }
 
-void msm_dp_display_atomic_post_disable(struct msm_dp *dp)
+void msm_dp_display_atomic_post_disable_helper(struct msm_dp *dp, struct msm_dp_panel *msm_dp_panel)
 {
 	struct msm_dp_display_private *msm_dp_display;
 
@@ -1569,7 +1601,18 @@ void msm_dp_display_atomic_post_disable(struct msm_dp *dp)
 
 	msm_dp_display_audio_notify_disable(msm_dp_display);
 
-	msm_dp_display_disable(msm_dp_display, msm_dp_display->panel);
+	msm_dp_display_disable(msm_dp_display, msm_dp_panel);
+
+	drm_dbg_dp(dp->drm_dev, "type=%d Done\n", dp->connector_type);
+}
+
+void msm_dp_display_atomic_post_disable(struct msm_dp *msm_dp_display)
+{
+	struct msm_dp_display_private *dp;
+
+	dp = container_of(msm_dp_display, struct msm_dp_display_private, msm_dp_display);
+
+	msm_dp_display_atomic_post_disable_helper(msm_dp_display, dp->panel);
 
 	msm_dp_display_unprepare(msm_dp_display);
 }
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index b163954deafc..f6ebb3d409cf 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -43,5 +43,19 @@ void msm_dp_display_atomic_enable(struct msm_dp *dp_display,
 enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 					       const struct drm_display_info *info,
 					       const struct drm_display_mode *mode);
+void msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
+				  struct msm_dp_panel *msm_dp_panel,
+				  const struct msm_dp_mst_slot_info *slots);
+void msm_dp_display_disable_helper(struct msm_dp *msm_dp_display,
+				   struct msm_dp_panel *msm_dp_panel,
+				   const struct msm_dp_mst_slot_info *slots);
+void msm_dp_display_atomic_post_disable_helper(struct msm_dp *msm_dp_display,
+					       struct msm_dp_panel *msm_dp_panel);
+int msm_dp_display_set_mode_helper(struct msm_dp *msm_dp_display,
+				   struct drm_atomic_commit *state,
+				   struct drm_encoder *drm_encoder,
+				   struct msm_dp_panel *msm_dp_panel);
+int msm_dp_display_prepare_link(struct msm_dp *msm_dp_display);
+void msm_dp_display_unprepare(struct msm_dp *dp);
 
 #endif /* _DP_DISPLAY_H_ */

-- 
2.43.0

