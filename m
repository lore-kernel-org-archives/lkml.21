Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986462;
	b=obI2LOrfr3xpzo6s5DGDCzhnzwS5ZImyxihEX0O25P/cDlLYtdPKALoRsjeOs8ciBIJB
	 JZlVlzaknbuzj9ROKXmd1is8nbFZ30lAhGN1ffB0UL2RAbL8/SK5kClsKey9y58FCKobw
	 5ouGmZ0OZXdVT55oZlCE9pmdwIS9RJkQg/1U2AILdA+3DYw4UK2I/nEHQx3zAdNdflgz8
	 U3JiTXJ7ewv1U87PZPFBGEHSHweXQADHya7v4vxrIpqwNhw9mX8cbBXMdZFP/vCJmzQR8
	 VuQ+sOwHPIvDmPgZpUNNN2gi3W35uhCiAe+r3J2uhnlQ55Z1KNQEJFdfLHxqJyUSMRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986462;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
	b=2YTjtf2EwApalkx+AoGsLU2aB+Ci+zN0Fb5+e9X+KX0dnYxP3bZPEfp8GOfeny2n4q2P
	 dhNq3Pmc/mVP5FMa+nN8u7Du3LKmRQjZPfR+gNUZ+/xoyF6uXG5dyEw5Llu7fyCKFh4tx
	 zUXhFAtem0HN4iwKWdiMjZj5ZVGpAeLUyUfgLGnKwP8/6vHxGgkxy+28YH9EkGWLFpp/g
	 11lzVZWOsS+DWTatcrjVCB97Y1WEIUl8X9N/I8vGN7TQtntimXyxHZ+4P+eniOXw+e+mK
	 K4xDnxGqPth9nsXYumcoLxJG6OMdGvzS16pugEV/82vC5gfMTodWG0wqDe5OF7INTAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvBUZDR6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G+wyULMq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8450C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8450C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvBUZDR6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G+wyULMq
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAFQ074111
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=; b=lvBUZDR6BsABdDcz
	J1SyYvX/PLvzVltTbMWPdQ9HX12Ksb5deQjC+f7iKi1vm+7k8ERKxycDlM8yZEws
	6hyssXkJjf0nuRhg2Ss5uVRYTyemhaJI0UlAfknp3w9ZMfaPbMJ78qxiMXamT8tQ
	nO1kzKsQDtB6BSjMdMZiwyreFn8R02Dnm0Ye1uDWVtEgFYDEFhTq+HkKRAhoCen0
	kv7pdeM0Sm7Wab1sFkNVQREdLB7u/h7anIW5pQWYBpaeSvqUz8P91zp9KZ1GUYDV
	3Jqq2kGBv+KqtiSsz9+WH9LlAXnbo/XqgVcDzvt1QiF/WVdMiU56DAQAi+UHCYdB
	D0Y2Fg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt9101t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:20 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b45655b428so930065a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986459; x=1797591259; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
        b=G+wyULMqcdQvjkxVjnAZkxdV1fHUMqeqdncnxyTexf8QPK0p3Zuq4lI0pgVJEAD+rV
         TLRpk9PGyXxRSg0inG/LBfU+ZokgQmbeIEosC65gvQy16oixNr30o8O0xYg1YZ91Nx8/
         Cprmis1b+j50iPuo28NAPs3eP8/Ra7fJ69sjqEY90l3HTCqsItFbE5dKrxYwrmXktOi4
         FidNebsw2dAOSm2bq2HbPhTPc9oZhkANlSS7Ue/fJu/n4MCwkYFwGvzTjAampuh6UpQG
         p5r4uN2GzLeSzYMTcClZoxct06vkx6a4EAhYc41rGOpGfcpf6m5bcVxHzNvO9dPsGACg
         e1SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986459; x=1797591259;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
        b=YyUAjoAcX08zb7J82pRPapOH2rqYNmO9QnjvO/LDkTjqaosa5IrcJhqOgKXaC0gIZu
         fcCA8KIw5aG48ek5QAIUd6rc8r3MQhdi8wPonvllRcaHGKRlW/z1NHDwV6IOAJQIRafB
         YLe2WqeLBysOPszv/D0bvdnfDb5XgxjnS/fixRqCFHGK1TVm6jby4jj5Uo6ayjUSIpBF
         ZBwBSuPb+5NBix4R7/jtVL4xwhS2rEngDwRzSw+k+0B1Udsssb4cYS2rkB5PjY038ziN
         OVOHwTuYUPOf9nL8Jmlq+PC8u2K/E6ua7L7QVN/gamJPGHKVecbq4D2COJ3g90E/k0L5
         wgTA==
X-Forwarded-Encrypted: i=1; AL+hErG/RrJjbjugYdj6DsrGEj4TS26MFOtf6i8MKySag0+UEUUMAEsqG0BKjXkPkicZEZB4aI9FI5WMFPXFPy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEykwyK9ZqtfQ5svQ+zrWRcxbdlgNLRESD0ksy6NBA6BFRvoX8E
	m79net7oUQ4l2wYxX0Y7sj8OPRcv9D2sd8LjLSrTj+gff0ixs5oBjjQIln2PuO8b+V8dThOf6oJ
	kRXSzJKS5SXWCovDuASbDo4g62vVrPU6R2UMoqqL47eQRyVGGB8sUPFzO8Fzbi/UXul8=
X-Gm-Gg: AZFdTZdOyFcAqtBSo40PWl+xmuqfcknjCDBTzCH7ZJZH1doKTSRWXRQgYNoz7gJAIH9
	5zRmDYq3NYhGFJg1m6G3EgdU/AtYyM2rNOCzgNkdOAP2h0VfKsguHZeKa46Ec+7C9x2vahWiIpc
	V4QK+IASE4zECc9eRZVQHLARRgV23iyFo7jYqIJhwAA01xsX5VtYdcETtFvCvSRuzxlR5ZG4pcE
	qDvKPBUJlp9fdNvbYsjPZ5xTSa8WBir9HCSLoxmilWGyTvXSLUkHIGbQnTfNhxxk3xtub3IFeco
	rXLMmz/BkDmhzCU46k9hBwpefk6N+OAkkTFNoVQ+oPgCma32FjgFjn3eAuNGlZah0TBpQJFE1Pe
	w3oDthQI3eP8FV3hH7JfJtdY+oZ7SGgd9Yx4maaVZSAhJ1XbN2u4mOxcPPEWy8G1DA9sf9/EvYc
	s=
X-Received: by 2002:a17:90a:e7c2:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b8ba856d17mr2094658a91.49.1796986459488;
        Fri, 11 Dec 2026 02:54:19 -0800 (PST)
X-Received: by 2002:a17:90a:e7c2:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b8ba856d17mr2094614a91.49.1796986459035;
        Fri, 11 Dec 2026 02:54:19 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:18 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:46 +0530
Subject: [PATCH v5 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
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
Message-Id: <20261211-nord-drv-dt-v5-2-e33a86730caa@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=rP3NUFIqjFeO+Gf4WIzn9Gx0TXF3uLkB3pDS6a52/FY=;
 b=/Pz18z1Ea+nXMf2jrW3Wp5hKTP7yrTQLci6kgcPzmYpIm8Wa+t3c5Rfgcg1gZ2lJZiw+8NXyh
 sOeU2EZ8DVSDyAOmx4vzJisCOmjdbw/AlIZTGm4GMUrA0fRisThwNH+
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX0CZm+MZSanhU
 iQU6tuca5nfx0EUmb270rhQqJ+g84l+4ylL/fah/jeHeUtWqk4I5GORL3QA/kV4xuQ1IaYNDDww
 G2F86zbb+aZVYEAtqvfU5X+Bq2TwW6g=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bd65c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: g1qNj5jdkkuPqHDOVaIqe7UmsPLmGdco
X-Proofpoint-ORIG-GUID: g1qNj5jdkkuPqHDOVaIqe7UmsPLmGdco
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX81coUA68oDl5
 PTuqcPAIAygjBxiM7JMglSf5xXTxfLRHNHy2uJHF4RdM/6TV/rvFWHYiGSZY52hzAkRKJy1d39H
 fsPKH7vMuHzN7HSGoAwthoFEbZg6hip7PkWoDUylp637AM4dgrU/UCRVphHaUpFhhK9wTKoIsv2
 innfSGbzEtqitYbU7XW9e0eWS0Zl9DQEe9oZ2Stj4KwiMkLq6mwKRxggiL79V2bsmynqZMwP+t5
 JyjKLaOcRSNyg35lcW6MdjfTW5mzJ6XsjQofH51tKinNoNWVOWraCmtUKBS+sHhw9mn1NqT4w9w
 73EA2Sxr9rNOBkLGt62veCEzSdFjwcEpgdRB0plZTAo0D09KB9UdvqpDC9Fnq5vqoDbjdAkENOS
 PsaV9EB4Eck8O7sIlWZu+Dg9wZTm/8len4bOxoOWPyJzE5BlfRbU0kn3DtUg2FGFftN4F3V8FJa
 QbBKFj2Mejj9WbPyW6w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 094a6383bb77..703971a506be 100644
--- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
@@ -34,6 +34,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,nord-dp
               - qcom,qcs8300-dp
           - const: qcom,sa8775p-dp
 

-- 
2.34.1

