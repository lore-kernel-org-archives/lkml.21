Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986503;
	b=thQyQh02R+JfxJJsJoBxrEFB4wjNsE4xsPLr9TQLR7+dKdwdTzoQ7JFc884/Om9MZsUV
	 jlszf1d7WT81+9tesYPfoRAxZDOup9QfwWwJCKQ0CbiSAhgK0vof2203XIiM9zUQ7NlHa
	 yZafr9+AjTfIM4tgb01B7cD/dTBkyUo9IGYQvZ/cH4mJEOEGr490W0OXAefNLMvTAsB1i
	 beCwOp37QtFylymccG64gBS/ahJ5ju2n20jyx3c6mL1zSAokXyp2bODSomFPU+TcZvhFJ
	 lOp0lBI0xa7B918H/bIO8iDTCW3iJ/6oyZnbT+MJij058fd0OxcQiLFSsh0aGnG4obA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986503;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
	b=FlOsBxXoLnQcZHc9uVdt92S6LyxzKvn9iQVzQQLhN0hXcB4Mwtpx8SQKLYSFaFR2Yk4l
	 cCY3ZEiSYRkjl9QVDoyuM779NQQQE65Kr5zlh2xcEUabLAn6s/WExPanc7Noix108nPab
	 8pJDo6BpN9SL8xCayliTwgg6XOotxYC+U7iS8cZWs963hOFV2Etr6rIk2F49OYWnUvLcg
	 hw0kAUrJvO+5GtB9zLKDguwpk4J2I7mpAPDdEyXciVOP96t4nmQSIGgJ4dl4NXigSCmnA
	 IaK+Eb6377SjVof5+59yH2FX3NkFpIzcU61kFJQdpeGcRNh9lnAUKGf07t1swREWC9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xou5r6M2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+B+6g4D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EF3606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EF3606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xou5r6M2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N+B+6g4D
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5kE1483843
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:55:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=; b=Xou5r6M2ZAonRIMU
	lL1H8u8RxEVdu2AdGVGJJ6ADkHPKdaJixcW4OQ5heG9bH6v9OAkM6uQZXKBt5T75
	N2bHSF1b4JxwS9FvcNRzs5OxW5GNoZMHYwUAhc3qaG/cXz+fCBTd85GHAnhW6tpg
	RDuxB91G0jLQAqJxxOdOrq40EaNuGllUDgAfAu3nNViY/oVUB66Hepn9453ShK8T
	odqhgsSh436hVADemN1AD/H+RClZ0qP3nr2hLwb3sVBzaU67L7dk7fMXlYuOHqg5
	Ve/XM6vPWOy4Ds37K0qWBqSPH9eMhyAJk1kR4SWu81+KqYthfdiKGSULNnXmJdlE
	bOSh8Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgxuc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:55:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso728783a91.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986500; x=1797591300; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
        b=N+B+6g4D6blMHr6RNN38m660j4kC0GbZDuZmzqgsh0Ox7IVaXtZiuN20YxoaXy2llv
         gv8Xih6gsVb1zKLzLoK22TuE0oh46kFPR8nk0izF07Dwf8b1Rzq2PPnATi1M7DRndGPv
         Dq94ep5IV0RngH6vxTWbLTpmkMgkRoeLHbhdoRCuPhNp4G/k4x9S9FgRzyYNHDGhnNP1
         WPQTuRGatJskNqzdjQ4zrTNdV7Z1Eqrv3w8jg0y2Sd+1AC5UXYl9Iwc82UG5SJImcwbt
         Q58ytwUbYi34uWOnM9wyDJqa4C4oRV3QKkqCNd6pYLqg9Dwq2VXV9ib9OW4ZsIHFtrm4
         cKYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986500; x=1797591300;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
        b=T3PQl7LfklrrZp/G5ktpDaAcpGLqA3wEBHIJc4x6TtMI6sb9yLfnLvwSOxqSS9r4kr
         LfM6tMuFxSed9HdCmZTrj8TwAOrv5FdP6mMUNA+dPUIYo9+48gPfvCdci+RJUQxhPaLJ
         Ogfhk6pgBDuTHBEjv3q0ME/LL8S7um95awbeRGS9r0EgzAOUoJYa2KcaKdjEfqv+9aW4
         zbyTusZBM+y8AS0m6Tnq9QMnScpw2UsCdr/sPhvztzaWS5dT3Cz6VdMvrtH0NMmSmujn
         A/HtYs9FVqUbBElxWGaDm1PqlZS/T90njIrGth+INzYj6Rtz6DTXGWvOgYXmaA7ZhbuR
         tngw==
X-Forwarded-Encrypted: i=1; AL+hErFC+kEgKXkkVxqZRwMnwoo+skwU7ZiDG6oA7loK1J0SDkdIzD0/DI2zwWkyRNHSc72X0KeemMetAFhDUGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbJiDHf96MA9bE/MBTdwj3XE6BwS5t5PWy8jJBjjDerpP6DB3B
	2AGygZ6jdm+QSI6OyLyvcueJ1mzbyrITYUpRb3kiQ9Wusxsqwb+PYRrc7msirQ9TL+xt4cOKI51
	QD2W9PPSQar0yLhQLOF7dNsVBG24xjAeLoo6N305+vi2xMzBtJafwwTQbMWEHFD8zBrg=
X-Gm-Gg: AZFdTZegeEBWShjb2NHUZ0XfNWdabGPfqVnYYrKT4XF1Z5QJVCsspGBhUfH8es6dZ+P
	MMFZoawRUspzD0Bdt4Z43YUUX9yCMrnMtAMOJFOxeM9o3WkOOloBnhcM4w7Qo+qc2sBbmRR9mfU
	AzwIBar53lgyP6AUfH4Kx5ZW/3PVhApvFbUGPmWJIMvflbw9acj1gyBk3Q9/CvR/71hpKFWRTmG
	ZmlTZTVrihvsxqbZnovrZZdQ6GUowZIptbasuYhYYV0GMK6u7sjm3rmUj0ahZWTZABtHNykotoP
	M74U+sFPCrqDvKVbwfbUrwgTC/MWzuNIDDRo3LHiMo3wqJWoW5KdUar1cCEN+6PDgkGEqi7a/Ew
	Y5w5u1aOtLEh/7sBSKKSAoxxPVSAIsYWxFIPqJaVhRXMt501OaB4P/0C7FuRiKAmqFzCkP1uJyP
	o=
X-Received: by 2002:a17:90b:57eb:b0:3b1:ba59:56a1 with SMTP id 98e67ed59e1d1-3b8ba824e38mr1871541a91.39.1796986500478;
        Fri, 11 Dec 2026 02:55:00 -0800 (PST)
X-Received: by 2002:a17:90b:57eb:b0:3b1:ba59:56a1 with SMTP id 98e67ed59e1d1-3b8ba824e38mr1871525a91.39.1796986500053;
        Fri, 11 Dec 2026 02:55:00 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:59 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:51 +0530
Subject: [PATCH v5 07/10] drm/msm: mdss: Add support for MDSS on Nord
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
Message-Id: <20261211-nord-drv-dt-v5-7-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=TPerpE5ONNENjbD0VpPMST3VE3Vhdc5WPReM48stMG8=;
 b=eHxDFo5oKqZc0RxP698kwZsprmIshOLFdg51wXDz6RKCCpKiit6S+TZZy7dLBBHLrYkq2yBBm
 Wpu+EKvCsWLDnkwhc3XYJzGGfP3VuLRxE3hOWlyvc3yXl3UlK4gGIwB
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: DCh4CbDS4LLpuGsi_yIyncAWokFjfNIh
X-Proofpoint-ORIG-GUID: DCh4CbDS4LLpuGsi_yIyncAWokFjfNIh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX1joiur7cv+9D
 QCVqcp3Df+jiMiZlvcaueJgaNCNlHgm5WTa1Yz+2wh9k/RsIwREm2JDZjWALSKmo+g7atbbNLA3
 v5hhceBuuQXuPYpiEH1m3bdV9RmQ40ieGeofd7mn/iGfu2YeyZWVJEBORhpKCis38N+Y9Mq1QlM
 QblsXt45bR8HX3M9ocl+7Pqn9nJsvmvaibs7Pbv+8jVhF4/hYnzj2cvLCMHHSAlAKl85hK5WKsB
 pUNCs2pUks6scOZsZFUgSVdCbYCB6SH+HGFu38K0TFpklTyMR+uuh1wd3rPpK9nlwFCpJhrD6T5
 S2+ICZY3K6cItSClEgffC203wxoNZ1IR+fK9rfyiAh2VZT7C5VSmvDjDIrX8Qv9kCLQQJSVqdkp
 ypWt67TWe1ZnsqFzbLypw9tHntlxaveiy1F9DZ3kd6yoHkOeNkCqhep/OGjo3cm/1mQojSZ6A52
 8ggE/XJRuR8Wm8rCTcw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXw9meWfTUrvGN
 dFRLes9O1kHUCaX1eTJ54SyyjZ66EBLE4XekZQ+VTFbKDGOUfJECl7RYc/ztEBCN7rg7Kx8GaIs
 XqpvPmqxjtwxHbnNNEN0gGLG9WsIvLA=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd685 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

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
index 9087c4b290db..90bcc8c28dc2 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -531,6 +531,7 @@ static const struct of_device_id mdss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-mdss", .data = &data_57k },
 	{ .compatible = "qcom,milos-mdss", .data = &data_14k },
 	{ .compatible = "qcom,msm8998-mdss", .data = &data_76k8 },
+	{ .compatible = "qcom,nord-mdss", .data = &data_57k },
 	{ .compatible = "qcom,qcm2290-mdss", .data = &data_76k8 },
 	{ .compatible = "qcom,qcs8300-mdss", .data = &data_74k },
 	{ .compatible = "qcom,sa8775p-mdss", .data = &data_74k },

-- 
2.34.1

