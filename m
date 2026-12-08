Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728050;
	b=xAadmxfy1qxl7gVOLOFlT26WnyaFWIl7tsK2IyAJye8bdtuKeZW5RX7Zy9TlfVhLbbEy
	 ETFrozpJRg+IaUPmfiPQmqwxtaVbjSWTMSIGWtfWXEUAEMTQ487jL+rKTY/cWvLGRiZ8G
	 SeqbuSndrDxLoPUXAAduwyySFRhWkQ0qD0WQSEwb+gc7Z+jCxuoqpZqR9kBgTTPW4TmS0
	 /Zh84nQ5SLKQbo/h5Yo9FBL7OMFm8+9MhKmwPYp2i7PDcjbV8vpC7h8+7W2Imp2r0jNDz
	 lfxEuRjcmkfPNDooIdy2Pgs/D6IwVsYyWP8v2I9kHuAd2LGQYhY2kw7XemFXHJOEAxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWeeAvzEiI0dYWT4+SCAfXAQrLpXAohPi4IigJ2qBH8=;
	b=AXWyepd/KYmR37vs6jR9lsNfyKeccC1gWiWhy6MaKFvhoP6X+1APRINJDdHp5cfuiVPc
	 15cvWBrLF4yVHcGqwgvEJMjzG9cKzSsDpnTsOkNxDcVmRD0xe6hahr93MK+yysejH2r1D
	 86/blx0nmkdF1l5bxCPJAPhtFuAfWFcnE0tgsULdKe7GvMRGbuytiHq63wmBcXl7EgyKx
	 rBPzo8iknkwmSCocSD+gfDz/4Yguiy8D0+mldzmZxKq5tIxkiIbtyo1EwxcIwb4Vf8DFY
	 1VaT1B3VhQ+FcIAiIUxp9JpiSDgpt+GviT20Xb1+j3VVnsYM/3OiTWbk3gFGljzNlgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTm1VWfW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEJMEQDE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239C3606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fTm1VWfW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iEJMEQDE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8AhMoP956179
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 11:07:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWeeAvzEiI0dYWT4+SCAfXAQrLpXAohPi4IigJ2qBH8=; b=fTm1VWfW94FZNpq7
	5aQoN/QBg+1+GRT/Q+iNBdF5Q8JyN1ohkXvtFMyzfpdbsu+cBiRXcRq5cOtLqy1Y
	NYiEo7XA/6ZmygLN34/pjmjLLV+9oJ78E3+WqIbooiCfFjWKhrnZ1reB1NMpBuLS
	QyFdhPiQ8NCgLl8Bim5c3s6L4J6w5kmqmAxxXrMk7WUhEUkO6hfDrGPfbHDjMa4n
	VIKUgz6PlQw5FWN1Kqb5/bkLLewue6/l3LaTB/spoBDIW9+KRrzY4EpThCdDtlKK
	95L5+leEhgB/Z4vSuJfMvHTuyXue/4qNjlyMolshuM3Ez7Ar740TXIHJyNWsO4Q7
	okKwBw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctt1n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:07:29 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f2fafeaso492447385a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:07:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728047; x=1797332847; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWeeAvzEiI0dYWT4+SCAfXAQrLpXAohPi4IigJ2qBH8=;
        b=iEJMEQDEHj7B8cAvd7i28ww3hWz0j60/Q0LaGGvoTSFRUl3FwSrhOR9r1Ti2RVUlf7
         sq3E5790NX35PaSaABbge7J9l7w01mVVksvmuOzZS9IZJRhqte4FUR14pRmtJepKR2R5
         x5jzgRxAIxMl8RECnofExVxiijXYO7JdZDA0MwGmD/gMUgClsVZ8LX6tW33lQ++QZNUs
         6w7XbGdFwSGUpoFpzfiLOYpLs+Tp95crleN0vzbbuuy07zaWhzxReL0gkpMbKNBcK4I8
         Hbo+fTAuivls9go4/p5+TD/ewhAAXnRrkQG6/pZppCAKRLbwocpSQDdjoacOIyGL4ewz
         RqOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728047; x=1797332847;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWeeAvzEiI0dYWT4+SCAfXAQrLpXAohPi4IigJ2qBH8=;
        b=HLiP6v0BknMSvVMDy6ggX4GQ75JkN1N4cdMwPsFCuCZ/b4zR5RMrV0zLsgvs7Su8Ms
         /EJn9rI7qBTxkjuri4JN2OoU00VofzxcL2IgCMIpX6KP2RfSjSkpw0HEvmziugGO8uRt
         k1PW6JwXSUJ0mVrrWGnko+O9gB9ZNBSX6mwlV8iIOkF/X2+8+skETuPJDZ4UmPpCBWDI
         fUiJmTZF4vG8VxcC8fLe8HwXZ/fZeJEpjaqQGhaEHwsd90LkIWbto6KqOAxl/38TnZ5P
         y7QEeS7+RFPWW4loqnjlYl/6FAzLqeemDl5I1v9dBVf1deNW2hJwXnGW8KpPYQF4MDQf
         Pf3A==
X-Forwarded-Encrypted: i=1; AL+hErG6KmYq9Qkgr05OhrC2E0BwmQh4pYwjY0mcQGPM8hRBIbOYwq3pGs658ZtjLH6DqLNB2eoU0U7sLfTvLdo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FDXxqWc2OlcHVUNGIk3IN59Yl2u44fcSyz61PJ78S654nLuPz
	24Qdtoy0rqiKLaLzjQoValyMaMZPMlWCME/G0j8UxwdBQYUanI48XPJCzZK7ceax+QGCR0PHrWL
	qAs/Feyatp0/NPBq0yfO1/KzP4XLWnfy348O//sFAcr4+yWXnThcyiIFH+ntUi0FOFaNuFJD9QN
	o=
X-Gm-Gg: AZFdTZcjJk7Euw28026+nDAyjjJXuLhCouT9xrvW6TSaUc1JCtHRpxr9fdL41buWROM
	lRPKOtlEeFCzKEuQlQOxDUNfozq17kOvXXwabgToTq56SMEGH387a5UR/VQk65gj7t37u0yBMoB
	fzXcxVkOhXRh4yJkf8PvaF1ETbC81s+YhC+rVAEh/X0FFplKP9TzKK5g7zqmsV1mNwb6IYvztzY
	wXagl33oOyr5pT/ZjwbOwqWHsE5WwJD3ADGnEtEcXpUa3Z9uV3Pox7HKDv8PPJiTXTdrA1ew1z0
	OmSplrbv/DkOUM9IVo9Ch8GKuK+zb63qacTFRScDB/bSDfDt0wASTYpklalOwrWJICQUKt6x7E0
	s/y7ALSC8SC2k72KVZN/2t//0LAZDvJlpom26uBFuVl3aVkbCcxQU0iUIZUu7NB/Bzj/TlwY8n3
	5bTZhngap+Ja/PjxSng9Z16Q20UllsXSHqERbn
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id af79cd13be357-94a8279b6a6mr2071877885a.24.1796728047369;
        Tue, 08 Dec 2026 03:07:27 -0800 (PST)
X-Received: by 2002:a05:620a:4104:b0:93e:6a4b:3ea6 with SMTP id af79cd13be357-94a8279b6a6mr2071873785a.24.1796728046778;
        Tue, 08 Dec 2026 03:07:26 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:26 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:44 +0800
Subject: [PATCH v10 20/31] drm/bridge_connector: avoid detect-based HPD
 notifications for DisplayPort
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
Message-Id: <20261208-msm-dp-mst-v10-20-22c4606f51ac@oss.qualcomm.com>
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
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1626;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=HJBJMFbxmaK84GQc2GjYqTBTu1O4XjsZ+qruyYOvmEQ=;
 b=SdIKVRkT2VTtXkfiST6yuIO5KjZCGZSRbzTTRn1nUXXYk9wvu9SfOAxICd8CKRoYCmE/oAVFp
 Qw7ApQdWnTDDE+xPT3vC7fjUXgSXctqDp8sQiM40njHy2sj0IZW2QpL
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17e4f1 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=c5AeteMbgwRpADRefSEA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: I3KCnf14BeqG-GWmdnYLW6MqvGSiVFr0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX2rptKNAkh0nL
 BE3xcM0EN3eo7tG9xgoxbIZLp3oR1O61GsriTLOYBA1FxcVKZ4GWmdY64N4j6OsktcUr6KKzBWl
 OXgaLIm/tzYqOK7j0I+KJyxFuMs67DUTcD/jmpcSHoE1F21LWXie5orivM5yFgg32m3Lfy+oT4W
 Bu93HD+nCTDcovmNCiRWFbBxuwkoKJe0yTxa2KIJhQm0Zw9p4UK2umNjLJKvCYBIK2wF4EU5ru8
 ajz4Bv5XfpXB6EYPIVTnvN1nKMIhHBMHA+JobUuzCpnKDbt4a6+LXIQQ1xnhKGXfZ5WgCQtvgFQ
 pN10ZJdIBwZgy6aaAbGHKs1oMZRsRTnuMm0fK0dsUVFU1E7PjofRe3SdKdEABMjxL8h0r/6Yl7n
 uT+GmFL6Xsd9OmfsrqQKKj1Bnu3Yo0ZJCD2rnrVZVHus/JeuIa+zwsoMtKHwsaLY/NVrHDZU7c4
 Du/QFlkIE3Sh9F7QvZw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX9VSJy7sy/qj6
 wuMaJ1ZlY5j5kgYp4jN+3momOW9T3oqAHy0wh7/t3acpJ2MFWu+/AZAAV7xgXHf03JVpj19b+aI
 xuqrIJXp1t6hl+jQPsKonh8Fwb3AjDI=
X-Proofpoint-GUID: I3KCnf14BeqG-GWmdnYLW6MqvGSiVFr0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

When MST is active, the SST connector reports disconnected even though
the physical DP link is still connected. drm_bridge_connector_detect()
forwards this result to the bridge chain as an HPD notification.

On MSM DP, this notification invokes unplug handling and tears down the
active link and MST topology while the cable is still plugged in.

For DisplayPort connectors with an HPD source, stop notifying the bridge
chain from the detect path. Plug, unplug and IRQ_HPD notifications remain
handled through the existing HPD event path.

Preserve detect-based notifications for other connector types and for
DisplayPort connectors without an HPD source.

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
---
 drivers/gpu/drm/display/drm_bridge_connector.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/display/drm_bridge_connector.c b/drivers/gpu/drm/display/drm_bridge_connector.c
index ae76cc17f407..ec2a332cdfdc 100644
--- a/drivers/gpu/drm/display/drm_bridge_connector.c
+++ b/drivers/gpu/drm/display/drm_bridge_connector.c
@@ -315,7 +315,10 @@ static int drm_bridge_connector_detect_ctx(struct drm_connector *connector,
 				return ret;
 		}
 
-		drm_bridge_connector_hpd_notify(connector, status, DRM_CONNECTOR_NO_EXTRA_STATUS);
+		if (connector->connector_type != DRM_MODE_CONNECTOR_DisplayPort ||
+		    !bridge_connector->bridge_hpd)
+			drm_bridge_connector_hpd_notify(connector, status,
+							DRM_CONNECTOR_NO_EXTRA_STATUS);
 	} else {
 		switch (connector->connector_type) {
 		case DRM_MODE_CONNECTOR_DPI:

-- 
2.43.0

