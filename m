Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341636;
	b=IThpSHmCdKytVih8SvRIskh8DefSkdUvn2BojoF6R5zoxh/iJIsx8gNfssfGahAlGiXp
	 o61QfZkZ0n0jp1aszkjAHhDB0XJhQMGHLbPbpjaVL7ijK944id9YFAqOU5lsLVD4w8/ek
	 bcZU4Ow8fFaScWsA69SSB07Br5VIBWSAWeSstcntcRD35DcJleIKucqP+WRltv6reu4S0
	 6NgfSM3FwiW+YBXrT76/ISDlJgkXEfBs0g4+7m9O4ItkqCPRPX56Mm4FBqpZpD/ZcXWXb
	 XC00ukkjn2VtgYPiCRIdRPLarXK5BVlGKDv/yoPLOUw1ECBw1K2OycFaiemujIy15vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vGEyhegJEoZEMurV2EI087u5aw/+R0fQWRCoH35akrQ=;
	b=owsvzL0YP2KSAwp5+p6oHc0KXP9A4uGJF5/hkwhsmXl8HnSheDFRFuLo5WbT6Xi7uTcF
	 Ik4SJ0VMDeanqXJD7bALZHBaW6qQO5rDZ5U/jPspP9NADEVndasBrhmEiok3Cy2MaWJd+
	 DPuv5OetcetpfK4x/ZkEOt/2SPpeu8vaPs+PYPhr1/TsxSJK6jf7DKBJ8zo5hpp1CCe5i
	 ob5n4lK0uzNMhIfKUBsrw85xNr3/es5BKX/tiS9k75S1pLenykaeaNWxvhqQOX33PSi3j
	 9onGLPPdzAIq0nZCYYeIJvoR9n38aQD3zG657I4eRY3M44ehIKAYxi1pfKk9Mu8N9sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=huQVeUsB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DauDro51;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA16606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EA16606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=huQVeUsB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DauDro51
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1c2i4090874
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vGEyhegJEoZEMurV2EI087u5aw/+R0fQWRCoH35akrQ=; b=huQVeUsBALPmME0F
	TEtjwPSE67XvACgbZVKLDo4E+sHy8m0F0swCdLTeiNM6Yz8RIVmX6+hZafQoPO6c
	GeGYMPeR+HjMSw8Eage51/1t8EOGCBAk5c2oIWTnYaX6oJ+dQtnOU4Ih27sJDL/1
	RWKoMwuh/7gQnE8luWDG1bd9hsVOS36aGlkIOW4OrSZQ4WnTYsKRZT3HZxgURZ6v
	yoxu6yIY333UBXqUvd+nsJAsw7qPR7gd7ZGykXvZDhsMArx/mZoafsDEoz9z4NfV
	zi4+ONGkgfjrg6PRU4niDdwyx48vX3h5QkPEMf3Q8RW5GZKHJO+aMCe2FMun3pE6
	PcZRYw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbkrh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:33:55 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3cce972adso1102990b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341634; x=1797946434; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGEyhegJEoZEMurV2EI087u5aw/+R0fQWRCoH35akrQ=;
        b=DauDro51M2/f5AZzAPNE0hemmHsr3whn7fA4/yeZzqwJc3w/ngV2FO9Z3qHAGuoGcx
         l5YAoW1dESkI6ui8ElB1zPJgfqsSvs8Ok2j83Kfl2n4rio0BIIkg6i+a+XR3mc0nGQIh
         kHYT7mb0PP2P5jMrWqyzASqkZifUTsFxDevtWkdJqA8tJ22SM258J3V0Fo5vf4peHV91
         +5zQ1JtVAVa/Zq88JIDqEl4HOJ/yRRjW3u2PgJLr4pjJch4rsJsbyq+S8gljIxv/7F2v
         u3iG7NdOwxhStjeF1v7gqfx8iusYyoQvOeWDxl2jnipe/RsAStWqmeJBhDhvuZvczIbd
         z5OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341634; x=1797946434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vGEyhegJEoZEMurV2EI087u5aw/+R0fQWRCoH35akrQ=;
        b=Vamb0HTAkJO3tB98wdu3gH6UjWOU5kQn9gf2Y38Slo1dgJrglmquaqjoXoo5EOPMBX
         ZuSBlK2ZPkJzw+aNq8uknCGFgbSVLfnNFcLs6NHGqTppJemBJNEeqEByFpJc39AUFiMO
         BXRP7DVSywVgDd8mP9cVXNY9gaqnbwLPOP7iRY4m/6mXiwTe4WLryvWVoAfQ3L06+ExG
         ZePDhRfmxUlCtQM4Ttb44R4E3wh3ukqqLS5Hx83Jb+aUpesvWAz/cZ6tzXbEwmP9LggB
         8R4qjEAlJWjELh/+tFnV9O33zAuzvODKR3XUgtgFGl1sPsRQkNlpeHYfXJLi3PYS4ZzR
         y1RQ==
X-Forwarded-Encrypted: i=1; AL+hErF7Ago7UdSCvmhcgeD5ndFre+mAwlQudWo9sf9oCH3V7tn6hU6aLw4RdFoH75b9JJKIhZVnPOSfuFl01EU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcmFT/dg7xMIFmr8dGL0o3yOdARadUkKW5QZtfi5e+g6UKMtAh
	TKWItvsTKuNtwFg4b9xBbeYGeYorKFFsTxHquNqp3SyUcDK8uasryfH2T5DOV9o0dq1/u/ZBbsA
	ZoMtP5Yo1KItFIelVFeXfr+5PZ4oT/D1jNzWwhOL4INLv2IUFKwUPFX/EC7dxhSkzUz8=
X-Gm-Gg: AZFdTZfLAOkE29BMF6UJGAL0Jr+lX8sPFjObnHHLndChZWYuSrPT821+CNaqWNqUqAx
	RcxYdtwqEUJH94j4XVXWv4CwEoTHWeMIoPNQeLZalf1vhT5uAEXK8Gl375Yc0eaObLXcRgIWHG6
	kOC9s8TxHKgzwORTSn1b6IHa+vlttZ3N2d/k1y+hN/P3GRY0Y81Qsnu2qS2dv7feouf5kYE8s9E
	AYDWGjyMqD4C//SS5wj7qhoy31IOYIHx6zGY/rB7lAc071ZYnwtdm2XD56hVecX4h8JIb8L4rbn
	InGEkexDcmnWod7s3jpkv02kxmCnPAhRFKTh9Uxd3OC+11r1ieFiFU4E4MbkxQrBVRvdMovjz1r
	OCVdES6xF39Fe02wXkdYcBKyxh+8C024rk/NQqWPLAuHzwe30i22WUL8MdCpncV1ueNIixNO2ig
	==
X-Received: by 2002:a05:6a00:1301:b0:8e9:3df2:d542 with SMTP id d2e1a72fcca58-8e9e9fe7a60mr8360361b3a.14.1797341634040;
        Tue, 15 Dec 2026 05:33:54 -0800 (PST)
X-Received: by 2002:a05:6a00:1301:b0:8e9:3df2:d542 with SMTP id d2e1a72fcca58-8e9e9fe7a60mr8360333b3a.14.1797341633524;
        Tue, 15 Dec 2026 05:33:53 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.33.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:33:53 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:34 +0530
Subject: [PATCH v2 09/17] dt-bindings: display/msm: Document A850 GPU and
 GMU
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
Message-Id: <20261215-hawi-gpu-v2-9-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=3722;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=Lr7xCrAgusSvbjbdxz3GsvSFDzwFCnxQ98vUCjHXhPU=;
 b=eBYCirgtqrcveKSIQ5JE+Dee8NimawkjF3fdv9SwJyI1XzTWxWd9JD4KTSWJTOTiQdrDQVipd
 Kx112A8PBNSBNIxw92DKaSmIfky3Ax8UE7AR6pYg7T/74c7j5rz/wEg
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX3IehezenPBA6
 JrtacDaJBfAXNcgfdVcSbHtzEZTJtRLwaQs0tz1FDg9mUdDJWf2UGQS7pghXygsIwkIqw7KXnhG
 XiCb0x+tbTiPm42aj68VkqwFbZrebWc=
X-Proofpoint-ORIG-GUID: 039VTsh7MxMuka1VRDenK7hiscOSUeE0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX9Cj1Brv4r1v6
 zNiYEnyxwbL7C4d0HzartSJ4nhItOrwhncKevELF+q0wNOkrn5t0oEs+hn87dseXy9R92woRjDx
 sBVOnFw4I9ehuaybQaNuiMIsAb5Vt69DkhnUw8Qgjw96f6UpPjKeGVp1Al5B8NNQH9fMgw9Tta6
 8sXtNyt27Anv1ywUSP8hPHnA2S7d+7dSwgj57gfAF7TkyPEWIXpyjrFE0GKFiE1z2T7j1XoyHwZ
 e0onmFwjYtmAQTbSMbCaxTKdupB+MPGKd8I4kQvQDQ7Tfssigh9ZXmW1aACmfgHMflKfkxWqL5l
 2H/XUhbiFH9WddhQan6cThWRB4lm5+w5UWQ7ADNMfC9fzm1M+F5o1Q0vVLzPDcKclUBp2ULiHDF
 S/Kh232pRF1DTU+UUFc+GFeIDOZKnA==
X-Proofpoint-GUID: 039VTsh7MxMuka1VRDenK7hiscOSUeE0
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2141c3 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Q1FVK0DD5nmWnbWbGa0A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0
 malwarescore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053

Adreno A850 GPU found in Hawi SoC belongs to the A8x family and is
the successor to A840. Like A840, its clocks are described in the GMU
node and it has the following power related updates:
  1. GMU is now powered via a dedicated GDSC connected to MxG rail
  2. An additional power rail called Bx
  3. New MALU GDSC which is managed by firmware, except in case of GPU
  recovery

Describe this GPU/GMU along with the new compatible strings along with
the new MALU and MXG power domains. Bx rail is completely managed by GMU,
so it is not exposed to Linux.

Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 .../devicetree/bindings/display/msm/gmu.yaml       | 54 ++++++++++++++++++++++
 .../devicetree/bindings/display/msm/gpu.yaml       |  2 +
 2 files changed, 56 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/gmu.yaml b/Documentation/devicetree/bindings/display/msm/gmu.yaml
index 8e040e654876..12d9e959bb7d 100644
--- a/Documentation/devicetree/bindings/display/msm/gmu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gmu.yaml
@@ -55,14 +55,20 @@ properties:
       - const: gmu
 
   power-domains:
+    minItems: 2
     items:
       - description: CX power domain
       - description: GX power domain
+      - description: MXG power domain
+      - description: MALU power domain
 
   power-domain-names:
+    minItems: 2
     items:
       - const: cx
       - const: gx
+      - const: mxg
+      - const: malu
 
   iommus:
     maxItems: 1
@@ -396,6 +402,54 @@ allOf:
             - const: memnoc
             - const: hub
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,adreno-gmu-850.1
+    then:
+      properties:
+        reg:
+          items:
+            - description: Core GMU registers
+        reg-names:
+          items:
+            - const: gmu
+        clocks:
+          items:
+            - description: GPU AHB clock
+            - description: GMU clock
+            - description: GPU CX clock
+            - description: GMU HUB clock
+            - description: GPU SMMU vote clock
+            - description: GPU MXG AHB clock
+        clock-names:
+          items:
+            - const: ahb
+            - const: gmu
+            - const: cxo
+            - const: hub
+            - const: smmu_vote
+            - const: mxg_ahb
+        power-domains:
+          minItems: 4
+        power-domain-names:
+          minItems: 4
+
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              enum:
+                - qcom,adreno-gmu-850.1
+    then:
+      properties:
+        power-domains:
+          maxItems: 2
+        power-domain-names:
+          maxItems: 2
+
   - if:
       properties:
         compatible:
diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index 3c90a09febe7..b6651ac84897 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -416,6 +416,7 @@ allOf:
               - qcom,adreno-44010000
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
+              - qcom,adreno-44051401
               - qcom,adreno-44070001
     then:
       properties:
@@ -455,6 +456,7 @@ allOf:
               - qcom,adreno-44010000
               - qcom,adreno-44050001
               - qcom,adreno-44050a01
+              - qcom,adreno-44051401
               - qcom,adreno-44060000
               - qcom,adreno-44070001
 

-- 
2.55.0

