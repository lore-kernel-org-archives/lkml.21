Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597411;
	b=HFYyMkUiGZIcqtthxsv1BsBhIr7UM9203Dp7VXWD02qaWT5qmC9H0lf6xlnH4jcBp5KF
	 0eJDU1tCRsoIwhzf1apZvxs68NVVLRNAJVoDXMNeOkxVbwfZ9JxCHcT9aR4L+7gtPZTNs
	 qp63H8HCH0GF9avoNUHVTpuiN6HXyONw6Gj3DQc0Dq3yQlFkReR2hx7r1JTAeU5OjaaIl
	 v1D1mWORZ7js6Qg+KCsWuLdiALH7YTzv+oSz5RaapLq753Qugl+YoXGa+LSLGz8Yje09A
	 c19/aLsLwFokNv+pn40S9UF4FxVHcplsfBxgYXxwmHN8thikB8F04/qg9+MFMGHE/VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597411;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
	b=TrgX8EW0yvvD1AfpPDPVEhWJHUr4vvwblRnjBlL4upDcsKVAp21HdPJWZyD4xa7yqdq5
	 Q/SEKDnC9xgRYqiI6oRuIVzVmBy2YsxmE6+v5idGyUDRUlfEQmvAOK4RfsWn7mSt5l0xb
	 DUpIJFifucXMgAmEOGxmOs8h67QH43vOPS6I/MVXIhx3GhbfYc6Y1fXzPJYYz2b+Cp54F
	 77E/ulHkHYTTBDJ/If1fCPCvw/5GbjqgWLaKTb4il0+GX8ABKw4VpZIs08lb0PKU7fTlz
	 zNRtC2Ii3LxEMIDo7/b7MaSFz4j8oIAycVH1eRNNyQZ7wPmFXBI7TECuuyMa2yyDIQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WcIgQJIe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YO0SIx0l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4382F606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4382F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WcIgQJIe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YO0SIx0l
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsH52436754
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=; b=WcIgQJIekjo8WEGB
	wg8OAQguBNhiTTuxKY2Byyc11AmUzIxpczLueOCC/Lzy/gLvFMcDtaHEvnTcXwFw
	DH07kzk5H9pWk0Q0q1Z3VIwOE8ePNpjZ0wBiQaAcCi04u4NP5GafFJQ3KM9wEtWt
	VmbKAC9HYCzyBqI6FQ5bZuuRp/nT0KgDWUzrenjXYA+mDCqGDc6avPRBhOZrBjOd
	8WqhG6Q3VOWsHVswsazV2iSJQHsV7/YNobSl+lH2GTgYsaTzQ3jjLWESU74lse8p
	XwzfAmh2UgcY5vzy9KL1Qlo+yKNbvqLDxo4booWn0uiwj8G+9HnTGsovVxD9oLV7
	GQgmlw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2mrs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:50 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so1447932a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597410; x=1798202210; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
        b=YO0SIx0l9z1XHqYd91s4+2V8mS1h+5Q0rvHuKtlS2sm0y7PiP1Y6jkF9hyjXyaCl2q
         kP1aR4n0igJ9ql71iZWjwFGNi+3gHoqoqOB3Kf1hZLYDQFkgPNsEKSRz8ZyUugX4GMIT
         7JsnKTPTcGIO0hbPM5S7jqpoanIvQlB0o0nlnn8KKZhG/cXU79LXb3I/u/IhKzpAL4vp
         147jCmqQSQ96RLg7gpsuVU6Hf3f9WsZ2J5x7r62LuJC25xeXo95sOAcgdeW5dhAD2qBp
         wQRnkJUvU1SMQnVmvz5biNPYNF7+/G+B8LTkH7zNprAqf96MQNAQkIW11NTECOxT2v/B
         kenQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597410; x=1798202210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
        b=SDEjCtHhvYl0JE/IdHRAeqLaQ61mFkoCUbOCxtW/P4xsXFcaTZSVmM0RSSinMRYRkM
         tbOm3/Qi65cr+wNVikBYaYhnkYHxAu4Tlg9D4CJW10euxlzq9l2Cc9+CO+Y7ee0rZkGK
         mpfqaHy5kNn6PTBvwrF1dDgoU+jUkK+ekMtV/KVd922rlyhSTs8AFhD0qhVKxOMh6ZN0
         +L8lCInrSqVvjmN9tfi9d+okFS7hvcikD2MG/iI4qyp64rqA3k/r5xDreIrAd5xRWJ9f
         ooiSZ6VlrwNeriX8OZ3Rwhpksn5RFuy4o7R0nOUzVsiFjv+l98oAZzbF8pK3ZkoJhpMe
         uR+g==
X-Forwarded-Encrypted: i=1; AL+hErFox1iWtGbhlUOYCZEZsD/kBH3ALezBOEafh81wHNMedBJm4eRavoNJ+FFlkWCwZB/f2YoZSyZEv2m0Lho=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWWHbBN1Q0eKEp10PiW9VDHQfQSRqe4HD8Q+mCr+DptXh64iuF
	KrF88VmGSt2SgzUibudk0Njr1dl2tb1s2eEoggKyEEsKefvzPsvLRwGRV/RPYeYVYOWB1qSbS/e
	PwX0YY1xOGRwW6i+RGdpQHhW1St0gp69x+B3OQwlxb++OYyPNRH3r94QIGrU+f2oA/3c=
X-Gm-Gg: AZFdTZcs9MB7QbGlsLewB65jOs4YMwM5EgdJpMiQk702luuZ2rr4YwApJWkg06Mbmza
	A3j4V+fOztJvRvCjoZ+bafcOSmF57a58B7GV62EhJwJwHVnbAQv9uXLlUPjqtOF6iHbMWQoepHk
	HqGFRWVf48U7WOwjSz3ZyxMqnMjSEbwLeGlOnbRssDI/vCSdu2sdk0lIw6avwPeGS9/se51jizO
	rqKo4qSSeMEYv5ZaEWVlHxAgTDtjAZzJA2EeBXgE29z9avWW9d5aRhvhU5enGqrm1KXAweJVxs7
	tzUAibmqmZtdr3ye6eA97O5fHLABYrlngIlS9vG9NAWSfS0Jnxfk6RHYtvd1qTLXApaL09aedgH
	wKC32VEv9Mq53cLL6DeqUlHplcdVcT3ftvLLhyTd3F/MptD3pWmr7gWWzl+4EXSWed8dbF+b030
	7AS5v1IGon5I8=
X-Received: by 2002:a17:90b:2e41:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b970235c68mr4563091a91.24.1797597409705;
        Fri, 18 Dec 2026 04:36:49 -0800 (PST)
X-Received: by 2002:a17:90b:2e41:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b970235c68mr4563053a91.24.1797597409242;
        Fri, 18 Dec 2026 04:36:49 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:48 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:42 +0530
Subject: [PATCH v6 07/10] drm/msm: mdss: Add support for MDSS on Nord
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
Message-Id: <20261218-nord-drv-dt-v6-7-ee40272a9c80@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=S2IQev/pwLj8ujwj5XozVkaYXQb5Pez+20V6ymVyKiY=;
 b=hoDINEdUJczjnDhJejAS/xBTyLxtb3K1XP7mkHxWp76iBIip2ije9scBcCMR1uZQolo40NHz3
 0GM86hQnP59A1xXtsuHAIKXIiIO/kEmhkUrCIyI25p7aKyxT8VaN3Eo
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b2528e2 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX1C3rVm61stgd
 6TgXXNpUvqTcDIMW6iCDC0YqCx2JAxr6pRHkCiupds+HjiJddrZVkGwJvVrjjkUiwukUDSH2rsS
 YsC8Qm5jhLufI9rVn+vkKdtNLGqTcnP+t/Ds1fXD04rsdmSrF1axsznXHVyLDWD3kEKwMsRU+P6
 AlGRgemS3rU3MkOjbX5zjaUO2XbQo84/Np63CTHk5gz9ygjERKdsv7urFz5gmIWo5DtetqHkwFJ
 nbOgYVcDy3tgtlAkhDeqvQgotISff6FBx80h6eu8w+LTl4qh2Tcx69mZmoUsVY9MSwmtVqYzurn
 oOJpalsRLMUJIje38F1o5nmgmwlYljPmc3j0HrYYN4EHiWt7p8UVz/M7+yrBpvUW/qgQRuDtBU1
 ixFbZVXP2Wu8sSsxGAnw3+K6dcWg4k8N59SdK7nC3+x1RfS1aRfIvKu5LBFKw2SAS+DaOTioFqM
 hMBGij1YQSPfgGZ/8HQ==
X-Proofpoint-ORIG-GUID: 7sSMNtTxMEYO1lKpeC23CvQFIT--_8R3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX5p7nl0d7kjFh
 2cexpPWxt+rWsereZ36atd8Sky4JcJwLxnEaI+lrgjGrbutg6WL3SqzkAQjz69Ib49DIcIek9aT
 +eYyH60DIbMO7f/GwlLptJVhVB8bJC0=
X-Proofpoint-GUID: 7sSMNtTxMEYO1lKpeC23CvQFIT--_8R3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_mdss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 8097e8f9144e..9d8a274f7556 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -547,6 +547,7 @@ static const struct of_device_id mdss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-mdss", .data = &data_57k },
 	{ .compatible = "qcom,milos-mdss", .data = &data_14k },
 	{ .compatible = "qcom,msm8998-mdss", .data = &data_76k8 },
+	{ .compatible = "qcom,nord-mdss", .data = &data_57k },
 	{ .compatible = "qcom,qcm2290-mdss", .data = &data_76k8 },
 	{ .compatible = "qcom,qcs8300-mdss", .data = &data_74k },
 	{ .compatible = "qcom,sa8775p-mdss", .data = &data_74k },

-- 
2.34.1

