Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773916;
	b=iAIrOFzSSb2P9XRsQf4QCM4YSvmfLPUsjk4JVDUfV1w7R2AoprSf4xPad6i1NJX11xrK
	 wLr+Yd/DMpYxzUkzA2bQOT55g/ytL/99f3DPUUkUVR9HrcAOxpLaNaIcL7wOxxeb7XSkH
	 RFULPfYmAuWQ23KinKevqgsnEbJhq6TD5ZWwZxDvLF7HtoD0F7q2YOPoJ2c0CVgWHGdGn
	 Ff0A04erDHF85L1XuziSRBYx6cQjGw1UiU6/RCIkl0xnyCLAGs1Lbj7So4sQhzR7pE4YV
	 wjHCc8+c7AD51UKRyrbT0hDwOPjPhRywrdqp93mHq5BAdYrGHWeJDyGEvBgEl06pzjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
	b=2q/CeCJkXHcktbTOC8vzO1sA+6xZtVfEmJs9qc1eFCFX2+blt3jZoNjO5z56VSDd+/2G
	 qc8PDCNE9Q7im4S3j79I2rhb8chXf/3pfUfWWKk3e1KOBbqUkuO5G5nL7hwW+qUitavPj
	 kdjTPXVyBHo8GJCnH9SHYvziFWzH2srD3xiwf4aiamr3mPHqSrYLMf7J5vwNB6bWYhTwc
	 DMdH57XOoKdzYTB6+NJnk/yfJ42zRz9NC+OIwGIG9lnwhEnRuedpZZUp8J83QkTSwZCwh
	 u9QkxSGDnp3ZUYTqnOPo9stNVgh0GCc7gpRM0CX3kDOrp5w4Q/5ec876sZtAJp6mIsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n95pmofd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Q/1iFPL0";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60352606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60352606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n95pmofd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q/1iFPL0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK9pKkL1242510
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=; b=n95pmofdIlRovNM0
	1zrTujODJsQPW0Ab7zVY1SvIZp4+u+By9ep8X7Bv8mLh67N7dgAHGyzngfBlBm6a
	ef9eCQjGKZbyo6kOy1187JY0oKBiQeZXd2KCalpwev94enER4fkVBVKqin4cvtaE
	3ncMtUrvjWSTFcMcHU4+5yz0Kd+nfDaqyASmpjcr/TEpyz4D/qkLWhCMNZyYJL9m
	7/zYhu5OXuMGTdPBEvZ0UJCnITK6787P7Yk+tgy6itTqCV9FJVz2/DO8gYvZjtoN
	3vYfZo3w/VvdfkwKL8Yglj69oWkbdNvyuVwkzxuH7LIEOnxf4QsZfSaoThTv2lDc
	4UwQKw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k30p5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 13:38:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0ac2d8225so31100215ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:38:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797773915; x=1798378715; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
        b=Q/1iFPL021gPxuwKWPl5feMRqYQpeG539Qd6jWOMFr7MEbDV+xau8atwwbpiaWfafy
         rGNDoWzFJ7Yi7WVHrgPvwd1i7HkI69fgbTQHKDBlP7gNwyDO6z9HXm6wv28vf2vVH/1g
         uhnlW3jXKcWyOgzzYliq/qgjm29tKhTI1fw8iL0rsodzb9xsei79EEjEokbEr6GEOziu
         e6qh8j4QMbzhdY6wE+eyT5ew5CvFo20fJqfK/xFfokx5RR3h3rA9PXOgzqtgGT+klAyN
         f2UwW+bCBpWdJaXr2V5YAS5C9SMFh+ZiF4gBeGjDW99c1Zlpkl96EJtShfJt26rzNtuj
         Y8Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773915; x=1798378715;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHp83BQ9qkJbm0MgBDht3Ui21CuJqmCDN5uRJNK+a/Y=;
        b=dPkDohR04sVfZjmTUYKqO6k23olI4X40awGjFjriTwY4dNzmK27FVc6v0Lb1/ZfcEr
         ZAh0hS8sLsucYJS+IwPCXZqAzFn/k8PWbHTRogPrguQ6P8J1WvpePHWRX+pMrALW2Jqi
         HddSRjTnoL6PW+rnVgKKtdCa6bYBzAVZrXZFQiURWbDEp/DSw1uy22Zz76sur4FwYaS2
         eWztiCmyJMr2el+HDUQ7xATN46lUyKA3PNSQRX5w0nt/hQYsryORvEbgkBuCKtd1PnKJ
         uMPG3MXb+9i12BqZho4GXjwNJFbq01IbYIybS+HnH05WbWFLrZd+IbPasLGbwcL25qCf
         tgMw==
X-Forwarded-Encrypted: i=1; AL+hErEd/tqW6qdcDc3/GBaBW67du3KVbo58V7b3TqYnG65WiTqBgAOnYqx7uJrQe8iKZrKz4fGw+KKrCvlm66s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIIfncCIZqThI+nWX2aGcHBLpYUYtwji/QKSDu12q/Y+ihJdgb
	6mjPTouE3aq1jF98sJ1XfcbJzir+VEBXD1ACSUWDYfxEgn/LT+QKyJMxxGDhFUnbh1wIky6NVwW
	4yb5QCv0aPyAj+K+ktItucNIQKtXRraKqa0uO2reOmrnh04ACY9cndscRX1AP3CPYpGE=
X-Gm-Gg: AZFdTZdZSIcN0ZSESegOA+FahMajQLjJv3frWTI2tT0FTOvsS+dCIW/kEn6Af7uQtXq
	puc+9rbOOFOKpOi4ZC5ftA1WrzqF2UIRfIxAXOm4dx5Wfomcf+EGa5++Xw5Fle4JTVQDhpLLviB
	TcW8rJaGALJZlN43Jxal0VzDgGuzOOIQflRtEFpMJTxUEwu1Ajicw//5DsTZJK/ZAhsz8r3Qg6F
	8j45Lv3iPadmz0rrFtyd0f8pw1L6okPDjprDw4VgsucBsOVHrXUcYa82XPZ+/vk3+D+nG3yK9K1
	LcswsC45EslBBrlniIzDXazn10WXiDz7fEdJhzMB4R4uZNfl/L3vdSEqLjl8/oO2ckj9sefUeKI
	CGWcGUpHRt15rc2oa9GqIsuCTgnYKnuHl1IgKF1dwHzCyTRw1FmlnTV087ztbWDgCfI2iqjadIB
	BaVD3GlPj0Jmz4oW3h47Q1
X-Received: by 2002:a17:90b:4ecd:b0:3bb:7416:20f6 with SMTP id 98e67ed59e1d1-3bb74162eb0mr1236400a91.19.1797773914911;
        Sun, 20 Dec 2026 05:38:34 -0800 (PST)
X-Received: by 2002:a17:90b:4ecd:b0:3bb:7416:20f6 with SMTP id 98e67ed59e1d1-3bb74162eb0mr1236380a91.19.1797773914365;
        Sun, 20 Dec 2026 05:38:34 -0800 (PST)
Received: from hu-bkalkond-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm2508152a91.8.2026.12.20.05.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:38:34 -0800 (PST)
From: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 19:08:13 +0530
Subject: [PATCH v2 02/15] drm/msm/dp: read the sink FEC capability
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
Message-Id: <20261220-dp-dsc-v2-mst-v10-v2-2-2b43ad5759f6@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797773899; l=1817;
 i=balaji.kalkonda@oss.qualcomm.com; s=20261001; h=from:subject:message-id;
 bh=+rdDPymy6XVa6NZeP6aTym35v+Fy656CwV8rgZnIiYE=;
 b=hnMQhFs9EcNKhcdeU2Ukj/EXIcTmlZeQ5oN5cfQUt2L9YZeFSgWGI3VBUXUQ2Z/pgGZMEc6Me
 qtSvBGib+PfDgo3pImhPGKNNfgHO7RqwwmUruHMph0DMFtskMJhBiz9
X-Developer-Key: i=balaji.kalkonda@oss.qualcomm.com; a=ed25519;
 pk=U+unGox551qPLS2mzIlN+b5cHksxTMGPnDwePd6KEnI=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfX19u4wKcUMslh
 1E3aQZZAoTUYos38nvzUAp+zXlbNjrp/BDiHS431pkNTH/+kLlqVFhpc7BIx4DwV5kOFK9OHGGL
 UT0o71df/Dddy2VmPjgpBz13vJULnaE=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b27da5b cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=Eivfrg3jw7WDYLyS7HMA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: jivsRlauXAj8a5LoqPgIc-s3Foq-RSVm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA0MCBTYWx0ZWRfXzWtQqvSBKRGz
 K0rOQcjXvoS/5b8MUIgin0Nes09djz01W88IR/mTNbPETioJnhHmjUhg/t4L8CQoGYDZUXTkU0n
 sBCKSsgSBmuEJ8Tnz52SxvHf8SVqLTH+C+nAuHI+UScIt8yRU1rIvbkfL2w/NQq5eHx+Cfi5vuK
 YAAgTT6MleKGnzToH+mZqNwfv4BSPHMoHfqpnW78mkdTv4GyrSywIf/5Qgol3HQe2aKjCeweo2v
 2zmyymB9RFBazZmXLw4zo9AEG0S3zD9rt6XEGEzAkSangHIPzQ+uSNJLnB2oj+o03H4+yNQi7U6
 cd6VNQAh4WHAeDr13rjLCwUmG44mDjPsj6qzDFmwF/BU8YayM7GQUmOa8TH6Bz26kCDOSosAzYb
 pbSqg7lrl9E5NPk1p71+Ot9neu8CTohqP9CVKkXDzggVfOWHnVOcFRmTRGx+Cggo+HNIxfmXdHd
 aDti8kZzmx33S6zYzPQ==
X-Proofpoint-GUID: jivsRlauXAj8a5LoqPgIc-s3Foq-RSVm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200040

From: Kuogee Hsieh <quic_khsieh@quicinc.com>

FEC is pre-requirement of DSC. Therefore FEC has to be enabled
before DSC enabled.

Read the sink's FEC capability DPCD and cache it in the DP panel
state so later DSC/FEC sequencing can check whether the sink supports
FEC.

Signed-off-by: Kuogee Hsieh <quic_khsieh@quicinc.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_panel.c | 10 ++++++++++
 drivers/gpu/drm/msm/dp/dp_panel.h |  1 +
 2 files changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_panel.c b/drivers/gpu/drm/msm/dp/dp_panel.c
index 260deb56a3ea..9205a5a59ee9 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.c
+++ b/drivers/gpu/drm/msm/dp/dp_panel.c
@@ -195,6 +195,16 @@ static int msm_dp_panel_read_dpcd(struct msm_dp_panel *msm_dp_panel)
 
 	link = panel->link;
 	link->vsc_sdp_supported = drm_dp_vsc_sdp_supported(panel->aux, dpcd);
+	msm_dp_panel->fec_capability = 0;
+	if (dpcd[DP_DPCD_REV] >= DP_DPCD_REV_14) {
+		u8 fec_capability;
+
+		if (!drm_dp_dpcd_read_byte(panel->aux, DP_FEC_CAPABILITY,
+					   &fec_capability))
+			msm_dp_panel->fec_capability = fec_capability;
+		else
+			drm_dbg_dp(panel->drm_dev, "Failed to read FEC capability\n");
+	}
 	link_info = &link->link_caps;
 	memset(link_info, 0, sizeof(*link_info));
 	link_info->revision = dpcd[DP_DPCD_REV];
diff --git a/drivers/gpu/drm/msm/dp/dp_panel.h b/drivers/gpu/drm/msm/dp/dp_panel.h
index 7cb9eaeb34c7..365159feb3af 100644
--- a/drivers/gpu/drm/msm/dp/dp_panel.h
+++ b/drivers/gpu/drm/msm/dp/dp_panel.h
@@ -46,6 +46,7 @@ struct msm_dp_panel {
 	/* dpcd raw data */
 	u8 dpcd[DP_RECEIVER_CAP_SIZE];
 	u8 downstream_ports[DP_MAX_DOWNSTREAM_PORTS];
+	u8 fec_capability;
 
 	struct drm_connector *connector;
 	struct msm_dp_display_mode msm_dp_mode;

-- 
2.34.1

