Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727960;
	b=5rrk7emCJWpg0bWrWMpll1rxUlHRbQfpIoeTABxH4E/VZqth0YmZNftRLYzP8M8uaV4D
	 ZiHwW+Fst8Re2HTJjH5cVROUF+/AdvnFYvu0UwG2g3eNwd85mpENKLa5xWHOvlFtAv//P
	 MM+XyJPUpXlhiusdImwZ+3cwnZ3th0lG1svcRJbMz/Qu9Bk2H1cQKzVukGg+XjxMwOdUh
	 CnRa9adI5orvPhcbzuTECYEEfhonjyU3+SFudaHgTXrCz/vtHsThZEUzEBuglhC2OnRH3
	 VvYb2EkKigdyrD1kVfzuDPjezMy+VQnPKEofp56wDQ+Zkkhx08OZkbyLcr7T3kuSP/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ekkj1+WlKgjUxHrMkT3BWzGfroxGLfNSIrK5UvoKGh0=;
	b=t/Oo3Arei5Q/hJsNlnCZlm76iqzb7bNV4IM6otRApbR2NWw0QjaJJGZL5nxjRicOWazG
	 cQFq2cfj1XJD4nogYXlXc8vFpqu6F9Abjn2yA8clh+gZOnLy2A7AfeqZzaIq0WkRT7fcX
	 uoDvvkZBZeYdZINnelObAcI38Uqbf2WGYTvPJCCDkNOWu1Qe2V5Vfh4Wj7/YNK9bY7AOr
	 zBfxKkgS9UI3Dg4m3139FrlGj3vzJKsRU4u2PUrRPdgTrmL25y7kUpOHFr78U6K0tTvgo
	 dZO4qvAIlshuUzqfycRHoKsIsmJNed4WbANGM+q2abaWAEaaBtdlmZwq7RRk/Qg3AGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjBUlz7L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DvzDt0cG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749D3606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:05:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 749D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjBUlz7L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DvzDt0cG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B887HK62872460
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:05:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ekkj1+WlKgjUxHrMkT3BWzGfroxGLfNSIrK5UvoKGh0=; b=XjBUlz7LZVsDHAWY
	1+n7O+5pm/FtZIGbzPYbFHCvX3dh7VxnR6i7PZExE6ICYY79b3GTG/qvPdLujZ0E
	Pl3IpXpFlY6s597C4gztTLHnawiKRbzL4CLrfFrJQmkVkrPq9Ms8TSwWZytgR5eo
	O2n/1wVgHlGh+otZtKzIcdYLURnI+fiUbuUS/9TfahVPUrAujW/WaUiVUHUrrPht
	jjdhNXXu2z71cHcb0Nc9tp18tKPr1ef7AERQB1EqOVgA5kYHPfIctFVp8EM5kVFT
	j6lRHgOEcMr41Hl35ijm9wAYezR9Qp2n6oprTDjV+KUsr04lDKeTETNgmfd+X+5D
	uPSF1w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n8m9e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:05:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so494754985a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:05:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796727957; x=1797332757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekkj1+WlKgjUxHrMkT3BWzGfroxGLfNSIrK5UvoKGh0=;
        b=DvzDt0cGO7j8yY2NrA0C8q95DpD3mg6sa/gFouIn4T5NmNLlanVB81kdTuQiswjlL6
         VJqyL7ShY99XXGg2Bz8l0Vw4oiH1IVF6guF1rzxCG6Ty/VP+v1ZFGKult74aEryMoTjJ
         wbxPDZX5TUm2O8O/G7dDLLBTNlyBN7dDgOJ9GZ0f+QkCn2Kw8yNaeMQ3XkLDJ3nQuXov
         DfmZE3D2L3TpyOc7xUjXNprgyu5CbasIYHF/magNS30X9auGmy8d0uLF5XIVa2FWwiyR
         yYhPKPKSXIbfkJLFSM83NLLnroi2M0tIRdano+TUqKj2Txy1iHlGiS2wNFukcHZqDSYR
         iY8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727957; x=1797332757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ekkj1+WlKgjUxHrMkT3BWzGfroxGLfNSIrK5UvoKGh0=;
        b=YLHOkNNqSh/91UMgX6dkQwGL99HCQoF1lKeAU4VAproY9N1aLkMh2VMPNUvpmsEOcA
         T2007MJOuPFUhwT9J0s5eZalqDkk/gY37Vg4wle3rNa7MDo+vmtFngALhEtzyW/0/MnJ
         WoVl1/LEMH3lVocwRELP7BsgMkW25DjL3G9cYFTChZZ/lKqPSl3j7CvlnO2gpyiqODUX
         Vk+yfVWEJBDeQoq3MVwrPuhif8kndOvJxf/4qEyZHH6yqs1r2YuuMCKGaKRSSXb8Ug5Q
         2KNyuw2FkO1j8WvMFmmVyekge1+02MboXtxuG1eYmd/YKfPZrc5Jw/vh0oaUREPTqQEB
         eWqg==
X-Forwarded-Encrypted: i=1; AL+hErGy7HrDbWQM4MwO8pBfEhqgOxQH2mzBHi0EmZthY1KRlV1S9ZSKOV3eKfl3xuHBNBJqr+Mrv10C5JsElh0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+geZNxMHNxGKxERS8+r4xGV8X+Kddfjt+jd2vhOoP7/RvA4TsG
	NVH/76rGN2ZENtO1lDNWM6ER6gMqFr0V3bzpLL1TG+NjN5A+E8DaClbyQKSoELUDm/0wTgI/koi
	wFP0lDAbCb2MAjjTFl1sZ7ftD3SsYDuzlnSHRFwd5BhYjBqBjKH15jOUlf3XTAlPHm2WGnTSt7c
	8=
X-Gm-Gg: AZFdTZe1vCivastimodeX6V+4Pls0YqHe6D+8EGJhRP+ho1+xmEyCTzV6KWWNPgAH73
	9SSeHPK9A3aU7lIySC9a3icgUNg9xdeEkjyjojnTIjMEMYDBVlhs2lunLHT9tkULJxPdPrL7PpE
	gOCPZ1nPBioXxuRMCn8CYXCF3IdnKgNnXeA0Xx1RVcU18tmkHBTpCZtp9nbO8P+mr9hVwjY5ODF
	8/MgApn/GYQkllS9FQKE+VVvUyaYAjUTI0A70zLGLjygSj/XscxXCqP7FGb1mbiHXPzMGOmt5oA
	Jln+fxXJks2l8BD3QNB3J/Dxh1D6pKaICPCrvbLbmBJpNe6yQmqsTics/jbKPogaGk/c1es9zjN
	QNLksEDSjVo4dw7rrxKMfeL16/kGHX0qLDzjHeLS3466/IpmHqpSROfaRgjXmNfm+b/7TGTB8kz
	zezkqLPjZLxv2nw+HHxu3w1f0Fvjm6ErOE3Obm
X-Received: by 2002:a05:620a:f15:b0:93f:2f37:2e5f with SMTP id af79cd13be357-94a827b79abmr2094819985a.30.1796727957392;
        Tue, 08 Dec 2026 03:05:57 -0800 (PST)
X-Received: by 2002:a05:620a:f15:b0:93f:2f37:2e5f with SMTP id af79cd13be357-94a827b79abmr2094815485a.30.1796727956754;
        Tue, 08 Dec 2026 03:05:56 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.05.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:05:56 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:27 +0800
Subject: [PATCH v10 03/31] drm/msm/dp: add support to enable MST in
 mainlink control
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
Message-Id: <20261208-msm-dp-mst-v10-3-22c4606f51ac@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=2555;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=JS2YBuokegO8BUnehFgCt45WefDveU1tO2L3uDnYoY8=;
 b=AK20jYJpYuIwZmnutM8RxHyd+GQvbMTZKs9YXke0A2HyQowrhUWHeqCR9UjHCxFDRw7dOb8/Z
 LvSvXjfKCleBwFaCbNiFKEJhWgAsdAYSCvu8R5Q5U3WV83X/Py4Tng2
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-ORIG-GUID: 7npVuYPEAqsJviHuBhtSc3J7linuagKM
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b17e496 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=GJT6Fafo9oTAj6z5dyEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+38a6botPGhh
 5AOVYOZLa+USjF3HwKZNSerBUSzXi1ybRJi+GiAmB0kQrJxzS3thQ/kaHYx16MH7Wl3OBZgrQdb
 LhLuZCIq0GhStbzjF0tKfkQ66er4Hgk=
X-Proofpoint-GUID: 7npVuYPEAqsJviHuBhtSc3J7linuagKM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX/JBl2THveeiU
 cofGc7eVKwUCG8QQZvWATwt2pEpKv+nlFMd+c1sKb+BQ/mCQKAMwdeqkCjrfPoGwtww7RIJtcRD
 +QYRrZJpmomv1LJoLyWynUQ6Zk8mMX+C6hjrH5yU4bBWKKPCUs9VQF/j/A2+jRoDu7i008aNEvH
 CtbMgBF7WWuu7ZfCeqCfOu3pIu2iT3LUjYLbwWv+Cq4cDwAhmLT6uWN/jTzji5+q9p4hcKG/jny
 kSJE7WV58TqpYSzuh7GZPhgvzCo/XAH4o+0GMZXwMu14gwAtbRgSG8E/LgAaQOZujWAOghege0W
 ekIyBn2FpOJ3YDe8kxzzycsTqNopSM/WisUpfYDZIk8rtIyIooxDGaEsqKuEvfzuR6ARejsB0dI
 pNgyr0hLQgcbBzbaUyloK6C6qvvCp8iRQ+sjjfuIE7h27Yvc5HqJQLvPVbw+Yx5TB+/gP9alKuR
 AgL0h9gBn5iqIpKMh6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

Add support to program the MST enable bit in the mainlink control
register when an MST session is active or being disabled.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_ctrl.c | 16 ++++++++++++++++
 drivers/gpu/drm/msm/dp/dp_reg.h  |  4 ++++
 2 files changed, 20 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
index 86b6e79913e3..9b8332c16f3f 100644
--- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
+++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
@@ -276,6 +276,19 @@ int msm_dp_ctrl_mst_send_act(struct msm_dp_ctrl *msm_dp_ctrl,
 	return 0;
 }
 
+static void msm_dp_ctrl_mst_config(struct msm_dp_ctrl_private *ctrl, bool enable)
+{
+	u32 mainlink_ctrl;
+
+	mainlink_ctrl = msm_dp_read_link(ctrl, REG_DP_MAINLINK_CTRL);
+	if (enable)
+		mainlink_ctrl |= DP_MAINLINK_CTRL_MST_EN;
+	else
+		mainlink_ctrl &= ~DP_MAINLINK_CTRL_MST_EN;
+
+	msm_dp_write_link(ctrl, REG_DP_MAINLINK_CTRL, mainlink_ctrl);
+}
+
 /*
  * NOTE: resetting DP controller will also clear any pending HPD related interrupts
  */
@@ -2689,6 +2702,8 @@ int msm_dp_ctrl_on_stream(struct msm_dp_ctrl *msm_dp_ctrl, struct msm_dp_panel *
 
 	msm_dp_ctrl_lane_mapping(ctrl);
 	msm_dp_setup_peripheral_flush(ctrl);
+	if (ctrl->mst_mode)
+		msm_dp_ctrl_mst_config(ctrl, true);
 
 	msm_dp_ctrl_configure_source_params(ctrl, panel);
 
@@ -2743,6 +2758,7 @@ void msm_dp_ctrl_off_link(struct msm_dp_ctrl *msm_dp_ctrl,
 	phy = ctrl->phy;
 
 	msm_dp_ctrl_mainlink_disable(ctrl);
+	msm_dp_ctrl_mst_config(ctrl, false);
 
 	msm_dp_ctrl_reset(&ctrl->msm_dp_ctrl, panel);
 
diff --git a/drivers/gpu/drm/msm/dp/dp_reg.h b/drivers/gpu/drm/msm/dp/dp_reg.h
index 9263e61c794c..cc74b1ed628e 100644
--- a/drivers/gpu/drm/msm/dp/dp_reg.h
+++ b/drivers/gpu/drm/msm/dp/dp_reg.h
@@ -128,6 +128,10 @@
 #define DP_MAINLINK_FLUSH_MODE_UPDATE_SDP	FIELD_PREP(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, 1)
 #define DP_MAINLINK_FLUSH_MODE_SDE_PERIPH_UPDATE	FIELD_PREP(DP_MAINLINK_CTRL_FLUSH_MODE_MASK, 3)
 #define DP_MAINLINK_FB_BOUNDARY_SEL		(0x02000000)
+#define DP_MAINLINK_CTRL_ECF_MODE		BIT(26)
+#define DP_MAINLINK_CTRL_MST_ACTIVE		BIT(8)
+#define DP_MAINLINK_CTRL_MST_EN			(DP_MAINLINK_CTRL_ECF_MODE | \
+						DP_MAINLINK_CTRL_MST_ACTIVE)
 
 #define REG_DP_STATE_CTRL			(0x00000004)
 #define DP_STATE_CTRL_LINK_TRAINING_PATTERN1	(0x00000001)

-- 
2.43.0

