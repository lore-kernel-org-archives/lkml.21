Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937123;
	b=Lp6/cIjB8Og0axrV7jXQS6fz3db4LHNjHBEXEqPRF9P7TqOH7l/UcZ10tQJOIct2qyZh
	 gvoXx5oElIWfMFR6p9woduFdU276nmYOU0T2sb+lWnwj/gxQGHDPF6woKgjxiYXm7Zcpg
	 VJzcitNX4WbZlyY0aF4gdFja/XgwpqIsPCunnrTPT5KeS/5LUDAapjUrE6bqlA8OfvWvX
	 jEXvOq3lwK3/xBkLQ4lqnilmTBU+V9tPs9GOakk0nhjjW6SVw3GNZ9/XpsbNg8zk639RY
	 bPiwbLR+ssPkCN8kL9nrRwYY08OqNLAmlGEb+KHFRuAyqjJ6EMzFOvye1fCsmtBqkmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=;
	b=E9L7bFcIa+CPG8zNq4SuSPbFUaoVDW2qGp2r6KB4O7cOkeFeAiIh/9aJnvhHfKyMw8VJ
	 2fpvj1YiCfejVLTDHWX2goN6CB5AhD+GaWCSDgKsGGc1AvhGHhfmNgPqXYaIzXXfQdEFS
	 xo+AhXBkhyD0kYbaspcHVvCrC0doGhipoBXjQr+6U5FMN9UwUWXJp/Qn3xzM/lBtYZ53w
	 BAENmK38g34EGUBUzSpqnPGY0U+wyfTLKHciH8aFwk9BY84HgHeS+ImUBaXvh3SCPlcJZ
	 QjdBuvPWjyfJyBDovRZqpznBHDyDhzjonoyWj9OEifqoFxuXEdxedYkD2Pju7t5qByQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g6MB24iu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gomH3GKb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D84A5606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D84A5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g6MB24iu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gomH3GKb
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BEiq2023086
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:58:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=; b=g6MB24iuYUfg9S0/
	p3aEMGAxOZJTp2pMles+6UNiWnhobZ8i8m3/dkhJNTy77OqnOUpbgyBGj++s7h/e
	FfmfVqXjw7IGXOSBuZgRss4lo1E15rvVB7JqAh+LX1j4dOvJzt8bmTjvFdPs3g6B
	vgtz0/BTNh7gkBiMS0F6s7rtEfovzJzAJ0BjKnLMdEJ7c4972wuN1GxnRD8TPkGv
	5NSRqYwTiHW9QWIshKPbYiaEjglHiktvz1A8caFZZArrUoRw+70ukA4IDRA9VJpD
	gDyGq1DAFfOpM5QTzvb+j0Z9B2cLP72A8sadjuyUSA1HSnCgxmPRmIkeXxXhyTsj
	tO0lQQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvatevt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:58:41 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f775b08b46so4364165ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797937121; x=1798541921; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=;
        b=gomH3GKbyNdnn1YIXtJU1iMLLNwsxkkU3f0xQRto3xA0Xvf4+WokZPBCwHkZ6sSz1a
         IUBIJuJlEQTKg/bjkndTvpiv8J2pMpUW6fMlIO1Hf9XyO5AAFwudrtQGTJLEq9FSJbQe
         5nWi82nJPlUF744jJIzCiMhnxNfJzUUOvo41v7I/UqVkUOh38Rw+TMaACp1DvJLL/y81
         EHO3bVM/MjtGOGip5lMPumdAP1ACzWQ+KkFMiiQwOc7aNTE1kmxgJIU73xKAUwMVRgm7
         65rpIdL13wFPTO7znU3UWLPI8SnU7OoYhJXK2fthbwmaybx94uCL2gB+zGN9xMW9JcC9
         5JOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937121; x=1798541921;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=;
        b=Zz/RnGJL1BWvZ027G+0vxAUD+eU65HhmkhgAsIml6o9gHeZlMFTmJOya/Nt30R90k+
         JNL5X3ueEY28oRBSVYO6gVvS7WQ3K/muTkxGMsI4TDQrolmiiJ9wUUAyEj2crIZ39zMS
         o6WT0MtaH8G22ViRI43picaIByvKc8tsE2MK8obOOC6M8OW1QGFlpTdOwpEeg7uU44rZ
         9PC4sc7Rf4Y22EPEHEybkTHjNoaDortzzQv9x0H3FXRVOUDAMSJmGT7jXfehDvhiTYwZ
         VNR82QRE/r8/10SB0Ha6bQ3YnjQXHBPR9qeQU0WTBcgLD0RA7uoxGSAxzq8c9wecEaN0
         g+8A==
X-Forwarded-Encrypted: i=1; AL+hErF3ocFkIHRcILuEuGo1RF3mYJ8YWdF4pIrDv6oe8bKHCVZWhqXnw6DP9WeWjiSXGBxEVzDQRWHyU476l0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBsWqcRKmRSqWtCjqmkDj+xk1NLmjojCczqkQS/G8yxlQ2M0lY
	/3opbsjZR48FL7plyeNmG/enFLB/l5yaeIc6OkpsHmfcuivcCRalq1MoKirP+nK9yyLYNHhCia8
	RArYqe27hSBkNcXn1OHO5Y2aEdD7RQkVCNc5VeShNpYexfipeD9uFWDjahJUt7xsfkik=
X-Gm-Gg: AZFdTZfxVWY6EmhQu/lf3IhIPQRZPx3tNUm4XyzGsGO8RX8Wnf9K02yH+UvgxUQ4MOV
	RA+pmwKybDC59wjrlZY395r+2rwsE8GfYluVN1TTQQHy227KjiaYtn67TKcxJa8YjudU+VPEWzm
	/05H60lHTF/y/eCtUajwn83I55xKpwP5/Gy3VCJvz9jjEvzBg3cfzlP0I5mVPqLhtHtemFARPDb
	Jwh7dRHSLtJIXN95VRz1z0et4thATWN57lWYqj8wp3QDj7QqcP7sKZGGZlboij4ruf7TuhcKEJw
	iyxQJYLHVZA3HvLeeHDvs12waTGnX9x4zGwrjgV6PvGr64QC7djVo5p7lODo8g8JVOrmLyTz60b
	B1vy3LdouT40XjMNPOPkHTMnFpdilcl4RqF8ROe0dBCE1eLUWUg7SSxXBtvcjiTqzx5Z+uBElDK
	lr/Y4wgT+eOXFSXEcr
X-Received: by 2002:a17:902:d484:b0:2f4:98fd:922b with SMTP id d9443c01a7336-2f771d46757mr15369625ad.6.1797937120728;
        Tue, 22 Dec 2026 02:58:40 -0800 (PST)
X-Received: by 2002:a17:902:d484:b0:2f4:98fd:922b with SMTP id d9443c01a7336-2f771d46757mr15369435ad.6.1797937120232;
        Tue, 22 Dec 2026 02:58:40 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm36723925ad.62.2026.12.22.02.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:58:39 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 18:58:16 +0800
Subject: [PATCH v3 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add
 SA8797P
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
Message-Id: <20261222-qcom-sgmii-scmi-sa8797p-v3-1-eed7fbaed20a@oss.qualcomm.com>
References: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937110; l=2850;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=51ZJP0IO/uCd9+UqvsyiHYnkWjOzeb19Ix3ZbXq0ENw=;
 b=wEaftk3E+FJMrfZKqqk2bjBOydbC8ogS0WyMN1rm/0R6V/y2inXryyasvUrzryNlOfHT9Rns7
 wL5p1MoWfAvAyO3E2J2U3+g/Ynmwszd4q/bz/+6nqsAVecoT0gA+d06
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a57e1 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=cEEe8-twDia8o9xtgNsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX/856bNZ1qGhJ
 wRFVLXwe10xydId5rkPoxoPW6m1EpYP63C2bJIN/Jj9BF+E3v7iI0neSrqxlVHpL+u6lotHW6GO
 lOi1sHmllP0D9fUJoyfHEWDuF/pmxA6q6to8pPD3Y9pLLsNQfUNSKQpfMfTh9szWhfDdxIP6jmZ
 KiQW0R/k0GOpuuLQFfPo8JxIdWthNlGMbJOYcTCzUVKXnGK3i7rhWxSPFKyKVxVLaSSCbXhU+kT
 hxIde/eeks/M67/8RvWroCCxTP1oAgG1xHaCOT9M1PcNf3ywmEYtk8T0Z513/JiuEmMVv6YIvmf
 7r5m6f43UStyslhCCneshtn47fVv86VCChBEm9kiip9F7vyFXQC193sdlJWwHadf+Gft1yPoGno
 mX7MkIpB1E2Gx//503PWKmilUaiW8rRxlFjfTyA9XogmWI269xsoB4oMjf3shkXaU9tID5zr138
 FN7AlI0dVnjbl6f8DSw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX3VQyN750nhHg
 tFm3Utula4HCGM8ruUG6hh42J8qpYWeDpQBqSLjfChuYCi9YWIJfgpWtXD2UvMuU0Z7QqbKQctQ
 7wyeHPTWO4ENDwm9da9aYH8AwqDVleg=
X-Proofpoint-GUID: t9_PROIs5GuKlWuz-m_jXHvbDOe0L2Wn
X-Proofpoint-ORIG-GUID: t9_PROIs5GuKlWuz-m_jXHvbDOe0L2Wn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220027

SA8797P has a firmware-managed SerDes PHY like SA8255P, but it supports
different interface modes and its firmware exposes two performance
domains: one used only by 5GBASE-R and one used by the other modes. It
is not compatible with SA8255P, so add a separate compatible.

Add the SA8797P compatible to the existing binding. Require both
domains and their names on SA8797P, and keep a single unnamed domain
on SA8255P.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml | 45 ++++++++++++++++++++--
 1 file changed, 42 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
index 4cbf1c271440..e98a959f8676 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
@@ -11,18 +11,30 @@ maintainers:
 
 description:
   The SerDes PHY sits between the MAC and the external PHY and provides
-  separate Rx Tx lines.
+  separate Rx Tx lines. On SA8797P the SerDes has two performance domains,
+  one used only by 5GBASE-R and one used by every other interface mode.
 
 properties:
   compatible:
-    const: qcom,sa8255p-dwmac-sgmii-phy
+    enum:
+      - qcom,sa8255p-dwmac-sgmii-phy
+      - qcom,sa8797p-dwmac-sgmii-phy
 
   reg:
     items:
       - description: serdes
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: SerDes performance domain, used by all interface modes
+          except 5GBASE-R
+      - description: 5G SerDes performance domain, used by 5GBASE-R
+
+  power-domain-names:
+    items:
+      - const: serdes
+      - const: serdes-5g
 
   "#phy-cells":
     const: 0
@@ -33,6 +45,24 @@ required:
   - "#phy-cells"
   - power-domains
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sa8797p-dwmac-sgmii-phy
+    then:
+      properties:
+        power-domains:
+          minItems: 2
+      required:
+        - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
 additionalProperties: false
 
 examples:
@@ -43,3 +73,12 @@ examples:
         #phy-cells = <0>;
         power-domains = <&scmi7_dvfs 0>;
     };
+
+  - |
+    phy@88f8000 {
+        compatible = "qcom,sa8797p-dwmac-sgmii-phy";
+        reg = <0x088f8000 0xe10>;
+        #phy-cells = <0>;
+        power-domains = <&scmi_perf 0>, <&scmi_perf 1>;
+        power-domain-names = "serdes", "serdes-5g";
+    };

-- 
2.34.1

