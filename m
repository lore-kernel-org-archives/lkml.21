Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343180;
	b=UvB5xlxBYwX2O37o1Hq+8Y92nY5xbeTa3md8/270gPtdG2EDPZ2wN9QtIv3q8p2obsN+
	 ydQE7Bn1DMgk6aVNyX62CaVL/6kou4o7zYLeDr6h0/w555wvMmO0nYENIqsvLyMwvJkcq
	 NDHlIgiyVDrFE42Idn3hnh3AcCFAK9qMDg1GKya/0fHtXuTlYyynYJnQGhKwDFsW5WwZk
	 BGTleOsFU2cN9BrcTZ2VxYeKw5otJEUY2xkDYhR3Q1XfeCKi92wGUTBWZdZluJoqpUefz
	 cab4lFPx+r5W5EBYclJDPR5J1OxMQH3mJZ3RH9BKniVCi+ilcDLoOm4Q7r3sqbXPR+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=;
	b=rJduSQMZgMawp0ZDKfpdZD0QBQvk14kPT6ldE82/1kDpZNIsIOT4zN8uj9PNjw1H76q0
	 jHlqTOakuQGr0ppBLBHB4cdSyFdCNFZxcvM7C95PEORd2BhAilznOCWnX6cI+tPn/hnfo
	 vFo1ddf0ilKzGBXtHpdRIdd9slivHccACHCaz8hjXQmt6zDoubt0NaHUfFFRid72F8h5b
	 BG3NxEAS8VCzr0V68To6w0xgbO4vKd5AfwNPRJ3Ltpp1b/V1LiV7bAKm8xpXE0AXF7Ck/
	 +qXCHmzVbXNpBT6nQkM1Onjj3fKUnzSdeFRqAxK2IiSRkrO+aSxEEd5JXHvZvCnKMnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FeATOMv0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RUiA05pi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD14606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD14606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FeATOMv0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RUiA05pi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1rul3493746
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=; b=FeATOMv0Ryz23/Qh
	RtKmchyBRAMUDX68E/deulG2/4mvnhKQZFKjPVOo8/q+6KbnDaTa2xW1RV2hegeT
	CjGRg6Wigozovv8AOBQ34VcMVIoEzX347YVgDpu2z90ZGfajXQQSgsjged4EeIK1
	MVaTpCwlDWvfIQD6NzZMrZsT/BOS9H7J3hB/hSyk7JZqbE/u0SyWbCs3rLYX5ZaB
	xKQAO3XXDsGpbCmYvCecl1ajvd2fX5X2oyfsoQKQNJ9N1FF8sGBmfAUzewGCfOls
	K43mU9LpDg6QO68M22Olpfc24RPFVkX6kaBKOUOwAPvQWjTK3LyVjIWYu8JVicQ2
	vBTh+g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjaar52-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:38 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso723659a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:59:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343178; x=1797947978; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=;
        b=RUiA05piuHFaVWs/7eDQWdairON0i6OL1xd2yyX3L4EgX4l7fVgLLM0cA5B1wS1Tz3
         kM0hvUkca53f1AFf23tM6cbgrteulnm7E+1DMUcZk72EtqnoUD329N8vNEYsTsGEzDMf
         KlBvKGxLeUcNSs9jQdFRw3R+XY40lFn53pcoFETu5V9n0+wYmtYvDWcSen4xvP4zPQig
         mhq4DP0ztLRhd0cYEfhxDizvaQ3sCxMYKixhXsUsHShoF1f8ikm2hs2boNpFN3bA8XwF
         wQrgY0/kp91Xs3EciaTTMovYzzKQxopTRqwZBCnHsNw78bVcW8eNxkfvavmVT5sXppgf
         Ho+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343178; x=1797947978;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=;
        b=e3KvYtMu5r6lHnelgSLV2/j2g0PahOFmNworOIKqCJIt7NCzw/3PoFB8+C414alUF5
         /mA6oaUDm+9JKoAe9+uyjGpDpDgsdlT+3kbxLttp7y36QRdflphFfnc5tG/qv8sS874D
         GbPEgkzjnAzlcwHREAMh9+X9Y3PbMCD4V4j5P7KX8m2uvyy4Pv120QtWFEwXN2IZkwCo
         BT24Tr0W4tNa9l3VZDPJd0yJlsQ0E4gmfdBe+kfIyuFz3CzkMz66tOY1ktajDKljSjiP
         2AO9TE5MlLkGb6h5ilWZJ+8TEeHiNjTX0ZL6eTJENIRU8E+0JWOCE4RBtPbhVOMky5v7
         FOeA==
X-Forwarded-Encrypted: i=1; AL+hErFnMhSmP79ZWblk39pn0LZ+O6IpKw54i77Grz8jjHPVo6Zb0iHDQfjuvGt9YFKGF3UjukoOLKzmvUA1h/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqdYyxWTBfH+v/SUZs8HMQv+SxJnzur3qoqea/ulrr5XKALT35
	obQxThzWfXCarDcY0CLmIuuPjA1GfvoKsqjrQo5c88imwfBEjArmqNmhBOPxlDYvqDz/x+zaqZy
	vJt1mI4YGDKsFiqRgww/vRlTz3spdek54mnNpxfKEaxfOaJz2b7O8jNUg9Y7qlAeQAUQ=
X-Gm-Gg: AZFdTZf50i6ZCZz7/pQSxEUlfk0ZvOZwwWI5qDjfln6+4cGIomjjv4vStoC6OylTKzx
	9UMMc5AtRuH7I0ixkmUlNQN6tnGFV4QS6RnGjYF27OZT0zrtPSkR5isKov9G/MxHZOOB2Ohp4n1
	uhlsWoNktSJuigpD1H4IAvDkH7A9HyBdr6qq1ft51KrDRQ4LJxxTuAO5xjsx6AWqoqW4KRrKMdn
	T4GLS3zXImhYWNCkWyO0l1AfZcgQKwJ5aGRFwP9zhvm2GNNt/jxdtZECiar52qXbT0+LhS5nsCh
	9T92jO8KyBtWRQBsRAPTA6wSFZU9kY/r2I+wj2B9uO/VVthPS3IwQEJ4845u5T/zX1+NosGTzLU
	6ZdCLn64OMvMpV9IAJlTMoXmxswLLckMO63cFuznmdAs0Dsn7Fv2hklDda4VHG9Qx638wqdjXya
	0fKAkJD8k0mPS3
X-Received: by 2002:a17:90b:588e:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b93135c469mr2257803a91.13.1797343178330;
        Tue, 15 Dec 2026 05:59:38 -0800 (PST)
X-Received: by 2002:a17:90b:588e:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b93135c469mr2257785a91.13.1797343177859;
        Tue, 15 Dec 2026 05:59:37 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:37 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:47 +0530
Subject: [PATCH v7 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261215-pm8010_i2c_support-v7-6-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=1998;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=G40CYH4iwYEaCUmAXHMmWkArngNvqEg5cK1OR+l6N70=;
 b=nRp7qiqBhgJHxsqcVul/Egvpc0HKrhc5/Q31h7LBjMFugNkLgJSXkyi/GYzGiUs2Zvawqyd5Q
 B+0iY6NKfCrA7OTZjtkPH7A1Nt8npSRFokgyJ6HD0C9H4m3bZHNgXkq
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXxzwC5yUrQT16
 XiNYDz/dlVLVLiXkUaMtPtpv8ORQ1xGw37fYx7+RYZcOq7S1mRTcn+GH/I7GfxKG2t+Rl9vs+lC
 h2/jOflCv2C0IlVLW/qX9OEDINZbkaY=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2147ca cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Su-V-MYFMjrvs2extU4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 4xHtayvDVF_P5exz6d4148SpLL75uY9j
X-Proofpoint-GUID: 4xHtayvDVF_P5exz6d4148SpLL75uY9j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX2GOaO3yZdoCn
 cquT/20ntFMFQJPAFKFW72DDMeb4O8A0JdkUluOnfEj4oOvcbAitcWyC4SwV+ET1PWou6lVxiqq
 Mj/j05QlB+ZSsHyFap1Ge7DmX1EzSE/HTwVFHJZxQoc6CI7xqAm0LOBpubKFEv3TPhK0dMA4Xtm
 58Pm0ox43eF1IJKg6SKrYSo2McDNEORueeUI8GgMQkaeDv11IifmJacYGpCtyiUZ2aw13WgsvGJ
 2P4aSTDxM801xBoqJBQI+X5/jEXvtv3H1jnkRaYNbfkh5WyXo+NEQd4dWR5YDulqp3DUtT+96yE
 JpBMF1FlGmdObGqJaQ+BQiKTWtH1kHvI2cHB6W6ofDPwMStmTVpdzWEFf5d2ea2udPA88O39SdK
 Zc8SYWhrCWrxHQQp2kdXwlAGXlwzgPXU3kWLdRxR0DjygNETCPpZm/DbK2bdMmbLzon23PuuNeM
 4EqlLgTrn1FdRw3a9Cw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

Use an allOf: if/then/else to keep interrupt-controller and the
interrupt-cells count tied together while allowing interrupts to be
described with either the 'interrupts' or 'interrupts-extended'
property, matching the existing in-tree qcom,pm8008 users.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 19db1cec4621..8ea3534890e1 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -122,8 +121,6 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
 allOf:
@@ -141,6 +138,21 @@ allOf:
                 regulator-allowed-modes: false
                 regulator-initial-mode: false
 
+  - if:
+      required:
+        - interrupt-controller
+    then:
+      required:
+        - "#interrupt-cells"
+      oneOf:
+        - required:
+            - interrupts
+        - required:
+            - interrupts-extended
+    else:
+      properties:
+        interrupts: false
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

