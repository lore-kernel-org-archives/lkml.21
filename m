Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597370;
	b=RgYybpznbTv0o4IiFDRvbB3S72DRGigmRggI5YCvduNGwY58/P+t0LYez5OySFGEbV7q
	 elWhIYdmo6D6pa2cPlZ2yb7Xx+wI60LFidiGVqRpbAkwK4ZiHab+zGDZsPZh+Z3Yi83Jt
	 +agc0Q6uMQaIPis4IPtidEaj1ziQJtbVMkzV/m2cASnL345pfvyPAUQHsgk4LOzVo562S
	 WNm25ntwwVoP1VKqZL/g47jk3CDDS5gwQOowQnb2k/57S9lK0vUbKBqLaI/+xjETHrpPE
	 PvA9/eOfqED+B4EWfaldhlwxidYm66Fd5uC+kqKS4sF5bRhTMSlqixuGR3vG+Ljs6rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
	b=FotitK4UnexuVAvWosjNC0NJBH5UE9IWuYScljmpzi+9asut1SmWnjXqw4oq9Dovia2O
	 jl1wMBmopvXGm4sg3XfTg+LbGSMTMafq9KhyDB0dg2vJld8QY2nKmzmiwDm6ysM8zQrbI
	 2Uv7bYUl9Omf45rAYMKxZMy0SGLVleJsL/9XiFZjJo6HuzYKR6SHxUvSl1Upvz13pdcnd
	 we/QNyIkKWuNERkh095Bpl+AlR77wflVwbmhBGJ5yNyEAODaVmiBB2rDZCREARFg8Pir+
	 W7J9kJN7Y6E8qBjlM49vlO7yg7bO4LOxC9BhfhuCx9C6K+y5tEQYWLT+SK3s8yxHdHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dw6ggDvz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L3beuDMr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CDBF606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CDBF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dw6ggDvz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L3beuDMr
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg4OC173459
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=; b=Dw6ggDvzJcg4uuL5
	YjelwxGiHOa3g4Lfmc6+MaERGxQTwvB2DLShPtL109kjXELiHh7++JNcLzKd3H3b
	Y9zVaA9ivDoKlHCf7as0MWdi9SP66Z50fS4iLHwAcYOgMW5zSdryhvhGjr3BJ2qN
	hUy/DmQKquR/TCERfDknmYeM4EbToWGk9Mm8xvOl6wS/2vS3li6PlDkJV9+nqGI0
	CwZOqEy/UFs6xD/3QfW7IaXW79TP30nC19rF6BT1oToIlLcOQb6hv8lLYp3J62et
	MvNhtdrdIFUBXQqMXz9TJFEcHPwdTVJ6JzgwK0Q7mcPASdX2LPdEOAQqPglO5yLC
	xsV1lA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vsuc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:09 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso1823235a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597368; x=1798202168; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=L3beuDMryb0GHISV7AM5f9/duMYarPmgL+UVnoyAHAUo3M/iCqgqF+wKN54I4clN4y
         QzA8nzSxxSKWrukcFcKgkQIAIBrik+PVZE3qQdmwbe8SkDjgpPtOjhsteNTjQMHQuyzd
         sLbMMfxIvMrsdxT9gsBPQEtRQIOwPhLgmRprQ5DttEqLTTx2k42ObEEP1rSgrW9hJlm6
         eu0+/5HWDmd8toifTEWcBKvmC7AkaoN2kbhNoBBBB+uZ+eTPcxlaFHWU/Gz/k36FkLdJ
         5TGf2nioyCFEr3BwxPOb+3bv+w+YvZTvVmBTkjpWFOwrtJUXHsx4OAwUSi1teSCA09Vl
         BLKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597368; x=1798202168;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=M0aY2OKLWtUISMzr7WV8Vlyqxq9BpS2XBUf0YWhvRkX0wd9rFmMrNddJU9rXPLbw92
         XOW4E4AFsphSnje4mYFO52c+iGOt21cxUEa01Faoq79yLLHRU3+NCidGbiPztnb/IMO/
         ihHtLx1yYWielKz83iJnXbxW9ANlb+TrGOxnH1BDDHSZ+nC+i4ktVneFv7T+8CoEi8Nt
         jV4EFRWzjYAip/uflXYDL2T+ilyPwa14+oqxwCp2pMWWJ7A18hHPlImK/Hslkkdy48dc
         BYSuNmIWLkUQw9XZn3Mk+R82GcIhVAye1T4G/wsdIi2aUX+Kbp6q+W6DC0pIuala78e8
         /3Hg==
X-Forwarded-Encrypted: i=1; AL+hErHK0FoLtoTaPN2qmmkGxWEYBnNePg7HRvH/NV8wX8hqu1wo55sCW5TqArNfMOKzc8Y9rzZEsGNNaYhYLjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/Q9XXJZRlcG/9/SK0XbxOzmKXBvY6wZD6QpMyT/fCTo0LX6av
	QEK4gO3ckvY/PN2LudTm1hfd40Utupntgyf2IYlzKE2pY+/4CY65kPYnxi4mw4WshuDVFUyEl8j
	22zocXSb8hmrdfEncF4M7FOQGK9G+UfjNLD3mKnFteE3DBXqFAD60tCe2zH+4JUQRprU=
X-Gm-Gg: AZFdTZdO/pz17ATVKNvQvk96WcDiTcqiAmP94Lw3wdmbzRHdr6TQBcNZQmABJ28GINj
	9mIQnWq39elIvykXWJuWhKStlX2JKC3wHLuQ8p/jjJv9HkqcSG/TTM5uC6PCvIazvOffXRg7nHW
	j3cTmj+ajOybIsoTyMkx9OkhcfEdZoOMhqPr7PPsmoza2m3zlMR09WE/Lxf1MxDfSWFepRZDKQR
	ucw0ppgj0sAyRvo5rYS9hl+r0p2qXSFa+f/3QKnv9GDjXv8MOMUtl2BaV9ZuMXcrnInuDBiOTno
	0vKWkJkAqOlRQytyWhwUwIl0zIso0sKSCfvIAxfQ9Cii8hv2cE5l5/xI4O8c86Vsl6tDk/bvP2P
	mzreGKD4oDYab4rdXVwHp8fB/udYLcd2l8etIwPmHNqYlCWYjJILlHXCGpm3iJmyIwBgVJkObL9
	R0h+T2K6iGNXU=
X-Received: by 2002:a17:90b:2709:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b970215f32mr3859474a91.64.1797597368398;
        Fri, 18 Dec 2026 04:36:08 -0800 (PST)
X-Received: by 2002:a17:90b:2709:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b970215f32mr3859444a91.64.1797597367894;
        Fri, 18 Dec 2026 04:36:07 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:07 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:37 +0530
Subject: [PATCH v6 02/10] dt-bindings: display: msm: dp-controller:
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
Message-Id: <20261218-nord-drv-dt-v6-2-ee40272a9c80@oss.qualcomm.com>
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
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=p4iAYVe7hv0KJJ/wEFjbBj3b17PpFfeA1PMXLtaW6qk=;
 b=iVCRQjtxsgOW95TaPI2sxo7qCiKgHHzrKNvN9vexSBZNVHbGzdECRETDDMzcJlvqgn348wOOd
 X2ww2YB+EeHB5NEJQTPyLVHa1ep6GhA03RziD/IjV5/NlOjtMBUS06X
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: jrzx4sH-4yOkZe1upCVASCvuG7knHNaP
X-Proofpoint-GUID: jrzx4sH-4yOkZe1upCVASCvuG7knHNaP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX3gLheKziUiXd
 9eMBwVi/RMZ63SWt+4QQkaRnVi/79F+989HS2fEyS/xISaHt1/6wila3+tg5Pr8a925aIZE40Co
 bsTa3DN3bOcGGMsqZR1auwM/wbNpX3jeC1rQooUFMHHcf7Fac5M3fQuFCA4IWwplck305SDZ6NG
 P9UIPvG7kU+W9trvjjSc8f9Sw1DolwiDeNXYcevX6b1uOLpA+tSj7SESUTyFMYHLScxi0clubjZ
 MuvPME+FpY3OM5kxSC7K8GuK7mdVUl+7KK7TAjwXNRL8dp+TXRipGz/dGHBL3vx/Tn77Ubi6PJO
 4P6cm6DZ6+lpS73HHKT+rB2WmAS0rr3f7hy9yM7wW4EGPTi4u7ycO9EirfWsAsm34uYuAep1cxc
 qwqZFydx4Mm8pO3myo0AoWzaYSXc134UJ4hrDVShWN5hPt16gTrpvRnHJetXk1o1S7wyM3TPfTX
 87nA7c23z4L6qr6xHHg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX1obnucOs4med
 Jj+QrYMjfto5oJXwpAVkSf218VZHf/ni7wgANT80+dLyh5Vy/mq/KQC9iafUv0tDU0CC4VEG47K
 FfXmzGtdzu7ySisDejmV6+13wQmE9j8=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b2528b9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050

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
index 51956b1691cb..8fc4f34dd310 100644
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

