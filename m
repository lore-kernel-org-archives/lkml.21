Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728014;
	b=xCXD1/CH23CS8YwmBQVesMGiGk6vPf9tT5r2r/WyGPTijvLyxxNR2IhRLkw3kQdgawjz
	 4wOFXxsuk33iK/2Dm4xDIoGhTjkcp7pkGTVPt190XFxtzZyZtj4wq+wVVn6ZS8B46P8ZB
	 B3Utb6KyOPcdVF+pBPW3b+zwC/OXKGwHuRfImWOVDUGv2M2mNYyqfFPxL2JoVxMh2xF+T
	 xh15jQXbn5iOXIXzQ3zHfwfLXRuLdyQBgfTCvNbtZxQndbDi4q6sNixILVmi3rFyUoLX4
	 LC5AInq6FHjSjYwtlyOWfV9yIGLaSrQuFPw6cfCKEvTxs4WU3+bVYySV/zasKL1EVTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728014;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xyOr7GfbglHKTbug82jwpYEaHNbwjKtpApKcBsKcXxQ=;
	b=glWpteaAMzuZNupevw3Gda9DLRRu88UPpA+k3sRZpzwGFYoTIRP+H6uodacu7/IGU77e
	 awBqNc2qUCkkASfTxNJRzckoKZpdEYFWYv+MPR6eFUNtIaylmynh1xrkpplg04GTARaoJ
	 6XTA9cq9ef9el2IJVnYl0euUiuzhfzz+/uer8kM6C+PRgbWgXD2cp1ari7m3RGeLT/MCI
	 h/UnPNy9PbYZguXy0IDFpenQ6ObLelpROWKaMm46zoeyzFqAFE7P7f76J+EOJb6opV+tI
	 /e3HPJhOHonKJPRm9MufFlXrMd6ez5QI7BqnBGIUfxb5aqKlo5xsfUsK10pauXl1O0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROUI4AKO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bH+bl6Vm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD139606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD139606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROUI4AKO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bH+bl6Vm
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B865sia1776074
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:06:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xyOr7GfbglHKTbug82jwpYEaHNbwjKtpApKcBsKcXxQ=; b=ROUI4AKOK4wDleMM
	ioJNbUS4dTWJl/H2U1jJVe5pL5o6kWibhxjKQbKsuJCtl/6P6hsM3pC4apLOmjyc
	qjMn0W2IjxBftwwc6gDT1XqyllI0ZaJlbBC1TIJP2uoDphBFmQXfgbQDRpJaDnfv
	f95QJyL/hl7zQljf/aIi2r0OBttWxdM2kSLL47RQzdieLR8ce1Lwkzn0MJvtar+E
	2V550kGRBB8xTwxsbi2K0NcBeDaUgWKQVJZgi2KlXB+fmb6BDwTDykAGpSbMd11j
	BOz/wxrrrSAGvp0IFVC5JPp3dY3uZRAjf2QLPg6QPz7sAq+G0+iwu9hPlCsf9V6u
	Q8K8qQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmaswj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:06:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-946038e22f5so147208385a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728012; x=1797332812; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xyOr7GfbglHKTbug82jwpYEaHNbwjKtpApKcBsKcXxQ=;
        b=bH+bl6VmMr4pPkeQSNIsIlN2z0h+K2Wg05eyq931xjRq4sI1STfXEomsAbkDdy5ruX
         7fYmd0Eu1vZiSa/wlJkED9UB7I+Y4VLoCrTDe7W7orpfy3zX9Ly3vd5azcz3xQIFdbeU
         A3MEoSuWXZGcEQML6Isq9hnT7hL0cmHqswzRca2mGGjgOMsQD3joSscQB+cdb2i5ToTq
         /mo94RsrGZsRQyW1y5UvjVl5+0frBkDnJhAdafyO8k4aSrel+KR2hzDs3TgCeHm9/b/S
         VxRtkOKv/XwnuQjxWkAp4WcMNX+NKSjp8VAIwQOyHWxD6Nrq6pEETTm6Z7Qw6aTYnGxJ
         srHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728012; x=1797332812;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyOr7GfbglHKTbug82jwpYEaHNbwjKtpApKcBsKcXxQ=;
        b=malG8ReIbeiXw8C2FnINitUi2uIpk2gVKmicdduw/vVxN2ebwCKC4r9q+bxAnkJfPb
         fBuzfEc0xJvYPnSdwv6gWDI3MhvdtjXWRSm5JDGBTan0s811lX9/T9cXXn5DM+oSIPuI
         bqBmvvlmPGcQCoAG3IWtOWjK4Eh/2L0aAAlyD3BgLaib72WbxAn9EYS1PH9L1rS9hPgX
         0+n7llJ/92LST3Jo9lVwVdgWt0wSEfy4Jxx4AzBQxFMVDipuR62BTVOZmuhwmEjMBZLL
         rdIRZOZRinYCL8fVgzI1jKBFgvOKXKdRfybGCg7jrkKRDYoW7KLgBs+e6DPT0sUmmagS
         zHIA==
X-Forwarded-Encrypted: i=1; AL+hErGrFUM76T4uYAdtOh2sz1SdEBiPuz9PyGI2xZ1ab6SSCTXFwBhr1/TL58XONFdDZ/rUW64vnhqiDS1tNyg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Mp5d4g0nCn7NDjIPWyz4ROFWN8YTP42yE2wH+1oGKtZh2PCkl
	6g4474g2NMdHlYME5/wKeVMWpZRV+XRRGFFfZij+HRPw3lQ01n0t+byrg25naSQDWB1/hIU0y5h
	5NLKHzHdPUXPevYBQQ8GtLRk0rhn8pUCKTFnuFVWIctv0xPMb2narhXF87J3aeyJE9/y8n06JDq
	Q=
X-Gm-Gg: AZFdTZcagx1oWuBCu1AlJboKCZacL/h5Km6jTHotHYnzBHkhf+2BLEkZ8wFplHCZoi0
	SY470QXA2Ywz490WH5GQ3bwtbGap0zAWI7GgdjY8Be/u+daM0Pr07AAiSUCVfv06pMY/3KpsnAG
	SYm7a0GoGsxW7iFVUJ5Y4bYD6mEF0i6PR7W2BcpgWhfP9L4fx9iknoqaNOS8bLS+EmSxO9vImia
	OJF6h2FbLzzfppGTcfU3+FaihZqjnCWrytq/eXD7HSuug/6Ar6VcSJCFUfC42eGTdDsHa5IY7ko
	j9BjxwyC09JzzbpPPcdPL9DH9KerJbABkCgI38GYRPqXuqpYFXssFp/v3VV34e6KDrjREkqpvXs
	Ke9Z8AzvFUBZ7cccRRx47NSGFtVIOCeeZVPup8wOsXvE7djJQYASG0KpRqxB3f4Wmf1uQEV0eHm
	h7RSTqE6i987qZZ3vn9fP7A6nL2s0h9SHuQeTY
X-Received: by 2002:a05:620a:4721:b0:944:1291:6cd9 with SMTP id af79cd13be357-94a82e069c7mr2161176785a.68.1796728011643;
        Tue, 08 Dec 2026 03:06:51 -0800 (PST)
X-Received: by 2002:a05:620a:4721:b0:944:1291:6cd9 with SMTP id af79cd13be357-94a82e069c7mr2161173085a.68.1796728010988;
        Tue, 08 Dec 2026 03:06:50 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:50 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:37 +0800
Subject: [PATCH v10 13/31] drm/msm/dp: add MST connector creation and
 topology callbacks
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
Message-Id: <20261208-msm-dp-mst-v10-13-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=11337;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=XvAMUHzSONfKiL3uXei2QmoFxC0nND0JO2PbXWYnM3E=;
 b=26/GONB/02Jk6pgpnOXtprzXdl4ijCd4uo/dKYpqs6RqJ2fc10oYXlVJ3cxl/Z1iBVISLqOez
 CH6VxKil3y0CfI2RFAAfrKVPduUq1D0G8MaS9twZpssN84j9EKdBEyQ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17e4cc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=GJtbOMTFraADIdR_4R4A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX4HRnENXwSMWJ
 eoX146c4CjzPdmo6NKgrbT5UWEfnY2BV54X6o8Xp6XBD6zhuFUyFOiFfH5f5ir2l0P1kO1LN/uT
 b7/UHKY9bNgcUzoMzgl/Jj46e3q4gdE=
X-Proofpoint-GUID: Sp4nA35aYZq6R1Sfn_VWpLnajn8H8foy
X-Proofpoint-ORIG-GUID: Sp4nA35aYZq6R1Sfn_VWpLnajn8H8foy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/36W+dSGsjyZ
 Q4YoXNTbwF3wqMrjcxeb1DxguCFAvY2NemEWbTu8b1cHUbyDj4xYrHG91lCpTen7PhXPGjxcVpk
 4u2s3S1mbsiozBb9nIy13wyd/zE32oRl4/SZ3s2akn5PeCar4wF85k3YWiivgA0b2EFCMKd/OhA
 /1LaMq4t3Y81xddrhGRa7eWKK7SgX9LjlnYCZFgGP5nufFjZKmj4d8tS8bng0OJwlmyLsz0YW0Z
 2Z6OlicX39l7T9PpgzH0dyA6YUZWkWKa73SFvzav+lJ7ZY8BOH4FxyUXzbdgbirIhhgGRSw9WTV
 IsGw/qA/7U5RK8hUxsINcaPHRXMSAadnpyCYEHGe/SSCtKDFgCwTSZRo+RDQzvKZ4+wg0yCtEmW
 akjBPKuKeP7Qkd7dGzv8fTjberpqAl5nKVjS17i2gu5D5CmqVRjlwf4cuQkgRgWDmpUE/abxLrB
 duRyigWIeY1/mdCySzw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

Register the add_connector topology callback with the DRM MST manager
to create DRM connectors dynamically for MST ports as they appear.

Each MST port is represented by a DRM connector. The connectors are
attached to all available MST stream encoders, allowing encoder
assignment to be determined dynamically rather than being permanently
associated with a specific stream.

This enables MST sink ports to be exposed as DRM connectors.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c |   4 +-
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 274 ++++++++++++++++++++++++++++++++++++
 2 files changed, 276 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 62f4e6f22923..7a80695f60f3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -816,7 +816,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	msm_dp_display = container_of(dp, struct msm_dp_display_private, msm_dp_display);
 	link_info = &msm_dp_display->panel->link_info;
 
-	is_yuv_420 = drm_mode_is_420_only(&dp->connector->display_info, mode);
+	is_yuv_420 = drm_mode_is_420_only(info, mode);
 
 	/*
 	 * YUV 420 is carried over DP by signalling the colorimetry through a
@@ -833,7 +833,7 @@ enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 	if (mode_pclk_khz > DP_MAX_PIXEL_CLK_KHZ)
 		return MODE_CLOCK_HIGH;
 
-	mode_bpp = dp->connector->display_info.bpc * num_components;
+	mode_bpp = info->bpc * num_components;
 	if (!mode_bpp)
 		mode_bpp = default_bpp;
 
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 1d9d216a2934..94f1382b09af 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -7,10 +7,20 @@
 #include <drm/drm_fixed.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/display/drm_dp_mst_helper.h>
+#include <linux/pm_runtime.h>
 
 #include "dp_mst_drm.h"
 #include "dp_panel.h"
 
+#define to_dp_mst_connector(x) \
+		container_of((x), struct msm_dp_mst_connector, connector)
+
+struct msm_dp_mst_connector {
+	struct drm_connector connector;
+	struct drm_dp_mst_port *mst_port;
+	struct msm_dp_mst *dp_mst;
+};
+
 struct msm_dp_mst_encoder {
 	struct drm_encoder *enc;
 	int stream_id;
@@ -25,6 +35,269 @@ struct msm_dp_mst {
 	u32 max_streams;
 };
 
+static void dp_mst_connector_destroy(struct drm_connector *connector)
+{
+	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
+
+	drm_connector_cleanup(connector);
+	drm_dp_mst_put_port_malloc(mst_conn->mst_port);
+	kfree(mst_conn);
+}
+
+static const struct drm_connector_funcs msm_dp_drm_mst_connector_funcs = {
+	.atomic_create_state = drm_atomic_helper_connector_create_state,
+	.destroy = dp_mst_connector_destroy,
+	.fill_modes = drm_helper_probe_single_connector_modes,
+	.atomic_duplicate_state = drm_atomic_helper_connector_duplicate_state,
+	.atomic_destroy_state = drm_atomic_helper_connector_destroy_state,
+};
+
+/* DP MST Connector OPs */
+static int
+msm_dp_mst_connector_detect(struct drm_connector *connector,
+			    struct drm_modeset_acquire_ctx *ctx,
+			    bool force)
+{
+	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
+	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	struct msm_dp *dp_display = mst->msm_dp;
+	struct device *dev = &dp_display->pdev->dev;
+	enum drm_connector_status status = connector_status_disconnected;
+	int ret;
+
+	if (!dp_display->mst_active)
+		return status;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret < 0)
+		return status;
+
+	status = drm_dp_mst_detect_port(connector, ctx, &mst->mst_mgr,
+					mst_conn->mst_port);
+
+	pm_runtime_put_autosuspend(dev);
+
+	return status;
+}
+
+static int msm_dp_mst_connector_get_modes(struct drm_connector *connector)
+{
+	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
+	struct msm_dp_mst *mst = mst_conn->dp_mst;
+	const struct drm_edid *drm_edid;
+	int rc;
+
+	drm_edid = drm_dp_mst_edid_read(connector, &mst->mst_mgr, mst_conn->mst_port);
+	drm_edid_connector_update(connector, drm_edid);
+
+	rc = drm_edid_connector_add_modes(connector);
+
+	drm_edid_free(drm_edid);
+
+	return rc;
+}
+
+static enum drm_mode_status msm_dp_mst_connector_mode_valid(struct drm_connector *connector,
+							    const struct drm_display_mode *mode)
+{
+	struct msm_dp_mst_connector *mst_conn;
+	struct drm_dp_mst_port *mst_port;
+	struct msm_dp *dp_display;
+	int required_pbn;
+
+	if (drm_connector_is_unregistered(connector))
+		return MODE_ERROR;
+
+	mst_conn = to_dp_mst_connector(connector);
+	mst_port = mst_conn->mst_port;
+	dp_display = mst_conn->dp_mst->msm_dp;
+
+	/* Use minimum possible bpp (6bpc RGB, 8b10b) to avoid rejecting modes
+	 * that would be feasible at the actual link bpp. mode_valid must not
+	 * depend on negotiated parameters.
+	 */
+	required_pbn = drm_dp_calc_pbn_mode(mode->clock, (6 * 3) << 4);
+
+	if (required_pbn > mst_port->full_pbn) {
+		drm_dbg_dp(dp_display->drm_dev, "mode:%s not supported.\n", mode->name);
+		return MODE_CLOCK_HIGH;
+	}
+
+	return msm_dp_display_mode_valid(dp_display, &connector->display_info, mode);
+}
+
+static int msm_dp_mst_connector_atomic_check(struct drm_connector *connector,
+					     struct drm_atomic_commit *state)
+{
+	struct msm_dp_mst_connector *mst_conn = to_dp_mst_connector(connector);
+	struct msm_dp_mst *mst = mst_conn->dp_mst;
+
+	return drm_dp_atomic_release_time_slots(state, &mst->mst_mgr, mst_conn->mst_port);
+}
+
+static int msm_dp_mst_encoder_stream_id(struct msm_dp_mst *mst,
+					struct drm_encoder *enc)
+{
+	int i;
+
+	for (i = 0; i < mst->max_streams; i++) {
+		if (mst->mst_encoders[i].enc == enc)
+			return mst->mst_encoders[i].stream_id;
+	}
+	return -1;
+}
+
+/* Whether @conn is an MST connector of @mst that is enabled in @state. */
+static bool msm_dp_mst_conn_enabled(struct drm_connector *conn,
+				    struct msm_dp_mst *mst,
+				    struct drm_atomic_commit *state)
+{
+	struct drm_connector_state *conn_state;
+
+	if (conn->funcs != &msm_dp_drm_mst_connector_funcs ||
+	    to_dp_mst_connector(conn)->dp_mst != mst)
+		return false;
+
+	conn_state = drm_atomic_get_new_connector_state(state, conn) ?: conn->state;
+
+	return conn_state->crtc;
+}
+
+static struct drm_encoder *
+msm_dp_mst_atomic_best_encoder(struct drm_connector *connector, struct drm_atomic_commit *state)
+{
+	struct msm_dp_mst *mst = to_dp_mst_connector(connector)->dp_mst;
+	struct drm_connector_list_iter conn_iter;
+	struct drm_encoder *enc = NULL;
+	struct drm_connector *iter;
+	unsigned long used = 0;
+	int stream;
+
+	/*
+	 * The core calls this twice per check, and relies on seeing the encoder
+	 * change to run steal_encoder(). So decide from the committed encoders
+	 * only, never write the connector state, and make the result depend
+	 * only on which connectors are enabled in @state.
+	 *
+	 * A connector that stays enabled keeps its stream.
+	 */
+	if (connector->state->best_encoder)
+		return connector->state->best_encoder;
+
+	/* Reserve the streams kept by the other connectors that stay enabled. */
+	drm_connector_list_iter_begin(connector->dev, &conn_iter);
+	drm_for_each_connector_iter(iter, &conn_iter) {
+		if (!msm_dp_mst_conn_enabled(iter, mst, state) ||
+		    !iter->state->best_encoder)
+			continue;
+
+		stream = msm_dp_mst_encoder_stream_id(mst, iter->state->best_encoder);
+		if (stream >= 0)
+			__set_bit(stream, &used);
+	}
+	drm_connector_list_iter_end(&conn_iter);
+
+	/*
+	 * Hand out the remaining streams to the newly enabled connectors in
+	 * connector list order, lowest stream first, until we reach @connector.
+	 */
+	drm_connector_list_iter_begin(connector->dev, &conn_iter);
+	drm_for_each_connector_iter(iter, &conn_iter) {
+		if (!msm_dp_mst_conn_enabled(iter, mst, state) ||
+		    iter->state->best_encoder)
+			continue;
+
+		stream = find_first_zero_bit(&used, mst->max_streams);
+		if (stream >= mst->max_streams)
+			break;
+
+		if (iter == connector) {
+			enc = mst->mst_encoders[stream].enc;
+			break;
+		}
+		__set_bit(stream, &used);
+	}
+	drm_connector_list_iter_end(&conn_iter);
+
+	return enc;
+}
+
+/* DRM MST callbacks */
+static const struct drm_connector_helper_funcs msm_dp_drm_mst_connector_helper_funcs = {
+	.get_modes =    msm_dp_mst_connector_get_modes,
+	.detect_ctx =   msm_dp_mst_connector_detect,
+	.mode_valid =   msm_dp_mst_connector_mode_valid,
+	.atomic_best_encoder = msm_dp_mst_atomic_best_encoder,
+	.atomic_check = msm_dp_mst_connector_atomic_check,
+};
+
+static struct drm_connector *
+msm_dp_mst_add_connector(struct drm_dp_mst_topology_mgr *mgr,
+			 struct drm_dp_mst_port *port, const char *pathprop)
+{
+	struct msm_dp_mst *mst = container_of(mgr, struct msm_dp_mst, mst_mgr);
+	struct drm_device *dev = mst->msm_dp->drm_dev;
+	struct drm_connector_state *conn_state;
+	struct msm_dp_mst_connector *mst_conn;
+	struct drm_connector *connector;
+	int rc, i;
+
+	mst_conn = kzalloc_obj(*mst_conn);
+	if (!mst_conn)
+		return NULL;
+
+	connector = &mst_conn->connector;
+	rc = drm_connector_dynamic_init(dev, connector,
+					&msm_dp_drm_mst_connector_funcs,
+					DRM_MODE_CONNECTOR_DisplayPort, NULL);
+	if (rc)
+		goto err_free;
+
+	mst_conn->dp_mst = mst;
+
+	drm_connector_helper_add(connector, &msm_dp_drm_mst_connector_helper_funcs);
+
+	conn_state = connector->funcs->atomic_create_state(connector);
+	if (IS_ERR(conn_state)) {
+		rc = PTR_ERR(conn_state);
+		goto err_connector;
+	}
+	connector->state = conn_state;
+
+	/* add all encoders as possible encoders */
+	for (i = 0; i < mst->max_streams; i++) {
+		rc = drm_connector_attach_encoder(connector, mst->mst_encoders[i].enc);
+		if (rc) {
+			drm_err(dev, "[MST] failed to attach encoder:%u to conn:%d rc:%d\n",
+				mst->mst_encoders[i].enc->base.id,
+				connector->base.id, rc);
+			goto err_connector;
+		}
+	}
+
+	mst_conn->mst_port = port;
+	drm_dp_mst_get_port_malloc(port);
+
+	drm_object_attach_property(&connector->base,
+				   dev->mode_config.path_property, 0);
+	drm_connector_set_path_property(connector, pathprop);
+
+	drm_dbg_kms(dev, "[MST] add_connector done conn:%d max_streams:%u\n",
+		    connector->base.id, mst->max_streams);
+
+	return connector;
+
+err_connector:
+	drm_connector_cleanup(connector);
+err_free:
+	kfree(mst_conn);
+	return NULL;
+}
+
+static const struct drm_dp_mst_topology_cbs msm_dp_mst_drm_cbs = {
+	.add_connector = msm_dp_mst_add_connector,
+};
+
 int msm_dp_mst_mgr_init(struct msm_dp *dp_display, u32 max_streams, struct drm_dp_aux *drm_aux)
 {
 	struct drm_device *dev = dp_display->drm_dev;
@@ -35,6 +308,7 @@ int msm_dp_mst_mgr_init(struct msm_dp *dp_display, u32 max_streams, struct drm_d
 	if (!mst)
 		return -ENOMEM;
 
+	mst->mst_mgr.cbs = &msm_dp_mst_drm_cbs;
 	mst->msm_dp = dp_display;
 	mst->max_streams = max_streams;
 	mst->dp_aux = drm_aux;

-- 
2.43.0

