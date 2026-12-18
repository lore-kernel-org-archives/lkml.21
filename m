Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597422;
	b=YUUtMZcsx9rHReX4ESjxY7fYl74aX1ehWdfKs6Mw57DP2olfY/uRQci7FxGNxs25b+iJ
	 n0+eZkx/3HjrYbqsu8smKpySdNMkVzFFEGlwlSDDL+Oi67Bbli4jgDqyGIJ51+rjxfSJM
	 Wb+4z/T38u5VXqx+N2HByvBqeZ4L8RXfpvstBx504N3kZSUlznbTVRaN48JkbUqsu6H5C
	 gkpSA0OeETO0sYaWAod2os64kqzeeMxboTaNchcFZCGg5YTuEvR36EMYM9boPqEEZ8jS9
	 aBKr1tgwXO5t3UGAnUfdIAZVFDtZo2QAAM6Z99mxTJw9stzZ8a3raQ9UgYuwTdqJWsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597422;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
	b=BiVr6DIYwhixybvfStW9EPyzNUFhtZYhwfwgdmduqhgD8Fzsa7Qn7wiOi7ZAVdBtvqiT
	 //J7WDvzoDgkp8cS2TWnHbT+v/OVuqGwVb27zoXpJ/zm9t6JxYaLlVY+W1jkJJH/oZwve
	 MMP2rOFTbL7wI5KGcTBubiaGpJFXt/cti9cEMksQ8FT7hGwviMXG6i3FMVSCRSHwwqqNf
	 9GJNou+EbfN8UkhUBu1n3pSzBh9u8ofTq3Zq2JzJEsmlGdRygcOAhP+dNMm87DDvXHJc8
	 XR2cIJzgpxH3vzw7QOHePKQRcS09fM8PeMAgdrrBGDzDe1k6OTOwnGEzf1l6HljY1TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CN2LCegw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEhu+IbU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58987606A681
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58987606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CN2LCegw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEhu+IbU
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsZt2075074
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=; b=CN2LCegwaC3u09UK
	I0Xk/VlA8MRx1HJvmW7nVN50tg6Db6yxIwuCBDunIqXhvHDPWANujNGqeSdsKEaG
	UIIdmQ1hb0CI8oCLOnBE+YPyUvGt9b8qDrcpaa67sPdibz5PmuxjZlpMcMztXaoC
	d4OQ4EaCJct3bJ4EWAPEuXGQVs2dduzrKK35JQJVYuVdjF83qA7ZKVg6l9L7ZTHv
	ZeRqwHNzFHyF6E4kOFKX/uudd1ANOvLEemDw0uSeIowi1rFE4MjDlGN9m7fxwMQr
	d6GPBeyF9j7WC1hTHCqEsU5beLz6MwdsHJ6JSdYC5Ksdc3RvsPlOlbaI+vP2Gh48
	Z6FLlg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5abx5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:58 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1a5506329so4581445ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597418; x=1798202218; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=CEhu+IbUqGf3T7UjMTlObIKGi24C8CQFbRfU7mOTtE1gh20qU65nL0pggHn9ZOvX8J
         HoE398G7t8eeYXpLwfdXjX10D5WeIyRjcCH9IccW6DHp3m6pTEy2l854UmqYW4bVwGdY
         21jKQvCD+FPTQdTo30R2asbwMi8XoM/PkSTvmZo8Mj5CyjIM3EZC+nbUaAwhDN8r4uH9
         e0tXhZ5/FHC65DRIB5G5KgNvupzr11MQXsVwRzv50K2nVOe0jXJ0jXOxOcav22MIDehi
         uR2WO658352SO4n3gKSRiryzHXfijoRtCiRPC9tlWzC7rC/lHGwguXqB9QH4scaO/JFx
         HhZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597418; x=1798202218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9uLH/DVBGZ3iZ6mJgagy17kDT1t6xOIFma4DhpajlE=;
        b=kK7NTjifNRxyjwSfVtRdPUBIimPJpBlLNNdaT9es0SL94PGuHuubLHIzKOSEkh9MpZ
         yKi6mBAO6nv1HxSlQu3v42jYr7odXNs2BwkWhY5zfkzFMRlmFHBW9uSvvOxiVbx0ovTd
         FPkNu1BGjfrUPYf/M62DI1pEYBNH1BZp7H+TJjyaSFIcjFMYn/dmCt3w0FHKqXbCg8dM
         t6gSkamCjjdHOV1S1OY3gOas8wUp6PYov7IYK/zBvFd2peV0d3HMlATsYlImEtBVHBbP
         6tmJcq7Xoy/JHtdUz5O0MneQsDbE8k5iQXqsgYD2xOYmv4Tj0UxcXkkXT7mIEvcOauLG
         QYBQ==
X-Forwarded-Encrypted: i=1; AL+hErE5sWDqpKGvdkzBilspo8/oHXktJhCn12zBItNGC3pGt/pIv4PShh+zsnUbfIlYtemR+Nz9RwlvHf4JYYQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbcjU9999GjI5W1yPMHNGzSZ9Td2dSLyrfhZqPk8eZbqEiqmIV
	1TZHzmYlXeFKZlXbNNwXzjo9N5V/XVBg2j+3VUDVlX9r6C9Y1pu7fBwcr0wNjD0jqL5OyJ00IYu
	DG7EgokZ6UfIwvbyjaHJ2b5G2SlWm4poz9HCRz2S+uaKFLyM+9fZ6olIKH3DG2osnuJs=
X-Gm-Gg: AZFdTZcwKyZe5yJ2dQWbvXIadnHEHw0yf1Xil0fUiwG06Esw7pHjA1SO8vVzUyDz7ep
	SWRRXfYgY/mIleALksMWD+8tEKeP+I5nIaDLlretk2XvJ96hMjJO8ZyJLOEciAqXCxjkKxEAVmr
	taJu8eUsvSvLT4XiBqX8wEyPKB18BWGm4WezZmimLPRoHI2U0DiMN4ZTVQ3slM/EN1sy56mRXAw
	bo5KBPuFlE3HUM6n6tyXSMf6Gj/4SNi2vNdQMu76uN4Rb73H1j2CZP8s4cU89KxgEBMhBqEP+RI
	R3oNh27SVLErow2ioqzaSTQ8n76/Wvjh2IwhI0rtOkNTJzZ+TjkaRTQTZLnZND93QprkHg9vvqy
	XPJtRqTthGJOdhPZHza1pMszEZ5Y6jimtPJDgAbpQfbU/J2M0h4TsuMtdbwNo/Q6YGe5znNb8Uu
	yZ6COCAtnYBms=
X-Received: by 2002:a17:90b:4f48:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b97000836cmr3114478a91.10.1797597417823;
        Fri, 18 Dec 2026 04:36:57 -0800 (PST)
X-Received: by 2002:a17:90b:4f48:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3b97000836cmr3114432a91.10.1797597417313;
        Fri, 18 Dec 2026 04:36:57 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:56 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:43 +0530
Subject: [PATCH v6 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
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
Message-Id: <20261218-nord-drv-dt-v6-8-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=RvPNO+KwTrTfKoqbRpwW8qqFMx7Lx6FmIBXHmSwlWL0=;
 b=fwuoHIGb5QMxKr4P7gMjSUrDENQILoc6oWMLEDwnJBXeHfZAGy+GOzZRiPoNWN54mSCtjffAj
 /FvcVE7nftVCP0F++UMYWoihJ8fT+6adKI2jRiBH2jLReRsBlCz1Gi2
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXzZBYlunMS27u
 eeWG1fRbsvfllGtcRA8M1Pttr+jkeWiPBitgDVFGlP33V0tFiR0bZ3v8JcEflM9mSQfe6hQD4Cw
 dWJp+pSghFxtdXFeITzj0Fj7NQIXjhD/pr2i5gxM/2KSygqX2sclEezm52FdGcaAW+o2hFNB8Ay
 6PrEkmy02kVTB3z5tbNHpswTDD8zVqPOixnlDb2JE+KD2djT+J34R3vAK83G6AUbSTyeq1e1JTu
 Dpw5wt/mXRLrrZXi2UA6oop4M3TY1Dp8JfpNTqWebYvBci6ny39rzj2t9dNLLWhFAtCjCXXDi3u
 n2aK9buqi5zroJvSnUPXjR80oCyziTXU1AkogDSs3hEZ1jocSSzlz2oKhxh9Dm/aO/rsGiZaQUt
 kL8eEZi/Rzk8daXZZLRYGdzOK0/nA9zhQsNEmdkI2cyl3TnkEizTg2EsRePMCCpPESjNnjwa9ym
 60KMx2YC0E6R7AXzDtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXxmq8FYtYE4nR
 v1TChLsFRTP6HdGQwWekCUIdR/bUDDeOWBKiPT1afQ17L5V3zsT9LcrCiEoOj+pGz5kYw/64p6M
 E+9CITuAvQxVvKSSIbas31enAG7ajKU=
X-Proofpoint-ORIG-GUID: Scb5gxkhuc8au4HnJTpzh9mlGacTnQq-
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b2528ea cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: Scb5gxkhuc8au4HnJTpzh9mlGacTnQq-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord has two MDSS instances, each with two DP controllers. The IO
start addresses for the first MDSS instance's DP controllers are
already covered by the existing SA8775P descriptor table. Add the
IO start addresses for the second MDSS instance's DP controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bea5fc1561e2..f482368d8a14 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -111,6 +111,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1

