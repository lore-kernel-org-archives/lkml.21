Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619651;
	b=UM75DPtuPBc0Zsgx362uk9r7t24HUowyEZoZ44UTaWfIYvDxd0qGrPvMXYcBoKEUjGPB
	 96tGf2rs3UFucofSXAP4gvIgymMjwn1LVkNMY3ZbkgeMl+jz+iOExVqWkGwUy5l9ikrfe
	 yFyHr/d1+8Lst9aXKPa+UDOt5GnW1i5raAwNjmSlpoxWC9R7b+QYLfmo2iqXfYMar8w28
	 U96Hxh5I41VCFWgnd+Opj709aMJDVBnfi8wA7oQDQW+cnYdvASZIqA6g7FOt3G6trNemD
	 7Ab4A69Yxr3TPhQT8gZO4NqjGjjStaKvOhKb5LiGdukJuWJuZffmi+w1Y/AAjNSPyvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619651;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=;
	b=CL7SX7VcxzLP0vjipXscUESDGwihxIPsnYbmKpVizzQK/2n1Rm6djBVsMdFhds0c4BTb
	 Q8o4Tjx7Mf2z+GOcRuZ/96sKqqhjK/PIiIgCkjHDk1I8CPo8fuOVBProRPVj5pJUsZ2zs
	 aSxABEse4b5zdvUx/nC/+zzeNfsdslHs1x5bttYj3r1v3w3JEFAk7qI99jBbZH2kNlAFU
	 b1SFd4J3WqdW6Yu/nW4i6yavhqccS2cb7EzSE2Du0ucmI7RGAHJHWIiBGkmDTaiyHYF+X
	 7HGgYXR2aPrtplxn8aoTVpit/yrkWisfYotq/rpOLVN6GHWN3uaMbnvhWAsUwJHvIPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AF3rC3Hk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQAG1LOo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F13A606A337
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 05:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F13A606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AF3rC3Hk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MQAG1LOo
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746C9Q1543172
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 05:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=; b=AF3rC3HkUt5oNnkK
	WsQvOR0nTZKnaAB3ahVey/vnrBdoK1co9IMBD0Hp0k3fbJ0eRKc6fHuvUF9b0Pzx
	0Dh+yTVwCutZGnLotCn0RD5z0d47uvkioMog5e63a6cN7au0bdObwIrB6moyvHEW
	MMPQ6fSKBBlAwrDu0oeMhUIWe71WOp73F/YcTGuqAZrkzKE+VsoGphqGS2viMwVq
	bknpuwyPX/LipSY6tahOoV8zWTdw/r2THUBLnV0TSIz1H9p3RhBwrIJcyjbu9Pw4
	V/DzYZ4i9u2a++XgaairPUVQOBdopuuVE+gQdCFRzvxHccxBepXRGdhUszpqaF2E
	GCI/+A==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8dk94-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:00:50 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0a5868265so29003855ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 21:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619650; x=1797224450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=;
        b=MQAG1LOo0Vjb/SEiNm+P5dzM+7e5ZxzMqDtkBL6OnReHP6WmujbNS2ZIZP+pdo4bGa
         jPvJVNHXV8aBxxh4Pq61b13jkBtYNiMhLIlqLwVTxwRbC0CmCS30MtXlKfBJJQPWlYAq
         w4PkWTF3pJB1IuzXdypZW9vOQHUV4ncvaHWLljF004MrvAM/kQOabJ7nweQqO58xVjFB
         IpYaKEyDctgrbJ0Vndn5EFf+GznXPOptRSEr0CUAJyib70AQJsuNBIIMVRrKbCu8Y3iF
         R8jesiPvV4X7FCIaaJfAi6gi0URLONhX8TV4WqVai/h1IY6x5lZVIeVENctGXfnTEXGz
         76cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619650; x=1797224450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDeyufeqzHNvcSTXlMTOaKNkB6mGZ3SIovHFLkJ3T68=;
        b=AvV5LSDXVwZRFJ3qBCI8/KAJ46MDwxNoEr1T4C+s8K699lkeW3yo5Z8bKPRxynI36n
         9S/6a71WjpksT9UAR/OVkg6jxSf3Qy42fNd/16HsVsqx6MIvQ7+rBMfgH4r8ZTTn8Ud5
         NJ35RY74+rRRVGeUy6dClv+4FJMcVHb0FhyNq7m25Q0BYWI/PIm+4Z2VBlXwfzSmA+Qf
         iBTonaK1mXOfqyggCX1S0Mp+ZZgSUStpRLR/w2d1pW61fjHOdDz01qq1vF11U6X4s5m4
         MIiNE2NtALLShFpT+yWGm31LQ2HAfgjdQ79CMrSDZplG1s7CVHtuaLCk5EVXmH/Jn+3B
         JMPQ==
X-Forwarded-Encrypted: i=1; AL+hErFEB+OGuIXNR4bsbdBGrOXfQIIgKo8npPabe24PMNR0etbn9D+Pnoub4eP+qVddB1Dz2uB8OZbKk+ndrFU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFY4At2oaVoQuxkmcJNgE4Qje4uVXOR/l1auecA42l4ZMgkyv3
	sp2gW2OpC8L0feT8nP2WPYVoObD1Ni3DyOlRZ7I9hHxDZndXcehkhCv+pOCWD7ak6z1LUbIuWpr
	cZJ5N03AxJplYFZUnW0w+RVyeeLDtSWlG2vS52pxMBS6aQn96ewv3zZmayWmhRJKrzAU=
X-Gm-Gg: AZFdTZdJeY9OsBcZNGQlN4UlkJOD13HJn1iA3faADdXgB/11XDa/O6Ude7Z9rpuJSkY
	oy082q1CzOLtkvfWQPSFQhM+oRIcSPv4jk1EBK3ALgJPp/Cvb1UYfyujYSBukqUP7Zq4H2hM1VL
	yVwArko2octPvnGYvho9HBu8+qdSq4tw+MSC+840lg9FPPzYvQCA0Fxf73+FnqdsHK43KX7xeGm
	wuRdkwiEIl69X+srrJd1+dzGNdf4sVM6wCcVilcV161/4hbmt+GBSXRm/wh1I3oAyGyXvtQ9zw9
	ZVRc8l0HfM3QvP1VNQeswXv22JVXnld+XjRbJquuh/L454skpI7LMGOyfo8uzZwQDryRJPC8hJe
	zbd2MoEDWIDCQqirbOzVxWLb8Gp3zfT8pb22lK9yPV2JKeRupWTSYDqe/SD7oZb0WXx+32Mx/cq
	wrjEFc3umaGigC7LeJsrMQ0Be2orby
X-Received: by 2002:a17:902:f54c:b0:2f0:3e5f:2a18 with SMTP id d9443c01a7336-2f1ba133c08mr85423825ad.39.1796619650037;
        Sun, 06 Dec 2026 21:00:50 -0800 (PST)
X-Received: by 2002:a17:902:f54c:b0:2f0:3e5f:2a18 with SMTP id d9443c01a7336-2f1ba133c08mr85423505ad.39.1796619649576;
        Sun, 06 Dec 2026 21:00:49 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7967c6bsm42338595ad.70.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:34 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 06:00:19 +0100
Subject: [PATCH v2 2/8] dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza
 HDMI PHY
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
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-2-844fad3d958d@oss.qualcomm.com>
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2299;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=y79C4ypTBWYTAsotqihzWCPNqp3qFGuIsghQpGzfbiY=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1qDXs747TW/OWY99dMQAMuSg9hbYMEa0fIa
 u25PyHjdiSJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9agAKCRDBN2bmhouD
 12vMD/9Tbcp5JSGoZlUvyANR8vmjqXVY8T8toob2A/boHL6+GYBj5XCtZ0BX8izNS2CG9QCczBJ
 lfI41trqNo8Yg/RUhBp3UpXAnuo0iDt2CZvg7W26LWWDYEdzuGUqBYmnEcDXYKYjCEnvlrFQnmW
 UK3fZ5eIXXirZcPJeJUmB41EeT2g3VsCgQ6S3h/gPRAAXHhewDJ2BqTbPiGJgSyJ3sWS8PwuhKQ
 1Txx24yRf5dKxjG/wl6mhPzmDJfWVu76Gw/+A5E2/5IY2gdmajsrUWRnTZYcTonrUUzC8MEPH6V
 AWCXfr79mVBCTbs6uKcb4vGJKagYUccZ4GsOO2sDoN+y9lGw0jrpV2hiytmBsNL1SLTY5ZU1BQ9
 PH1ER3QAwfBP8n1qsEaRjVvJG8/DWvxcnb6aW1XN3C5MOeLp+SYy7sntOkp/vfLYi+ytYlOyh4M
 KjzPJwHTWQwgeHNN/iA5iYx6Nl547+WD5sNYztvZmUMEpZVujNE1NyY9CLDN8TQ/a9YHmSHID5D
 Yrhu4i+WYhKUSGvxOcVHvhFerqwnJB2ebSombCQivxjqixtCe+UdETTEnNz0Pm2zZRKT7poHaTG
 F0ZTa8uv8o4rIYTxPd37jieDIwJeHMeFfoY7ZYmxN36JiirAe68A7ybCWESMHJILfIponSwq9iI
 qdie7abQi50Ymmw==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX7AgLcP9Z65EH
 N6tIBeysTEpUa8VTHbB9EB7UQhb0AknYTjtJHNcuCbFJoN13tF7/ErQNwexk7AhTe4A697owaKy
 zJuvI68CKNBm1wdXUwus99Y+Ofh5+GU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX8QPItQEejwyS
 SIA8qX7WW8+GrhjbwbYO+EVjFwgBxcguXmVtwvfCoOQLpJDNaO6OvV0MkXCpXJ6XGUhM13APspx
 o9kSot6WIoXwIK38jrgyReAqqCXY90saxJun9C0KuO0RjR4lyqu6xm6qKjCcWk6Slvl25QApz5J
 CgHEZpIu6l4SgWfb8Ej6/bdj6b6jJyWgSbGAOexHRtP5yCUeBL5ZIV0vxE6FSw4XXuhxgZzmQqS
 aKVWKudQDP4pzCQpS9JDtGjOAD20574QVVqhUONxlw6W9dPD+L5jYPc9ODw04XKAt8X1yiCTyTO
 Lb0xxDwwBcwsvO8J163lyIWbuZstOMLNhPTFIR78QRNJSXRUW2YuyOU4vzzoh+M0uCrjHVlDOe4
 DSSPRxWzTqg8XPVB55a3gPOL7cx0cCCSDhYyuXXrPk3h/wt5skG6yT3Q/boiOQUai9lkKi7I5Ve
 cq34YUwptvSFVRsQ2kw==
X-Proofpoint-GUID: D7bPpm_DKEdpyG8VNRcc_r7cEoT7ku1X
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b163d82 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=m4uPUOG36isBoBWOdqQA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: D7bPpm_DKEdpyG8VNRcc_r7cEoT7ku1X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011

Qualcomm Eliza SoC comes with an Synopsys HDMI phy, unlike previous
variants with HDMI support, thus no compatibility is expressed.  There
is no documentation, except register list and register programming
sequence, and downstream sources do not point to any supplies.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          | 71 ++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
new file mode 100644
index 000000000000..1d6dc5b2609d
--- /dev/null
+++ b/Documentation/devicetree/bindings/phy/qcom,eliza-hdmi-phy.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+
+$id: http://devicetree.org/schemas/phy/qcom,eliza-hdmi-phy.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Eliza SoC HDMI phy (Synopsys)
+
+maintainers:
+  - Rob Clark <robdclark@gmail.com>
+  - Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
+
+properties:
+  compatible:
+    enum:
+      - qcom,eliza-hdmi-phy
+
+  reg:
+    maxItems: 1
+
+  '#clock-cells':
+    const: 0
+
+  clocks:
+    maxItems: 3
+
+  clock-names:
+    items:
+      - const: iface
+      - const: ref
+      - const: xo
+
+  power-domains:
+    maxItems: 1
+
+  '#phy-cells':
+    const: 0
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - '#clock-cells'
+  - '#phy-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,eliza-dispcc.h>
+    #include <dt-bindings/clock/qcom,eliza-tcsr.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    phy@aea1000 {
+        compatible = "qcom,eliza-hdmi-phy";
+        reg = <0x0aea1000 0x1000>;
+
+        #clock-cells = <0>;
+        clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+                 <&tcsr TCSR_HDMI_CLKREF_EN>,
+                 <&bi_tcxo_div2>;
+        clock-names = "iface",
+                      "ref",
+                      "xo";
+
+        #phy-cells = <0>;
+
+        power-domains = <&rpmhpd RPMHPD_CX>;
+    };

-- 
2.53.0

