Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597361;
	b=m+gwUHv7Du9SKErmsFsTnYVJy94L5RF5J5Ns3Ga/MeWqRvpjc45OsPxusyZ3tdKP/XjA
	 58SY79ZPQF+OFHElPsiCLI176Fmq/P7imB1QFXbqqpXLWwNWbgNSugc3FigI66BxB16ql
	 nKUd3FlcuByUFsmsQB8hyiVM/ixxOBlJV7HreDpQDNZXQp2px3tce+KMBZ3iyj21t1UHY
	 IDGX3g848io1N82BAxTgCDDlJunUWSSVDvVRaGdl0CNFCO+tPoK+AlsInojAUnYAc5sYX
	 LF2ZJFOHWHhOKAQ1XKtF9sX74p+RDtvYB3sV/ptOFYC8VrAFjWs1e1wBX6QZCjFSPRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597361;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
	b=mSF3zHRNYg4UgbhBpHFniU/YmGqGUk9etQxLcllx4CuLx3V9cbt8htNzsaT1EWBru5sD
	 2+FuMd6DZhOg24vLf446K1dHeCmJQqFX/N+G6ARUE4q/5x1czof71DYt8B5EXz7JnlrF6
	 b6N2umOe5HQ8vCoDZg7m9GlBuDGk9sUdcvUZG2MMcWb4yUY1LhtsGYr9jeFkP0MhHEexp
	 yhqcHtrbFULs4Iv2vF6I/3Zb7wwUiLvCFt/aYHFrnBBNXEt3VOGdx0p7DBiwqHci3IMak
	 CsmvCFnlFI2/UG9lxgP1ZbiwOB6ecbFhqQxF4gK4yPBomiZ4uz5S/ZmRW30ChO5ZLTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TWuEoF13;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fp+z5p0x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F3C5606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F3C5606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TWuEoF13;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fp+z5p0x
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftc12436784
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=TWuEoF13/MoqouCu
	+wr+GUWsUVf4yBGkmjvlEJu3A2EsZUNURWgfzqOniv5mOncsaQPm0vdVK74MIAbG
	HeSsADDD0V+oTCcsigrn/3ELEPj60oAT5aSLm5TBFMes1YbV3jP8G/3OYVIyzvzp
	Aedf8xD/b9ndZAfBHSxeLkNyuA20jlBFq566X5jIGZ6q4OKgbG9/36lly9f4bz/4
	xjaZnPKf3K9kkrt7GnIOhqtM1w5ARrhjG+WSJXTah41+D0Cq0Co6BzvZLlaejJ8C
	87dm91Jc5MbuFrtR3fY8W5SkEdSQLvZYh7xhob0XN9aVkBzXCIIYsLxmLJCrthsk
	a402ow==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2mnt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:36:00 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1693329a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597360; x=1798202160; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=Fp+z5p0xd0UXipPLKWkkwhdvBRroMES39fMQz8Rx667YLGuqmbNG6HJHSyZmF+git4
         VIydIMH11SeYbP8LrIloZiNCh3c/EgAvm38CFwarTUD1jcPftM+D73a8gDZEcJk2delK
         C2zKr99BqnDZKK08YRgVBF3ChFFj5+9M4gI5OUaUQkQGk9LErrlSQaV05JHdl5drxtJf
         MyTldCB8QDJMg2JpVNWviQ0RXyYX61C4zxTNpAGZWnL90j9/J5v5MiFK4wtI+yI1tFoV
         e7ofliHojVTxd6TQwzPZc12W26g7iNl3O7Fjh7kiWoIC76CGBT5Y9oVQDIt/Kd0C/RI1
         b/Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597360; x=1798202160;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=K9GVSgRaL7QdOtFQpWoNEHl/mLG6QltuM8WAQ1+2Q4BtajKYsbZl41rFd3R14GCyrT
         6Sju1XUuqB6w1AJMYfbzDDakHy+4pCJ7KhG6c7MBUJb+ioa0pe80MPr+4f/bLNBTmqxx
         r/KeeGD2xjg8CFddimAIo8EdG3SylUTXPPAOrwfqV+EHYLfuCaaf2yCZPoV3o80K3QQh
         H9+0HzV2jTPPF/Aa6y+EgeQ6oxcJc60b7vyL7DOPwZzx7Gqv+g6ctAp1GUpUeDZ+scxO
         ftsJX0AcNb8l+g+rXqBCjnXdQ4IUPZuiDR5CpCiQkriNurBBqZbavyI+oUn97eqSzKbu
         kyWg==
X-Forwarded-Encrypted: i=1; AL+hErGbqiD+R7cAimCtSntv6y18o4+uvEU7JAvCqbZXQXzlgUCxewGCZLky/m2TxJYb4QaYb60IFiWFM54CcVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH12gp28jH3QutWNThcJ67VcqAg6uqK45nKRvnKGHwHKY9HAjmT
	DlO2OvjGt2ljE7vH9ZzaZT91HZlhMXN+lMnhBvc3bGBt+YevjL22PIY+8Sa6Snwi20P6GuKBy5i
	GNHT0JiqkgOPkAkDg1npt/Y53PSl6UEl/TLgSr0jrsUWKuIcxU81n1OvGCNIcy4tKojY=
X-Gm-Gg: AZFdTZdESVMk54JpzaP4eUEfC/AtB/PLl82YNa6hqgG2eBv4JWg4LtGq/Jeplvx21nv
	pdyOF6Gsr5tI0siW51MzDkEKr/Nhu6xPTIJdVUQekW8qZdsIcXj20dbahgg+wvabINdJxdzgk7X
	nzfSVqmgUao5sqmHMpmG7DntzrOv/xoOo05qLWxI11XKYwd2/ydCoOmkr5dylPyc8LJo7TeQzja
	oliNRzk3bt1vu+GFn6lSooy3fswSh+XTz4oOuFHlrLLrF2pdsbqwrIDQ00xoos8QMKF4QF7atCJ
	H9dicDx/WMChlV49I+IMvK/KI+jUpsF9Jj+Mmg2WyTMUHUBmxemdzEJ8Bl8cQs1wETAyaw/CTP1
	WQG7RzPGnoDJqCkTRk51q1XvGf/iwFSRGF5SUm3FmI22zC2QZuCDqbtiAiwBLN4fS0yT8yXHdWe
	rNoX97JwawsSQ=
X-Received: by 2002:a17:90b:2805:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b9702df4femr4627906a91.56.1797597359993;
        Fri, 18 Dec 2026 04:35:59 -0800 (PST)
X-Received: by 2002:a17:90b:2805:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b9702df4femr4627857a91.56.1797597359394;
        Fri, 18 Dec 2026 04:35:59 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:35:58 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:36 +0530
Subject: [PATCH v6 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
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
Message-Id: <20261218-nord-drv-dt-v6-1-ee40272a9c80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=FipNF8DV278DQC4VC3rg/RWiuRHoSFTNzMjMXwS/K2Y1I6Wil5o0tWlNGePSd3EZA7iXJ12WW
 1MhhBKrzrQ+C/DofO0d4MFqy+NJ1Mn+3jrds2Gd2ldhLGI5g4YrZUIX
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b2528b0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXwBbyRH7YJct+
 qYOnnLPZccgHGHapWvwJ107M7AIfN0tHLG9NSUWjM0sTXO1m6YquUh4FD0HLW9pyF/SpY8ASjSa
 /eNFQDDsNYCaWJyUCjqLT1mPiORx5yb2GSzsMGg2NkGnHaJWZPYS6mj8s7Xb0tXcFwHwXdJF3ou
 p6CcF52owGl5ligiJAiByBL4D/x6Yp18M5d7DmP8utBTPzzkFjpns1/FFWUCl0Fzz+ZB9jx+mKg
 MVUlU66xqRiMqZUnX0xCpGWL+bMJIjjCOaAiZfhX5jfKKVemm1MB+hVxqqS7vQsLAMf5oowtz+w
 6EQSh/5XzdCMQmdrSS5r/y6L0k3cHNz5pulhg1gO584zCfPnpd86h1cFhCkDWanWC9LlOWPEuAJ
 0btAliWJC4OsDCCMTL6EtxTqnymBkq0CTWSj8n6uNR4jBGGd49WZ/rUO452fySNU2nzU/yJircq
 D0dTHQt5n6StowbQiWQ==
X-Proofpoint-ORIG-GUID: XXEoA-415ZdpcaeiGDjmOT0I0dzm6AcF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX8si3oNT33Ta6
 SR7FzeCW+lvLidGnIMopg9pXjj1GM5buxLBP+oNd9mRX2RECkQhY+gUg6LYbV6snDIa0K07YPpN
 0E27vrVCzNlNbvtPJFXcUldP8QenwCA=
X-Proofpoint-GUID: XXEoA-415ZdpcaeiGDjmOT0I0dzm6AcF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord relocates several PHY/QSERDES registers relative to existing
SoCs, so it cannot reuse an existing compatible. Add qcom,nord-dp-phy
to the compatible list. Nord also needs a dedicated ref clock besides
aux and cfg_ahb, so add it to the allOf condition that requires
three clocks (aux, cfg_ahb, ref).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
index 0bf8bf4f66ac..0ff07ddcb76f 100644
--- a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-dp-phy
+          - qcom,nord-dp-phy
           - qcom,sa8775p-edp-phy
           - qcom,sc7280-edp-phy
           - qcom,sc8180x-edp-phy
@@ -74,6 +75,7 @@ allOf:
         compatible:
           enum:
             - qcom,glymur-dp-phy
+            - qcom,nord-dp-phy
             - qcom,sa8775p-edp-phy
             - qcom,x1e80100-dp-phy
     then:

-- 
2.34.1

