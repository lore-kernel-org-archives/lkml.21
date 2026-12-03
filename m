Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294212;
	b=qgOWJGlHBCq3rC2a0uVyoIxuVUoHNVdL+JAX4z+bBY1bu4GCdbLwV7xNsODeU9rzwX7g
	 YtVgb8SCsDtkWxGwH4VJeofl7B30nPTlhigS0wu2ZYV5FPWEKb4Mnp9700K9V48u2cFbB
	 N3qSxRgSJIdAxTw7PWR0RZRObWGigW07VRrNNL3voJ8xdntbqRxd1EEFqzKzWlful9E3H
	 bMRVktslW+S+AKYbIxcRiUCMVkiXoYYfewy59NxmIA9sYw0sDh8eYKwxtAF8iuWGaxOiY
	 Ar6d08/C8Lataw45B9ca67OmUhcvhgu95/Yai8dBWdvrPJFSMAkDkteiTD7Ot7uHADw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294212;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
	b=YbTU7STN/N9OEiqHPJlYUZnFZTfdJNk5BP7yptla7v0uJtBRWDfhFHPptIz1hqNvLWaw
	 pwicUAqvkL6XtLNFVmX+ITJz+tE5hkZHDjluBDBZTt0G/aXBOeF83L+6X1wQyxFuB8RRt
	 6iYaT9kDOVZ72+NdEvdiOZxmMy5mTqou+ToEJ7YA94CmmlmTEls7P60BKsNH3BwiNQGCT
	 w8/siNy1xC259hmnCYDrav7i0hLXOw20bZQTOpWsuEbSrB+P3+CRwtAUtyrpsL2Y3jYli
	 k2aj11MXmcRl1TOKDk9SudQFRxekwokpLgfiPhcFn3a84f5XfelNXxXyS0lQ7Cy+sbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaLkgfsp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NaUP8T1h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE028606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE028606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaLkgfsp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NaUP8T1h
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG0w93964969
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 10:36:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=SaLkgfspDARs8Cyf
	oT5Pf1hbM5cFRwm6I6ReZqw4fo0S0k+sWf1c27aZ7Gbz8pRESn+6jLuRVwbxiPqf
	N/Y9V4r5oWbHvv8iEr1sZvKmQxItpn707y1WpIBE8RIF2EQFLj8ioAAOrOlF9djB
	k5ia1s1XZHIHTJ9dto+5TQw60gJDIvSn8jMItI/YyhbxUgUchiVmhq1bMbXQ1HH7
	geupBWOMwJYEnvxZMT4RK/j8aFrtn9IJw8KACfDQEr9Xe/IxcUV4UjME3AycC4jK
	QynthzpdgwZBJIbfqlW8QGKj7GH19SRExXIcjVgCYkHCUoNs/J/1g8Dp9bLD9wqX
	PYPHrg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395h1ff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 10:36:51 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so2169962a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:36:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294207; x=1796899007; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=NaUP8T1hqIft0T3pXeLsbiAzI3D9faVZKAcbbXYBZvDnB7NsMpoz5hPvnKpyFv0SO6
         3dnPq2H9d7kRDhvWhqBruGKjQL62uB2wiChQryX3mE7XDw/42JlLTAfRebYGYDyUqP2k
         OrFoskEQfnQdJQnbMEEOHUD5tLA8ze06i1Yr+qTbXRHOAzMAAtOnakv9mnRXZtY5TUba
         Bx1x09GcuNrpQVBZALvg91i4hcrCuyaxoLmo43tDprUwlC+kuUs5KuDaxI7V+9P77Mhz
         QLspdFlWXFSM5S2Yg+eqSDZe1ef/q8mguo2lHd0RGF+cd08GW8eNjKs8JuRR5oRZr+9k
         EUVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294207; x=1796899007;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=mC3du1swhdOQrb3J9kLDFhWS0QkCH8y0V3acMGyYZrahRkcbeaI0dK2f5XbiZjuR7K
         JLYPug+nLj3zJ9Fo9gYL13zKrQalkCH8mECm+T1kElPCVUO/5g6mcIORDVk8Hy/BMVrf
         /HYzh86WAuJa1Cb+YZ5rXr0/U83tJT/1fIcgKo0Tb9sj0DRx6dr+k5zxTtmWA7y/Z0EP
         CV4sJ7kUocG63N0pXh6KvJs80DalIqAQsJst9H9Wsy7lbm8YyCjYOIxK6PkKJJ7LWD7g
         Fdl+tmfAuq1/xTajztP7oK+cvD6TxQhfM/8EWgkZY/Xu7j2/TpYrAbtIdUqHTzuOCJad
         EIHg==
X-Forwarded-Encrypted: i=1; AL+hErFKtSen8DFhvEX9NKdj/fU5Bx82rJriNnHXCBfVGRmkguelRl8oW3chDXt7VmRgc5BxNih3kSHLIlQoYXQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+E7uQz22hF4iggMgHpzBAKOB+owbYe6Q3B8DcpZ5EuKC6AHyRr
	CvgDzeXdEgt2j961jOaV/NATUnSx5RrENkKt+GREI0JQu9eGg/ZY+k4vHYvNgxwopYsdgLlROJQ
	Vnq7VYMFZnYnJaajdpebOeyvQy2+xk+VfiDPT18OfS6dEdNAdN1Uu1GWXbrBqxxv2TVU=
X-Gm-Gg: AZFdTZcSf+m52n4K42aEo7uH1qX8aqIgVWUuR+IlZqO5qLO5R+kBYBJ3xIgU3s+7aDG
	LIX7I2gPzIsxowQHhglSyDQbkwI/tZrD4vi0/gU4F69Vgw59morkA0RjADyoCeANiYBIvl2ufJF
	GJBcbu4Uu4Bx/lUZVVxW6Vu8dVkahdIX+ClP8ZUItp7vVEGpEw/bGn+zh3F8pZOXS33jrJ3escK
	JYs7lN5KfiOqGKekv4Kys27gfSfrwJY9//ObEvo6aWwRp8rZDOUQYceVsuqZKgWjRuh6yYPzfp7
	4PyfUTSaS+6ToQ0HXczy3c6YlrF23wFbAC55lMXrLN85ajUF1E0bB5jbr6YSvejoTz8E5W0Wwi0
	Hd4IqXcetZDQcTPbzGSgbu8eDnS7jcN4fqTxuFjlCFnp2bwQRQ08Z1yaTfEXr50UsvergkV41a6
	ka
X-Received: by 2002:a05:6a20:a109:b0:3f9:7db7:7358 with SMTP id adf61e73a8af0-4014b65a870mr46356573637.38.1796294207628;
        Thu, 03 Dec 2026 02:36:47 -0800 (PST)
X-Received: by 2002:a05:6a20:a109:b0:3f9:7db7:7358 with SMTP id adf61e73a8af0-4014b65a870mr46356530637.38.1796294207135;
        Thu, 03 Dec 2026 02:36:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:36:46 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:11 +0530
Subject: [PATCH v4 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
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
Message-Id: <20261203-nord-drv-dt-v4-1-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=chBWV14x1wI58GsAiStYfuLAg5oq0xOFqbId69uS3mSXfW66MKiXMU7HJMkGdk7g2ahNyRVIb
 T0grncM5qfICeiB+N+5uNEPc5nMZQs/MGbbBimZVx8ltREEOGMV+rzD
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b114643 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXwebrDQV4C5nu
 wBZu3n4WcrFyfo1GX1BNiNcs8w1VbrBN+N7VhESPPDHgQRkf0Xav6pqjRqvb2bupQqJuDkp9rzH
 HXVs2ljZZuQBaYrwRV7pLNb0jAX76ZGjBQETM1pRK52b409BHT3Qp4L46P58XrTXXZe0nKvEuCr
 IHB7xklWaMwFsa3ZB8b5Hu/WsT/ICiWO9otYyyUtaznLMx7elFzIVYQ4/zpxGUzS80Srr9Qx1Xo
 NECTrUbEtkYjKJe8yy4XKP1iRdOg1tNCl293gbq/8/GbdXT2PNlUS2kK8NL21p11rHRvVLaAbrI
 t/VrWlQXp3agHR77uUINlWFVAOHRrKZBFzw4Yemr12r5+qgWwNFZ/PDLEPOJ82wMPQePSzWxWxp
 +sffvaqk8YMm3sWtAOJWpQgsqxh1q9ZYw8egFIJZQ0FXYCdEUmiHzb7Qdf0FCCG59SQ6xoJhJoH
 4zyMplfsRAoIcrmMpyg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX3EVonCuv7c95
 Obp6mS+lMMfcHQwcPbPMZI4KW5hx/dPOcUUuqXOml/hRmCsup1xTATDzf2rXiPNXyyd4dO9movw
 wp2nglKCEnEu5xzp14TOwcY92pqzFxQ=
X-Proofpoint-ORIG-GUID: GgsMt8ckzGTvSSwwflUH8WuXnsKcMo_M
X-Proofpoint-GUID: GgsMt8ckzGTvSSwwflUH8WuXnsKcMo_M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042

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

