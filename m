Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986454;
	b=NBWw4ZS7IvKETGjHjz/tV0tDsWPtmltm8JoZbMFCbdsdtHhspqZdsIlrQ7wfv8V3BV5E
	 vxPkkvsHYlpb1/g/x9QcgMkSA0PjKDMbMZcvvecaeTqIXxj+1WBZ2Thgzsxl6KKXm5pK9
	 oP7Ew/eJJtWGTD+VEO0ryNl9NBrzp0zTYB9y3nSgkxn3rmZJoU8cgVJ+ziwqYxcN3xBJk
	 una8t8Kda2hWBIa4APMERozaBt8BUeUYR4E0RqzUAOnBinNzK20ejugxc2pXk76AN0bBS
	 P65T0LsQdrf5uE4x2zO/dJVIOII5sDr8uFLb0YjntRzn+Yvb6Cx0bTFMJQtCqC7N1yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986454;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
	b=tFMVeC1JLIH9aNMoB2GCgHiUnV03Txo8xBaLiCbiWyFmWuQbawfzA7kIdvsYRJzRFwFe
	 R49oSoZsCCKR0qV8Vs8gH0TGWzf11TnC5kxwDZCb6kKzqXRC2PfnSy5slwqgYrahmuwM9
	 0UbaNp10qFxsSUSTwpBTY/46gpBdra8nDxylXjRoIL10ALhSiq7Gp+AjG4mV7Ba9FLjYs
	 8UhnB/YcBdzAeoJHM4Cs4z8sx/2/KZ2knfU3bdTvcLuCdpiuokDZJS7+05JXfSOqm7bo3
	 rVc7FS5PoOk5jcHnEYRRnvu5/iUGxge5Y0Jwanfh4aMegsgqQzx5lIcNgBWWxJp7TRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8TGEfhH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuuleiNd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C414606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C414606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8TGEfhH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuuleiNd
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAX3074121
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=j8TGEfhHSoSP+VaW
	sBJ/e1LvzumQkMMunICGovhsmINh2aL/UXLgGarFoK55WMGQYpESA8EHR/1VyAX2
	M9XHx5CICorNILmT8eAIW4+6eZhKrcYBlRjbvfqsi18OcVVHWqKTkicX/kvOig68
	dJB5EXrsnOn3Q6Xot77tqEkVVlwX//ui5giUDP0czF1XwQlZxkhSZYn7dbP6E8eI
	642Zngmos7FGROth+hgW8/RiC0GsWooZt62B9CQJgS8o/RvxuHpDNBp+hG9t9hYY
	CFX7gfWt3vlTzpHJb/jyQe/8g/Y5H9poh2SA1/UIpNrUTepeGNrYhkrOY3Hvfw4R
	4vTxqA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91018-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:54:12 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b626b43b1dso676626a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986451; x=1797591251; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=YuuleiNd3NU8SeTCTuzi3YH5jn7QiAReeMhcaDvCofqEXL6siOaIKdCXs15VegYmcq
         ZKrFoRnGtWJwLVoEF/HAwivMeBDxoo3fxzbYxNFL92IaXiUaXblaKgoAQs42e8kwJqxX
         9vMoNz1+IOJz+788/Hk77CAK+uP+FYryO7R+H+pu/6X/lTEe3gbtPs0nZwjkUHTEa8MY
         XkHA1V9DYAAyzg5q65r2I2tsSqtfNchja/WhBP3YLlyqnsUyHEQZ0QRuTDk+R4bS+xHl
         bBXu/MUqE9OjIZIECl/YcfC0JES4JRDNxa3APE+eerwk62z+ZYdUM2UiBVFCDmuqLx77
         yjag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986451; x=1797591251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=yvnXy1CP42W6Ju8ssS6Ela5atFBgKAYX9Q61pdhIed49JpmiNyHCqPeDCijhOH6EKi
         5OyuOZXzAY4A+DT+B6XoSofTcSy4OpaN3+dLs/abEiHMYPjNq1FgZBSbNOZ6FQwaHmxt
         j2iLoSekqHcy3Ou9L+lVZi4/kZkYnbqmEmlFznGNpRyN95ZnVLn+xnIYNQfSfDv0St5l
         rlrtMUfnW5ddwm0d/DoTXFukDMn9K830e7lnH0+y5eD/uQaA/wmJNyml0uzKEjh1I1+L
         mNpZv8N6K2s+pFlBqnuXxLTLg7LkBTpib9SyVeES4NUKJwUNYf2L0PRpMGXjUeNlZUZz
         c+Yw==
X-Forwarded-Encrypted: i=1; AL+hErGe0jXDaDDwLDspVRq99YN2lXjU3EINu4Ldflt70TBI9mueRM8JGLVv1usbHxCFc38fWvZMdKZsfx3SyVQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUZluWvJIsF0KdMGz4bB/M1M/bpqzPab7LegJPVrjxiyYvMV5R
	H0LRHQPAqboptOqpSx7j4YXq0By2Q3//+IrTJAKVPe72ZuKk5CKe+MGk37Epq83stjgfZxdWc7+
	tP9joYBFbZ8l+UGOalfPLYy8Yks6fpYzQsJzHggHwUe0ckiBL9SiCVk7w0nrOcyCP3SU=
X-Gm-Gg: AZFdTZc4dpMFjJomRwxtK5zwYAZkfRfyJgEcEV0LdKbua5Xu5rnYrNZYRTi3A5KqRY5
	9qa7FjISVrD13pgfn1Pt+InrLxV0eDqh8vODFBTN0zOAxQFOMAOgyRM0nCCCbOHqRp8I1atNPhS
	18V5yIvU6uTb0fTKBaFYdmuBJ94lmpPlTBsKaCUheKn6r7l62iMBJ6pEScm7IhChAVKMT9H6ewF
	BLN7HBRYMdcEA3Dv1oasqrsXyPp3FEvKirfoOWdK3roNG4jfFwcEhcAkmvXea5RVPFNnksB0JMX
	yLDiBz0GA+7/RIIhXr9j2F24n1ZApLn6TMj9Qy5JMfTfNaOMAdyqLRy42JeOISuILGsBDHwLONZ
	Kyw7HNk4s74Blj1jzyvFvaol9VMe/bfb7+lRfA/v2mnIB/6QWG7mJmv/GxfCmxz2w/gXSQoqh9w
	k=
X-Received: by 2002:a17:90b:2248:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b8c2fbfe2dmr736087a91.25.1796986451157;
        Fri, 11 Dec 2026 02:54:11 -0800 (PST)
X-Received: by 2002:a17:90b:2248:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b8c2fbfe2dmr736058a91.25.1796986450676;
        Fri, 11 Dec 2026 02:54:10 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:10 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:45 +0530
Subject: [PATCH v5 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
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
Message-Id: <20261211-nord-drv-dt-v5-1-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=wyHN32OxiJFW9qc2FhCg9yD0JZVS04cib3/J63OZDhCC8f8ViFp8dKNqExh481k4+ypzJppT5
 VMO5JOG/RzBAcL8T2QIJ7nt1hG2LVWrqVobf4s3sEV7N4NHriJGV0oP
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX7xiw9OrRNnOQ
 Rfl5+FnMlUKHIGG04UXunPv1ALzJysjb26STE8M39RSr7B5MEgXbefZ6vYFDmgDKle+nGt/i9t6
 uDCjtar/lL+n5Uq9+aa1LSo0b4MmLgw=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bd654 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: OY8OPu570jIeTIbkD1v7R2AXxJ-yiZu1
X-Proofpoint-ORIG-GUID: OY8OPu570jIeTIbkD1v7R2AXxJ-yiZu1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX+p8+E2tPrAVk
 Szzq9w8tc/CooSGU5Xccss5oJgH2nX5IBhKFHMn9eRqt+z8C0LgJkg3tQaPhbblEnHnxm1a5Wzu
 ClThgPNMhm/6asoNjzzRlMVqELoRssu0qy2MxcUOKDYX9keRj85CasoAmAaqiC9zZzFLoqYnX7K
 lLgjNR+UYlOtWFNmpbDaT2RjrrgHBvOEfp8oiRxdgqCeqDC+nQNZKaQWlE+4TgIyERTgjbo/n/F
 ZRSE36Cd1GVyWY/BjphQrR/L300hPc73DEhVLDZ0z2Pl7rBqgDPdkuwXpvsoNOSdx71ZUEWeIUJ
 kHaWXQ3t/w552Cx3zIPBHZoyaxrBpXWfr8PH9O8pXxeX92ziV0SsNecDxhVw6ak5A4TUWE6+H9w
 YHD0Zis+Cwrz6U/5jreJfVEeQ4sKFxBiqAlIg2/jzr3JtUlfP8mwOBsD0cVzxs8DMM6kmJhPBzY
 q8w5iuOcgfQsjfulXpQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043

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

