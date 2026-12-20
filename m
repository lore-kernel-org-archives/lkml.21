Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773978;
	b=eiBXiRJt5xOiABbFSu7MTv/w4lwfV+nw+1R9O2BuiAkP1wGW/Tq+G9gBTmlvi/aD1UmO
	 IjiaShoLXm2pihrwaj+pTlh5BuVib3KXUzVl+xY2J+yq6ADbtGt91ACpazEDmhEG9Xuav
	 BHk06AnzsqTDSOaxGdFgpMN5IdeEeW2I6Is093qmJNMydPftehS/QM2kvyIVqnEz4OOui
	 5AoOv63Ioc92HMNtrUzf2eaWvopcChuLhWmcpj1EtpKB1feqH4BFVvoC0kzW8W+eoMDgI
	 YQVOK/cUk18Wiu4/IG6rDsE314lbja+Hul6gRU29JL43WQ+K7cHvb8oFoTBk5HUzJ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1dCht+VnsPsJE9aoqngWRtcYE7srUCrUNVvXgmS7a/8=;
	b=Aj0b691AiQVUEWpqjkch0fgktQJJdB8eoME6OoDCJJ7Qaxf5r8bwZJONRWnX/Tm2N8di
	 oylNcDoyWfGwED7pjJ30KX4BiMa2Vp+sbVjeJ/Fb7C5paQjOd1IcvA6ETzG1Xc1JGw89n
	 SV1gNz7aDGjb6HDNT85y6S/b0g7Av73oFcJKg7bLXLP9+/w/ArbBn/l4wvqpUtSR0Yhmr
	 3p+xoeVeGm9viWonOCR/3eULHWWg2hmoQl40kYzPGMG6KwamfT+TPKIcPH9ripxVbWcgs
	 PrbFGYo/levg/13NWnUmMjdELirafbja2ZAGxJ/VQvSE7WQjzpnG1XsucfU30pdlyxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzLt8APy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jr6x5WZT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC70606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nzLt8APy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jr6x5WZT
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9p3rK4179949
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1dCht+VnsPsJE9aoqngWRtcYE7srUCrUNVvXgmS7a/8=; b=nzLt8APyk4gCi6ew
	1ttWDiuDkHCpix0lvCY7ndsVZ62bVaT1oekKwdllLms7JIArBnQsu/jOQWDeXRGQ
	teI5+MVKRbZ4lpeIfCW+KKCYjjPY2xxlhbHqJBOdMy+CveBT/F/mJDsiRJUS+x3x
	AlMovKNFMWpcVZ4r0RzFXD3Yx5VQqZD0xo3F4MFVZ1edIEZKR56bnmCx5MGTLLJi
	TtryL7nINKmVOV+dvnShXJFMYGjZm0Xa7aQ5dgrhEoxuMDcXs/t40J7vX4GyzllG
	f1YvEWreBM3KqPh9JBLSZUSrl18CFwYBGeb8zEE7Wq0e7qZGz3pTO8OHFCF2ZQSf
	g3gp6A==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6k9jd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:39:37 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd60e4e8bc3so2556975a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773976; x=1798378776; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1dCht+VnsPsJE9aoqngWRtcYE7srUCrUNVvXgmS7a/8=;
        b=jr6x5WZTppB/US+MoqhSQ+IMap1A3guIBm2Op41C4F/RTahyA+msySP1Qe3RPfkLM5
         GDlDfzc1b5tIqTHoMKa2IjhECJeTal86VOlt5VmIFjal0zk7ZmPhzVbDxdTz32gvYHPk
         a4EkPeb3OUUOwAf9efgKNSZwbIfOxkMKiJERfpfH0ivW7k+nKUzTvPJLQLiT2Uo4F0gY
         9c8Tcv7BMfMPLprQ77WW8+LTnRjfXN0n0NohlCZArVvBBOtKVKAgRyk8vuvXt8+MfEVO
         eBnFf7SurNYT8ArWTd7e5kD3PNRsXVs5IYBcia2R9nNlWBJYtpxIJ8h/K/xEwKidt103
         tV/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773976; x=1798378776;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1dCht+VnsPsJE9aoqngWRtcYE7srUCrUNVvXgmS7a/8=;
        b=m5hoswvrGG6UImCyPp9mKprz3/Mr6JNKgpCuxtqHCGSlla/Kd4WSDb0l2FD/YXoFQc
         RaW6KPCOpANGjR0VfFoSnTLf3jizz5n67vCWKzaLuVjgS9M+oohlQHPzYltOL+Z2WPhi
         Y6C0QxAFDZuUNHytCcB1kf7kZIsvI4W+dJZXuAu0VmlupGWUzarRO6kTbAYXw1BgPLeA
         N6C3DSqLmLy57pizIdHkUDuIrgbWfm8yhWqmL1jB5UAjj6Qloq6t7F+nMYxqAae9jH8V
         0MHXxl/opoCJUhrqjmbuo1UxdykYW1RrHfRSQw+xX28sJB8DSFqRWSYn5XKR4fdXID9Z
         IQ5Q==
X-Forwarded-Encrypted: i=1; AL+hErE0Z5sw6ahNtok4qw2NfLLTdsKlhlABnrXRkiQu+nyWi/ct9roqxuap4u+5n8TOuAZp2bJh5k657o1+uvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/3hhtRaD5bYOJHfcKmAgIcusxtyEDvTZD/VO/21eE0VlF1hHe
	EBEIxC/9W5sYpL2avFl/9Fgeqs5g0SSCoVulOePAOUyA+oSyRwmnunpjfMykK1TstijmNna+IaC
	8gOb+jcvFcelxwVXbWxgcCy+PjV9ITvnp61MP0M3swE0GInVHodSJn3AxSv6IrFquCcg=
X-Gm-Gg: AZFdTZfX/0kv02541U6OLd0uP+8WbFuHpnKkqemkACoxAso4XfdsorsDm66k+qq6vdX
	jqSmguVz4FCs72jD15gNytEczlrVIQ3OetU4iEmbSrlvKxXsQvr6mgfalDZYJWnn11a9YlgFT8Y
	DOlT2Wi+G8t/its9H5932QIR702ALFeocxxacmjUZEq0TrjHUqCIil2dnaBwBSawCJxyKbTY6mf
	AluWbT+8+CiNXFFwVF5NBKfeZufeyR1G1AF53/kVE0xpnjdUITtpIUwFgfzUTVJ9wuOv6ecfEmn
	QYyUghGy9tdk4IIoEAoH4GfSQsZ6FBe41kbZKfk3ZW0YhLgeZWfpSlq8c9+8odGW5sCB9Ray6CE
	gOj/8X0iwnAONK/jPZEvrRj7EMeErYsm8FGL26XohL1C0kOyamSPbQvnQuiMxdqyTSB1dLvNhqv
	fZWAc+hG3fKhOCcv4N0pkU
X-Received: by 2002:a17:90b:5348:b0:3ba:3145:1892 with SMTP id 98e67ed59e1d1-3ba31451981mr2214532a91.12.1797773976377;
        Sun, 20 Dec 2026 05:39:36 -0800 (PST)
X-Received: by 2002:a17:90b:5348:b0:3ba:3145:1892 with SMTP id 98e67ed59e1d1-3ba31451981mr2214514a91.12.1797773975886;
        Sun, 20 Dec 2026 05:39:35 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.39.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:39:35 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:25 +0530
Subject: [PATCH v2 14/15] drm/msm/dp: sequence MST DSC with enable
 callbacks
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-14-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=7837;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=9fyo6SBsSTO7bWiKOPecewhBV3OYh4KaHEajPLIg1Xs=;
 b=gCiPAo5FXV2qkhMgWxK4F4B+NSsSYY76BdwGau/xUlx5Xjov7eCnFXiYlwY2aVtgOgkpkYRRg
 5FXSuEHi6jqCnrVvpMHeoAcY7JMwhImt+LYzWNP8LmXTgU2PiycT3qA
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX7h1NWpZuKcIZ
 M8u6sbXi9l9RTtbkUeibsaSH0NA0onVPVhq22OUIq4aXZm0MLkv7ihmpEORK+5RWwdm3CI97uOt
 C8589OOG4aGJiVITmR995r3r9m51u9EaXnkbDjC1A4LdU1DT2Bp8WUKZQDTg8CjDf/fLeumxx25
 WvjmTNc5xFTAJrDKtQ8vwybTefE9oFWmpXT3VY2hnPUW4irjx5xnUTKFK67jSkhcvIN73IwqMSm
 695co+ACf28u8TVHzEux64IC9maHGFOoYlLmFbUqj92+TUkOyxdPTRvdIXVs1L1JMG6LrrAvRgV
 mHZ85tEeL+4/nfFfTX6JS1mPqPI7k4Im5coC9bVrwjG1aEXZfaQGCfhbH7u1dhoM6gGUxI0Ay7e
 RW9RgnzyfHx/m4RBr2JsLILDpxdyLkGY0typVoAaLTSuJeijaY/t7r4/rUiB2ZqzhOCClU+A7n+
 3/D0RtpKLbI1am9Vslw==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b27da99 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=AfyC6ZrZlBmDB59onKYA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: KhC9QJ9CA1XjFy8l3coJ0kJpo5G8xnIh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX2nLIFRQLckcP
 dGL1NrH+q6jz5iIZbVkTXIZlJVOy+TCizlkgOTzoggzxDJzTNE42pO6RmrsN+Y0dQ0wIcwTzAQ2
 x3LK4es7nZv7WXJENSiD0AQDnv7FoCE=
X-Proofpoint-ORIG-GUID: KhC9QJ9CA1XjFy8l3coJ0kJpo5G8xnIh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

MST DSC has to enable branch decompression after the source stream reaches
the FEC setup point, but before DP post-enable completes.

Add a DP display enable helper variant with optional callbacks and use it
from the MST path to run decompression at that point. Keep the helper
responsible for source enable, post-enable, and error unwind, while MST
supplies only the decompression operation and matching rollback hook.

Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 40 ++++++++++++++----
 drivers/gpu/drm/msm/dp/dp_display.h | 10 +++++
 drivers/gpu/drm/msm/dp/dp_mst_drm.c | 83 ++++++++++++++++++++++++++++++++-----
 3 files changed, 115 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index 8ebecbd082ee..e45ba1b10091 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -1951,9 +1951,10 @@ void msm_dp_display_atomic_pre_enable(struct msm_dp *msm_dp_display,
 		DRM_ERROR("DP display prepare failed, rc=%d\n", rc);
 }
 
-int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
-				 struct msm_dp_panel *msm_dp_panel,
-				 const struct msm_dp_mst_slot_info *slots)
+int msm_dp_display_enable_helper_cb(struct msm_dp *msm_dp_display,
+				    struct msm_dp_panel *msm_dp_panel,
+				    const struct msm_dp_mst_slot_info *slots,
+				    const struct msm_dp_display_enable_cb *cb)
 {
 	int rc;
 	struct msm_dp_display_private *dp;
@@ -1967,21 +1968,44 @@ int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 	rc = msm_dp_display_enable(dp, msm_dp_panel, slots);
 	if (rc) {
 		DRM_ERROR("DP display enable failed, rc=%d\n", rc);
-		drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_BAD);
-		msm_dp_display_unprepare(msm_dp_display);
-		return rc;
+		goto fail;
+	}
+
+	if (cb && cb->pre_post_enable) {
+		rc = cb->pre_post_enable(cb->data);
+		if (rc) {
+			DRM_ERROR("DP display pre-post enable failed, rc=%d\n", rc);
+			goto disable;
+		}
 	}
 
 	rc = msm_dp_display_post_enable(msm_dp_display);
 	if (rc) {
 		DRM_ERROR("DP display post enable failed, rc=%d\n", rc);
-		msm_dp_display_disable(dp, msm_dp_panel);
-		return rc;
+		goto disable_cb;
 	}
 
 	drm_dbg_dp(msm_dp_display->drm_dev, "type=%d Done\n", msm_dp_display->connector_type);
 
 	return 0;
+
+disable_cb:
+	if (cb && cb->post_disable)
+		cb->post_disable(cb->data);
+disable:
+	msm_dp_display_disable(dp, msm_dp_panel);
+fail:
+	drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_BAD);
+	msm_dp_display_unprepare(msm_dp_display);
+	return rc;
+}
+
+int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
+				 struct msm_dp_panel *msm_dp_panel,
+				 const struct msm_dp_mst_slot_info *slots)
+{
+	return msm_dp_display_enable_helper_cb(msm_dp_display, msm_dp_panel,
+					     slots, NULL);
 }
 
 void msm_dp_display_atomic_enable(struct msm_dp *msm_dp_display,
diff --git a/drivers/gpu/drm/msm/dp/dp_display.h b/drivers/gpu/drm/msm/dp/dp_display.h
index b3b1a47de2e7..019b9a580e11 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.h
+++ b/drivers/gpu/drm/msm/dp/dp_display.h
@@ -60,9 +60,19 @@ void msm_dp_display_atomic_enable(struct msm_dp *dp_display,
 enum drm_mode_status msm_dp_display_mode_valid(struct msm_dp *dp,
 					       const struct drm_display_info *info,
 					       const struct drm_display_mode *mode);
+struct msm_dp_display_enable_cb {
+	int (*pre_post_enable)(void *data);
+	void (*post_disable)(void *data);
+	void *data;
+};
+
 int msm_dp_display_enable_helper(struct msm_dp *msm_dp_display,
 				 struct msm_dp_panel *msm_dp_panel,
 				 const struct msm_dp_mst_slot_info *slots);
+int msm_dp_display_enable_helper_cb(struct msm_dp *msm_dp_display,
+				    struct msm_dp_panel *msm_dp_panel,
+				    const struct msm_dp_mst_slot_info *slots,
+				    const struct msm_dp_display_enable_cb *cb);
 void msm_dp_display_disable_helper(struct msm_dp *msm_dp_display,
 				   struct msm_dp_panel *msm_dp_panel,
 				   const struct msm_dp_mst_slot_info *slots);
diff --git a/drivers/gpu/drm/msm/dp/dp_mst_drm.c b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
index 4cbf569d354b..e054a00de5a4 100644
--- a/drivers/gpu/drm/msm/dp/dp_mst_drm.c
+++ b/drivers/gpu/drm/msm/dp/dp_mst_drm.c
@@ -681,6 +681,62 @@ static int msm_dp_mst_set_decompression(struct msm_dp_mst *mst,
 	return ret;
 }
 
+static void msm_dp_mst_clear_dsc_state_locked(struct msm_dp_mst *mst)
+{
+	int i;
+
+	for (i = 0; i < mst->max_streams; i++) {
+		struct msm_dp_mst_encoder *enc = &mst->mst_encoders[i];
+		int ret = 0;
+
+		if (enc->dsc_aux)
+			ret = msm_dp_mst_dsc_update(enc->dsc_aux,
+						    DP_DECOMPRESSION_EN, false);
+		if (enc->passthrough_aux) {
+			int passthrough_ret;
+
+			passthrough_ret =
+				msm_dp_mst_passthrough_update(enc->passthrough_aux, false);
+			if (!ret)
+				ret = passthrough_ret;
+		}
+		if (ret)
+			drm_warn(mst->msm_dp->drm_dev,
+				 "failed to clear MST DSC stream %d: %d\n",
+				 enc->stream_id, ret);
+
+		enc->dsc_enabled = false;
+		enc->dsc_aux = NULL;
+		enc->passthrough_aux = NULL;
+	}
+}
+
+static void msm_dp_mst_clear_dsc_state(struct msm_dp_mst *mst)
+{
+	guard(mutex)(&mst->mst_lock);
+
+	msm_dp_mst_clear_dsc_state_locked(mst);
+}
+
+struct msm_dp_mst_decompression_cb_data {
+	struct msm_dp_mst *mst;
+	struct msm_dp_mst_encoder *enc;
+};
+
+static int msm_dp_mst_enable_decompression_cb(void *data)
+{
+	struct msm_dp_mst_decompression_cb_data *cb_data = data;
+
+	return msm_dp_mst_set_decompression(cb_data->mst, cb_data->enc, true);
+}
+
+static void msm_dp_mst_disable_decompression_cb(void *data)
+{
+	struct msm_dp_mst_decompression_cb_data *cb_data = data;
+
+	msm_dp_mst_set_decompression(cb_data->mst, cb_data->enc, false);
+}
+
 int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 			     struct drm_atomic_commit *state)
 {
@@ -697,6 +753,16 @@ int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 	struct drm_dp_mst_atomic_payload *payload =
 		drm_atomic_get_mst_payload_state(mst_state, port);
 	struct msm_dp_mst_connector_state *mst_state_data;
+	struct msm_dp_mst_decompression_cb_data cb_data = {
+		.mst = mst,
+		.enc = mst_enc,
+	};
+	struct msm_dp_display_enable_cb enable_cb = {
+		.pre_post_enable = msm_dp_mst_enable_decompression_cb,
+		.post_disable = msm_dp_mst_disable_decompression_cb,
+		.data = &cb_data,
+	};
+	struct msm_dp_display_enable_cb *cb = NULL;
 	struct drm_connector_state *conn_state;
 	struct msm_dp_mst_slot_info slots[DP_STREAM_MAX] = {};
 	int rc;
@@ -738,15 +804,15 @@ int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 		    panel->stream_id, payload->vc_start_slot,
 		    payload->time_slots, payload->pbn);
 
-	if (panel->msm_dp_mode.dsc_enabled) {
-		rc = msm_dp_mst_set_decompression(mst, mst_enc, true);
-		if (rc)
-			goto fail;
-	}
+	if (panel->msm_dp_mode.dsc_enabled)
+		cb = &enable_cb;
 
-	rc = msm_dp_display_enable_helper(dp_display, panel, slots);
-	if (rc)
+	rc = msm_dp_display_enable_helper_cb(dp_display, panel, slots, cb);
+	if (rc) {
+		if (!dp_display->active_stream_mask)
+			msm_dp_mst_clear_dsc_state_locked(mst);
 		goto fail;
+	}
 
 	drm_dp_check_act_status(&mst->mst_mgr);
 
@@ -755,9 +821,6 @@ int msm_dp_mst_stream_enable(struct drm_encoder *encoder,
 	return 0;
 
 fail:
-	msm_dp_mst_set_decompression(mst, mst_enc, false);
-	drm_connector_set_link_status_property(connector, DRM_MODE_LINK_STATUS_BAD);
-	msm_dp_display_unprepare(dp_display);
 	drm_err(dp_display->drm_dev, "MST stream %u enable failed: %d\n",
 		panel->stream_id, rc);
 

-- 
2.34.1

