Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727987;
	b=Vhydj2xXLfksS12sx30enWy1fHfbR5k1S2VuIVkk1VaLNjKFRN0Fa3E+lDrQLbgHbVlH
	 +l2D1H5H8+e1ixGBAFjs4qoQ0Gx2VpA6XWNlfRRBzSvccAzW50IghQKK7h+8xDXAcIF6E
	 8YgaPNSxgNm4L+2Qt+9SlliJqMn+rVz64V279EdU7dcyH3TpU1sQlGS/GEAsnKiU2JPx2
	 h9sDK7rQo1bTq8K9L987ky7Ll/pE2WpQCx7GlSUGvJo8kVrzq1XXuN/a//qKyPYa1rVxj
	 aT5W32x0bpZ4TJ1dp1L6bDseEfvDqosd+AQp6bw6GF7Nsmq0M8W2RBfXH7rzVhkj7KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dDYsyjkCmhlU/znB11DPvPRCsbYCQ30Sp1LawWKfPpA=;
	b=JXdRQmunJyDdbywb3H3toNawr9T1H8YU1o3FZHuMBWd5bHCmElnlIephFyWm86jBoXdw
	 jTEz40PUjgCwEk3nO/207vzSaIGpEJx6tTppBd/Tugm1kXhYdLAcTISkqORnJNRhHNaEF
	 oPSKIXSlOu0nrFVo2BjrtpysyUkjS0Z+sfgrWXFaeloRhosvxPNmu00Nsn4MJvE9AY+Kz
	 I28a3I1ts3KIXThY9bzSsmiYtsksWS1pOWRjmWAl1+NxUnvgy3eh80prRN2iG4ZmEZiNB
	 mj/1wcOKXbcExOFFN+Sz/mOYdsfIPuTSVfUagqei1mxrYQBPoAT/7q8YJHHYBUBEbWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nlKbniKi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DxTkhwxQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3F1606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A3F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nlKbniKi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DxTkhwxQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85whiY1775830
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:06:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dDYsyjkCmhlU/znB11DPvPRCsbYCQ30Sp1LawWKfPpA=; b=nlKbniKiwbhyuEIg
	IQZmopZDH+tJRBM6HbqqYrwfV1IOWJpipRd+kbgZNksWA1jZr5kECGyzdmJq6XvX
	LD4sp5fhpavqan0cGoIqnNoPpfpcDIAq7SBYLR7FjQ2kb3tkaTkty0ub1YUXULh0
	BD917oYkXT75A9/c6x4b5WjyIGwr52lKGh52dxd8wqDeL9XKIIjOovhalymDB3Sw
	mD9pigpm8pBSAwFpWD1pNd9pWordhasVNtVKm3pQChHGVvmuiDPHvFxH6CJTd62+
	T1SA+gE2Dvgd+uUVFjYVBN2Uh8iIuwJGtNvOJNqfBrV4owQUAZv/l5majShv0kIF
	zRB+sA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hmasu1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:06:26 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844cb60so163187685a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:06:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727986; x=1797332786; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDYsyjkCmhlU/znB11DPvPRCsbYCQ30Sp1LawWKfPpA=;
        b=DxTkhwxQvPQjJSGKcGoJWJLfMUxn+EYsD2jfMOEuQQpl5bPq0S2m732EltG+4cm0Cc
         N3jChXJZR6afFVq9q0kuWUXd1PwGi9LAiA0KAh0K4U/fiJvAzdi1la0OFuWHyH2mFNgc
         uyCnOnDqCW/1ZOUma8dkiTUANR5PzqzHAfDrxYi10Miby14NvWUv/+ly+fwY43NNZ0kw
         JJaTLW5Gzru8p5lIdfDG3oiOJPIGZ7KNfq25laUED2/o0gbu0GsH7qV9JcQ/RYQS/b4Q
         ySFmoKSoEnd/R45CTm2642GR/48iy3FvoJD+vMuhHAp5jpPkUgazrAZoumr2gY8IFGsI
         zwGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727986; x=1797332786;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dDYsyjkCmhlU/znB11DPvPRCsbYCQ30Sp1LawWKfPpA=;
        b=2v8q7KFLDcw0DfSqBRFMRwG99h4RiZ8mnC/vBZ3osNsKCKWtpa6/T4ALZeEg+kXmcG
         LRJgxS88yAtulmwJxzfurmGrwTQpAzbAoOvmT60Ml2f4RxTibmQI+QcmdZW918hEFIY2
         G9lvxycbqcmaq+GUEp+vZesXToXF7QwLGRWM2FaZprShMcSNQWNfXJ1kHhIDFHkRCjfE
         P3eCOzJxbA1IfKL14GPwqfnUKzb8E0FheKWQ+auxr2kZyyd3j/X6NjNPoLjLYKwLhkDK
         UOxGA/9Un6AHsETZWxzC9Nmzocqum7ur46dF/+cXMJHRNg0oUjij31O6MaOc9RKs5p6s
         f7qA==
X-Forwarded-Encrypted: i=1; AL+hErEN5WBRFNN4TAQB72EbWODz/hS0r6jljWTvc2aefeJrgwSoSZTEbRTpJB5v3Qv2xMWNum+vzUoZocoSGuQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IaIIO9m1kCrJL7xUFMIpxTfT1IjuhAg1Kfvs1yJXtEFx50p/k
	Ei7pEkUyU/e6lzsy9kTYKdb02WEc9fghJ/tJ/uCEttJTsRVk/8it1hWZHIxFNlLYKJwPEwBUeO7
	zMsPteuWaAqadpjM3kE2gtSUwihlkitpPiaXn4zgc+5Irp3G70lJ+GnUx+XCmDqTnT4zsItdKEb
	0=
X-Gm-Gg: AZFdTZeM90JVF5BA4qYTD+muXt9uDzm/jyuxEOJYRSofW0vfuSstXDtSRYSwMqWNIM9
	DkBSezxQVsc3AIEa/l2LpCr2OuQQIvP1xU78WcAtA17/5EmInc4NRw7Fnei++/AxZLdAvjg9z1p
	NnA30kXptYdLt5FJvmmadgmX4pJyojw4iCcWf6IWOg+rbZ1I31tUl9Ao17W3jAFat8SQZaGJRhd
	n3MbI7f6T2owNA+nkWSn4xWlMTxVWe9Y7uLk/VBVSWdQZSGfOoPTmtcuWKQCWk99TdzgtTyAI18
	3tBlv2fXHMjZfGhydXUv2CmcgVh8oJdzWNlwoYu+n+4rts6h6brt6DRnimD8+y3LrrPW2o+0P1c
	COd7LtfxI8NzIYWre3JynyddHgdEo4+irN8Kmy3oFsXrULUpxuyU1OiciKY/yoL5dZin8JgN4c8
	LdjDuFMbEHO9hIk6+i+YrRD8dpZEC9owa2WmyK
X-Received: by 2002:a05:620a:4114:b0:93e:6e6a:b686 with SMTP id af79cd13be357-94ab45f19a8mr373515685a.29.1796727985552;
        Tue, 08 Dec 2026 03:06:25 -0800 (PST)
X-Received: by 2002:a05:620a:4114:b0:93e:6e6a:b686 with SMTP id af79cd13be357-94ab45f19a8mr373510785a.29.1796727984984;
        Tue, 08 Dec 2026 03:06:24 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:06:24 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:32 +0800
Subject: [PATCH v10 08/31] drm/msm/dp: replace power_on with
 active_stream_mask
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
Message-Id: <20261208-msm-dp-mst-v10-8-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=7044;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=RfULEZdEjCmlg9MBlNasIllHAjG40WjpFA9NMzB6OFQ=;
 b=ShKt+86+RigFb7tP/dp1B3l09Hlwe7uNq3ZwPRVaAEV1MCaZs2vKgGjtObVAxbgO7YwGyMsU3
 K6AZl/QHYcFBTZoQB546iKIiY5/JfU2tD9KOeZfOAh/ezjNoLKDcyDn
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b17e4b2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=OPa7gS6xof81t_cfdRgA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX9AwZxHNJV9ur
 dMh7IBZTGXqdBGrOE+HoeZsNaaswFvqbGJxAsaK8jgPmmj3vvhScED/4Ugm8Z1w6WdcI4xAL3D3
 Afih6TSJrrI9lQnoaSSxVvEznHOqidM=
X-Proofpoint-GUID: 7sdTvvbMTQXAEMjaED06d83N_Vt4eVVN
X-Proofpoint-ORIG-GUID: 7sdTvvbMTQXAEMjaED06d83N_Vt4eVVN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX340DyvazQZBi
 SrOZQWeNGM8Onn04HgsB+Gx7a5ultxYpVkN/Y0yTS9YYl9qqEBxljNovxU8PyUi+fY1YZhT3A+C
 sC4axY0Eh0MwGT+KlILhwlsarxhschWD4OGm0zwvsKlwvKKphSMqv54cuSzqbN4L2oEw8pCUyYi
 iLqbwwfnMaQ8p5M57V9xSNiXEuUKD6DROBryiWPpXgKxvaTkW4OZSnjcIRxmb/rd4gD6z0Syr+3
 Frrz3TARU6+e+rqBKIGYHeF4YRihKs79EOdUwnYtb1h0lwLXGKemN29FrFOAtRgKO438jmjDUaN
 uwgMDIJkcogU1NyK5eNsaoXbvHuY+8T8TcXnWRQQVumPsEgHaYqzv7QxGEzo1j4amp3ME0v+OM1
 IAQ8YWlTrICOoBwuXjSr2lXDIZ70liSvRHZDyOA54Otmz6RmYxyBOFlzaaMqtt2vefpWk8HmNWe
 QZnSUM7R77QGTur7x0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

The power_on boolean cannot represent DP MST, where multiple streams
share a single link and its associated resources.

Replace power_on with active_stream_mask, a bitmask of the streams that
have been successfully enabled, and use it to track the lifetime of the
shared link. Link initialization is performed when enabling the first
stream, while link teardown is deferred until the last stream is
disabled.

A per-stream bit rather than a count is needed because two callers ask
whether one specific stream is up: msm_dp_display_disable() uses it to
stay idempotent, and msm_dp_display_disable_helper() uses it to tell
whether that stream ever made it through .atomic_enable().

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_audio.c   |  2 +-
 drivers/gpu/drm/msm/dp/dp_display.c | 56 ++++++++++++++++++++-----------------
 drivers/gpu/drm/msm/dp/dp_display.h |  2 +-
 3 files changed, 32 insertions(+), 28 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_audio.c b/drivers/gpu/drm/msm/dp/dp_audio.c
index 8960f015612d..4828b4399aaa 100644
--- a/drivers/gpu/drm/msm/dp/dp_audio.c
+++ b/drivers/gpu/drm/msm/dp/dp_audio.c
@@ -284,7 +284,7 @@ int msm_dp_audio_prepare(struct drm_bridge *bridge,
 	 * such cases check for connection status and bail out if not
 	 * connected.
 	 */
-	if (!msm_dp_display->power_on)
+	if (!msm_dp_display->active_stream_mask)
 		goto end;
 
 	audio = msm_dp_audio_get_data(msm_dp_display);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 0c02c2f81276..0a88df2bc184 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -652,16 +652,16 @@ static int msm_dp_display_prepare_link(struct msm_dp_display_private *dp)
 	if (dp->link->sink_count == 0)
 		return -ENOTCONN;
 
-	if (!msm_dp_display->power_on) {
+	if (!msm_dp_display->active_stream_mask) {
 		msm_dp_display_host_phy_init(dp);
 		force_link_train = true;
-	}
 
-	rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
-	if (rc) {
-		DRM_ERROR("Failed link training (rc=%d)\n", rc);
-		// TODO: schedule drm_connector_set_link_status_property()
-		return rc;
+		rc = msm_dp_ctrl_on_link(dp->ctrl, dp->panel);
+		if (rc) {
+			DRM_ERROR("Failed link training (rc=%d)\n", rc);
+			// TODO: schedule drm_connector_set_link_status_property()
+			return rc;
+		}
 	}
 
 	return msm_dp_ctrl_prepare_stream_on(dp->ctrl, dp->panel, force_link_train);
@@ -671,21 +671,19 @@ static int msm_dp_display_enable(struct msm_dp_display_private *dp,
 				 struct msm_dp_panel *msm_dp_panel,
 				 const struct msm_dp_mst_slot_info *slots)
 {
-	int rc = 0;
+	int rc;
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
 	drm_dbg_dp(dp->drm_dev, "sink_count=%d\n", dp->link->sink_count);
-	if (msm_dp_display->power_on) {
-		drm_dbg_dp(dp->drm_dev, "Link already setup, return\n");
-		return 0;
-	}
 
 	rc = msm_dp_ctrl_on_stream(dp->ctrl, msm_dp_panel, msm_dp_display->mst_active,
 				   slots);
-	if (!rc)
-		msm_dp_display->power_on = true;
+	if (rc)
+		return rc;
 
-	return rc;
+	msm_dp_display->active_stream_mask |= BIT(msm_dp_panel->stream_id);
+
+	return 0;
 }
 
 static int msm_dp_display_post_enable(struct msm_dp *msm_dp_display)
@@ -732,9 +730,11 @@ static int msm_dp_display_disable(struct msm_dp_display_private *dp,
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
-	if (!msm_dp_display->power_on)
+	if (!(msm_dp_display->active_stream_mask & BIT(msm_dp_panel->stream_id)))
 		return 0;
 
+	msm_dp_display->active_stream_mask &= ~BIT(msm_dp_panel->stream_id);
+
 	msm_dp_panel_disable_vsc_sdp(msm_dp_panel);
 
 	msm_dp_ctrl_off_pixel_clk(dp->ctrl, msm_dp_panel->stream_id);
@@ -851,10 +851,10 @@ void msm_dp_snapshot(struct msm_disp_state *disp_state, struct msm_dp *dp)
 	 * if we are reading registers we need the link clocks to be on
 	 * however till DP cable is connected this will not happen as we
 	 * do not know the resolution to power up with. Hence check the
-	 * power_on status before dumping DP registers to avoid crash due
+	 * active stream state before dumping DP registers to avoid crash due
 	 * to unclocked access
 	 */
-	if (!dp->power_on)
+	if (!dp->active_stream_mask)
 		return;
 
 	msm_disp_snapshot_add_block(disp_state, msm_dp_display->ahb_len,
@@ -1514,16 +1514,17 @@ void msm_dp_display_atomic_disable(struct msm_dp *dp)
 
 	/*
 	 * If .atomic_enable() bailed out - link training failure is the common
-	 * case - the mainlink was never brought up and ->power_on stayed false.
-	 * Driving the PUSH_IDLE pattern into a controller that was never
-	 * enabled times out, and .atomic_post_disable() then drops the
-	 * controller's runtime-PM reference without tearing the PHY back down,
-	 * because msm_dp_display_disable() returns early on !power_on.  On
+	 * case - the mainlink was never brought up and the stream was never
+	 * marked active in ->active_stream_mask.  Driving the PUSH_IDLE pattern
+	 * into a controller that was never enabled times out, and
+	 * .atomic_post_disable() then drops the controller's runtime-PM
+	 * reference without tearing the PHY back down, because
+	 * msm_dp_display_disable() returns early for an inactive stream.  On
 	 * glymur (Snapdragon X2 Elite) that combination is answered by a
 	 * TrustZone-level SOCCP/ADSP force-stop and a silent SoC reset.
 	 * There is nothing to push idle, so leave it alone.
 	 */
-	if (!dp->power_on)
+	if (!dp->active_stream_mask)
 		return;
 
 	msm_dp_ctrl_push_vcpf(msm_dp_display->ctrl, msm_dp_display->panel);
@@ -1535,6 +1536,11 @@ static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
 {
 	struct msm_dp *msm_dp_display = &dp->msm_dp_display;
 
+	if (msm_dp_display->active_stream_mask) {
+		drm_dbg_dp(dp->drm_dev, "stream still active, return\n");
+		return;
+	}
+
 	/* dongle is still connected but sinks are disconnected */
 	if (dp->link->sink_count == 0)
 		msm_dp_link_psm_config(dp->link, &dp->panel->link_info, true);
@@ -1547,8 +1553,6 @@ static void msm_dp_display_unprepare(struct msm_dp_display_private *dp)
 	else
 		msm_dp_display_host_phy_exit(dp);
 
-	msm_dp_display->power_on = false;
-
 	pm_runtime_put_sync(&msm_dp_display->pdev->dev);
 
 	drm_dbg_dp(dp->drm_dev, "type=%d Done\n", msm_dp_display->connector_type);
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index 472429d09200..b163954deafc 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -18,7 +18,7 @@ struct msm_dp {
 	struct drm_bridge *next_bridge;
 	struct drm_bridge *bridge;
 	bool audio_enabled;
-	bool power_on;
+	u32 active_stream_mask;
 	bool mst_active;
 	unsigned int connector_type;
 	bool is_edp;

-- 
2.43.0

