Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728070;
	b=wVy2eVO1E/XG2TF69IF1bbBQT0rJGCJn0mmAVXlwOiEl4L0ah5JzDdFUBbsb629eYwIL
	 GkkBciizgr6hteBIv0OtOjBXk/EBaj0RU8RVJM/WKoZcvcEoB8fMrmtDG8CYu/1DChWFx
	 mihSzn+glSTivBTiStWPqQQeOMBO7m1QsrekqCkWRnkZ4NAY68l/51VRN2cIl5jbxh+CQ
	 8fQ8WtuWhDCL2pSN/U/C30p4u9+8zpWOkywK38My0pKp+7WvLCv71eD6PVtZt3euHx+AA
	 t2zxdaYDOgjS2qUBo+e2ekgLz311I4iNynI4YxLeHKw3xeCqC5PwZEgVLIVXachbrhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2eIPkpra4oLvBPr9/ZlEtz2/OzIxzNfPwBMWThp3COk=;
	b=rSnAOY6vsmJFDi/s6A+8s4VolbOOXNnwxNrMvPUDC4gNvC/CIEHpleb8WfgkPvNGtE3m
	 G0TOYwJ1YcPk5QCMxTlTKAFvwEGiS3aAhxSbwWtESV84mrnEw2YZBHvpojyXaV9JTPfuT
	 Ib6eXwTfb7pTWMx6uUHJiTrM52mntwnI96n/paVc3RzALQNPct559NPYQi7C/0fmsQNG2
	 tMIrIqjGdj+yruG9a6NS/S0M2bPrbGbxVQ/m5Aszf/cc0spwfiQ9ZyBNIfqCmXKk3WPOJ
	 ZpayyRU06+xVWyVxT+rQrW5/iHMsTYVnOrG0n1XWGLhErU5dhQeV0MN5Ik1ipvER5WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rzu9T1v0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irNM2N5v;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D528606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D528606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rzu9T1v0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irNM2N5v
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88QxEa2100376
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:07:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2eIPkpra4oLvBPr9/ZlEtz2/OzIxzNfPwBMWThp3COk=; b=Rzu9T1v0KTHzCmhb
	7hiF2dTEAN5tu7CA+SFtGifYmDWDZ+kI75ljt4gY1JVcSvAuFoZwYxo2A7WGvcQ6
	xLFFyoOyfir2xVLMMyWrKywaabCB4kx78FSJ2ZxbuL8oSbaCJebRhVtGydDob3dM
	l7QP5Oz6/Y2t2Y5LJqXxsOiLQjyJoLykYbDb0fe5KXJZS5fcVOActu3L8mI3GnIQ
	xhDHfit1hqVQn5nwO/jh67dpctPmMLOcaeGTyNGjruOHSR0jYzSz1kaPsUSTaltz
	ws0xJf4u6q3Cjl5zmlAPupaG2ysJpBrPo3VRTm/s2MGDX9r0S+az4ZKkiGt/fDVW
	I4T9Dw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeed4gj6d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2c0e6653so113691185a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728068; x=1797332868; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2eIPkpra4oLvBPr9/ZlEtz2/OzIxzNfPwBMWThp3COk=;
        b=irNM2N5vld1MDzD/P/bqqPldavSX4FJvu5kmsZMT+0wd6I1Sh+/wV88XhBahsxOfxD
         akhza8cm2+NqAUxccQUaFAzDguKDubmlAwzpkmh4NC4fSkQh6KDjXV7ju9+v8ckeMBLN
         4BsESuCe9KNEGHTIwggAviiJcPLFEfRtVh/01dF90I/aE/Xq+NkrwgtkUU0gWWBuqre+
         KyOfR1ha84YZqsZYOxpMWtDNCKRKR5x3h8pPcMx1nOKpDiHKjkjz1s2Ty0DcuH82smEj
         iPQC6/4y6g6Ye5Wm2XqdzgojOJG/LxLDmrZU+nULkezghu36+Vnfs7OMkkONpsFwI471
         wAzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728068; x=1797332868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2eIPkpra4oLvBPr9/ZlEtz2/OzIxzNfPwBMWThp3COk=;
        b=QNeiXceGhKkiBL9eHCnYkQ61TBMjtanqQcO2pX5zXYQy3uoehJYbEcrBC4sjLXXmW8
         ZBDulv1Fvq6gJ2aNE/ir5bw4fU1SbBVx3juFqvjk7wQNry3VvxcXatWCk7iAA5TmKP8+
         DuAsU0skryqnJVlq7OEECUmQBW8pqESB4DaPt27x9Vl6YKRMq+ecULMkN0L/KipbWbhh
         xdLlT3rjxt9E+N7XhNAE8QUnoa1pX8p5t3vkBoY3VMf+OABVqNH0BMOt56BR0JYC0p+T
         6GdRJunw7pjPLPZOCju1u4oDMAkj1ly57sn0d1/GrIhk/u8Fe5qADkIoXACz/kD9VzNa
         XmWQ==
X-Forwarded-Encrypted: i=1; AL+hErHerw1TuCIWYR8n0SzKwyA0knJYD5ktLM/OBA9jQ04UJ1VCbLCWi+77WWpCqoTazgWFtd0hhtUNqBDLbMM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uqa3ehBXIisH/9aEyBUwBiJvrvYYUhlqDeZVaWBG+Hz0eXZ4/
	E3p4WrhzqQ2nSLKEKcG8I5Wy7k06AMiqp/cbTaD4pFFO/djEXnFFb1kIR1gKPSSSMSvQn/h7xd8
	/JsJxYr8v48ZPq5inhIYRIPubMkFP7+/DegIQNlZj8WYRp5qClzTYtqHc854WGQW44lM30WMecQ
	4=
X-Gm-Gg: AZFdTZcoroAmGXmBlD3srtcJLc2T35g1nTik6kKwLD1YvOHKi1gcEwTcqKiPeO+pae+
	XcpDGwdQO3yHUMdzQrRwsGnULZeCmpmUsRjT1oucalk9E6zgJMkAYkhgnVg1pryB6pyE2eIWpGx
	yizXhN8y62nZ8Vo/E7xmlLKQ+w4D/k0ViyEY/1kD7P8WcpSjpxp54l+3P2leA24Z1LNrlicm1+p
	yWM9HXmLadDeEsq6PFlL4VijOOCWqxl460/LsARIBz063W5bHAGcrPua8c3qNqejWgWuDMhlZ21
	VqpGNLEkDfNttxQFLT8HUbwL6m//+V4n+OabEJ9rxwrTl41A1w85s5zxFC4fW7rMx+o491vqxZp
	Yt25+bbNL//v0sRA0O1xcsvHfrDIe/GyN/6AC4jkRwy4jKXUQ1qP5oKhVIrR2kKvvBuqQCZuxZf
	plJ7KxpLxgVcEGNBQqPEZ7mBOQfbQx7Z09G5aP
X-Received: by 2002:a05:620a:172b:b0:93c:a40d:e3cf with SMTP id af79cd13be357-94a8269907dmr1964310185a.1.1796728068213;
        Tue, 08 Dec 2026 03:07:48 -0800 (PST)
X-Received: by 2002:a05:620a:172b:b0:93c:a40d:e3cf with SMTP id af79cd13be357-94a8269907dmr1964304585a.1.1796728067555;
        Tue, 08 Dec 2026 03:07:47 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:47 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:48 +0800
Subject: [PATCH v10 24/31] drm/msm/dp: enable MST on capable sinks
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
Message-Id: <20261208-msm-dp-mst-v10-24-22c4606f51ac@oss.qualcomm.com>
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
        Abhinav Kumar <quic_abhinavk@quicinc.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=6803;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=YbDxOcHL3XLMXF9fdgcvPIrj3VIkkbzhQ8J1OI5akOg=;
 b=dJs0nOScWPHAaVbv56LHjZdDoe0CYhJdCldUB8yOb2HMltl51hd9L6VwCzps20J8BnQO71Otx
 2qoeZjc0vdXB8pZ2DHlCzNJSkTwhA4dXi4YMDaDjJaaJq31chUKhsaJ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX4l8tPhfFWnvH
 1qoOgDmtlbUGLVh39+hChwTt0VXYBVOualT27guGb+KGqSc4DxyH1Mvcr3kDDF22tZW6S5fO5+r
 J3yhxyHwWyGQyRRiG/dRrjA3YOKGA/Y=
X-Proofpoint-ORIG-GUID: IYKe7-aDmmPWBjoln5KIAMztQx-iBBxj
X-Authority-Analysis: v=2.4 cv=e7yT2qp/ c=1 sm=1 tr=0 ts=6b17e505 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=7j1SYuFnmNb8ZMggdUIA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: IYKe7-aDmmPWBjoln5KIAMztQx-iBBxj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX5sJ1fQjBl9eN
 lOKNuDS4Dmz25jZefs6ELByMPcnK2/GrIF53tT+8OaYansqguhi4//J5bDnUIXHZn1hKgyaxYOU
 vu1hRkwis0Xh28RKIfFYY9DNtlNjrmlFA0Rx15iUKQXtXuSeR+wOE7Q4RI8Lf7kHU1rz4Tw/ez6
 T8d5zClu7u+auS1RN98NLWYDfbIlw7nrHvgvHhf/0dDD4134O+napoIz8JXhCjMjy2zUrjYwcDd
 KRKuM0Zvc9UYsAYdZ+RtyFDSuEyZLN0t2PxsqIPfEP5mMon4t2aZNlWVYIdx1JSwPngkrrHQwww
 R3TrMWOsN+OVTc/Voc3wPMmu4SegzPe6KMsz05riUN0PCd2DNMXDGFvydEjkLpp960WULmO0RMu
 BbG/D4Awz69H0GZDQzafI3pooLNX4xwO8l5oooB5KzSFDVhm9mr78hJGXV+xkZRdR0HXuJKyfzn
 TB7VRWVorjnPTh7JLWA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 phishscore=0 impostorscore=0
 suspectscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

MST topology discovery requires the sink to operate in MST mode.
Enable MST on sinks that advertise MST capability and are connected
to a DP controller for which the MST manager was registered with more
than one stream.

Once MST is enabled, downstream sink discovery and EDID retrieval are
handled through the MST topology rather than the primary DP connector.
Activate the MST topology manager on connect and disable it on
disconnect to track the sink topology lifecycle.

While MST is active the branch device can still send sideband messages,
such as CONNECTION_STATUS_NOTIFY, after the last stream is disabled.
Reading them needs AUX, so re-initialise the PHY instead of shutting it
down when the link is torn down, as is already done when the sink
count drops to zero.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 59 +++++++++++++++++++++++++++++++------
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 15 ++++++++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.h |  1 +
 3 files changed, 66 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 7357f20ada69..e99d18ceff44 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -14,6 +14,7 @@
 #include <linux/string_choices.h>
 #include <drm/display/drm_dp_aux_bus.h>
 #include <drm/display/drm_hdmi_audio_helper.h>
+#include <drm/display/drm_dp_mst_helper.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_panel.h>
 
@@ -270,10 +271,37 @@ static int msm_dp_display_lttpr_init(struct msm_dp_display_private *dp, u8 *dpcd
 	return lttpr_count;
 }
 
+static void msm_dp_display_mst_enable(struct msm_dp_display_private *dp)
+{
+	struct msm_dp *msm_dp = &dp->msm_dp_display;
+	int ret;
+
+	/* Clear any pre-existing MST state before enabling MST. */
+	ret = drm_dp_dpcd_write_byte(dp->aux, DP_MSTM_CTRL, 0);
+	if (ret < 0) {
+		DRM_ERROR("failed to clear DP_MSTM_CTRL, ret=%d\n", ret);
+		return;
+	}
+
+	ret = drm_dp_dpcd_write_byte(dp->aux, DP_MSTM_CTRL,
+				     DP_MST_EN | DP_UP_REQ_EN | DP_UPSTREAM_IS_SRC);
+	if (ret < 0) {
+		DRM_ERROR("sink MST enablement failed\n");
+		return;
+	}
+
+	msm_dp->mst_active = true;
+
+	ret = msm_dp_mst_display_set_mgr_state(msm_dp, true);
+	if (ret < 0)
+		msm_dp->mst_active = false;
+}
+
 static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 {
 	struct drm_connector *connector = dp->msm_dp_display.connector;
 	const struct drm_display_info *info = &connector->display_info;
+	enum drm_dp_mst_mode mst_mode = DRM_DP_SST;
 	int rc = 0;
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	const struct drm_edid *drm_edid = NULL;
@@ -288,14 +316,19 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	if (rc)
 		goto end;
 
-	drm_edid = drm_edid_read_ddc(connector, &dp->aux->ddc);
-	drm_edid_connector_update(connector, drm_edid);
+	if (msm_dp_mst_get_max_streams(&dp->msm_dp_display) > 1)
+		mst_mode = drm_dp_read_mst_cap(dp->aux, dp->panel->dpcd);
+
+	if (mst_mode != DRM_DP_MST) {
+		drm_edid = drm_edid_read_ddc(connector, &dp->aux->ddc);
+		drm_edid_connector_update(connector, drm_edid);
 
-	if (!drm_edid) {
-		DRM_ERROR("panel edid read failed\n");
-		/* check edid read fail is due to unplug */
-		if (!msm_dp_aux_is_link_connected(dp->aux))
-			return -ETIMEDOUT;
+		if (!drm_edid) {
+			DRM_ERROR("panel edid read failed\n");
+			/* check edid read fail is due to unplug */
+			if (!msm_dp_aux_is_link_connected(dp->aux))
+				return -ETIMEDOUT;
+		}
 	}
 
 	msm_dp_link_process_request(dp->link);
@@ -317,6 +350,9 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
 	 */
 	msm_dp_link_psm_config(dp->link, &dp->link->link_caps, false);
 
+	if (mst_mode == DRM_DP_MST)
+		msm_dp_display_mst_enable(dp);
+
 	msm_dp_link_reset_phy_params_vx_px(dp->link);
 
 end:
@@ -489,7 +525,7 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 		drm_edid_connector_update(dp->msm_dp_display.connector, NULL);
 
 	/* triggered by irq_hdp with sink_count = 0 */
-	if (dp->link->sink_count == 0)
+	if (dp->link->sink_count == 0 || !dp->msm_dp_display.link_ready)
 		msm_dp_display_host_phy_exit(dp);
 
 	/*
@@ -502,6 +538,11 @@ static int msm_dp_hpd_unplug_handle(struct msm_dp_display_private *dp)
 						 dp->panel->dpcd,
 						 dp->panel->downstream_ports);
 
+	if (dp->msm_dp_display.mst_active) {
+		msm_dp_mst_display_set_mgr_state(&dp->msm_dp_display, false);
+		dp->msm_dp_display.mst_active = false;
+	}
+
 	/* signal the disconnect event early to ensure proper teardown */
 	msm_dp_display_handle_plugged_change(&dp->msm_dp_display, false);
 
@@ -1689,7 +1730,7 @@ void msm_dp_display_unprepare(struct msm_dp *msm_dp_display)
 
 	msm_dp_ctrl_off_link(dp->ctrl, dp->panel);
 
-	if (dp->link->sink_count == 0)
+	if (dp->link->sink_count == 0 || msm_dp_display->mst_active)
 		/* re-init the PHY so that we can listen to Dongle disconnect */
 		msm_dp_ctrl_reinit_phy(dp->ctrl);
 	else
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index d0cb9f943408..0347a9456d62 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -383,6 +383,21 @@ int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 	return 0;
 }
 
+int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state)
+{
+	struct msm_dp_mst *mst = dp_display->msm_dp_mst;
+	int rc;
+
+	rc = drm_dp_mst_topology_mgr_set_mst(&mst->mst_mgr, state);
+	if (rc < 0) {
+		drm_err(dp_display->drm_dev,
+			"[MST] failed to set topology mgr state to %d rc:%d\n", state, rc);
+	}
+
+	drm_dbg_kms(dp_display->drm_dev, "[MST] set_mgr_state state:%d\n", state);
+	return rc;
+}
+
 void msm_dp_mst_display_hpd_irq(struct msm_dp *dp_display)
 {
 	int rc;
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.h b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
index 7de3544ea89a..4f2848c34fde 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.h
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.h
@@ -12,6 +12,7 @@ int msm_dp_mst_mgr_init(struct msm_dp *dp_display, struct msm_dp_link *link,
 void msm_dp_mst_mgr_destroy(struct msm_dp *dp_display);
 int msm_dp_mst_attach_encoder(struct msm_dp *dp_display, unsigned int stream_id,
 			      struct drm_encoder *encoder);
+int msm_dp_mst_display_set_mgr_state(struct msm_dp *dp_display, bool state);
 void msm_dp_mst_display_hpd_irq(struct msm_dp *dp_display);
 unsigned int msm_dp_mst_get_max_streams(struct msm_dp *dp_display);
 

-- 
2.43.0

