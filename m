Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876267;
	b=1xz86oS3rdyWh73QQJE/tZhmvK1DYZXDZ/gteZ393wnpTT/BRdix2WbLIrLvDrQ/n6cF
	 eX3y3q3la6KbIBkTpEaPWGJs1xqMEzZGripW2H+VnOwkzZxToY0zWPypJX9nCqnkn9VAJ
	 jw9bj+r5bqhu76AgRjxqqlfQN7QDQnmX/IVirKO9QoPmSgBXzzCuPfEAOERvd+kgzeUNc
	 mI4IgosEYceV2YkTm7EIps3NKDPAwGMMDjt8gcBpbNw3SisRBUSTRCFrJtdQiWf9XNpQF
	 JvddW2tnliam/QViHNUqUuQtadpfv4It1olOtd4kPbIfGZb+9FN/gcXo091wKcGz/+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876267;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=or4Mwh4c4yR7LOmQAVvz2qZze5EAO3lHIGE6p/MNKwQ=;
	b=4drutK8kEliiBbPZeclvXNxJ2/3cjvgzRJ51L5Lyk081avTxd/fNFS5245nS69V7mFdY
	 mpigtSMPyePNpokpFIMGG5vymqD4YaEgu/NqTNks5C0XCXC2Sjy6elmjVauHVGyWbzq2N
	 wf/lRGG3T1chEHQq53jCUcwdvfBfqTPQbHftfF4yjOWcSN1NMzDgoRs+ywkoFPZBKUxZz
	 5Y1qLQ1f2XlZg3C42aOfuhcESr4w0wL9/8+g4gzJo/3pR1CHPZiq/Uqqj6EmFqstCAPsq
	 lSjXGT6O/WhBKB5RtUfFmH6TaHY+o0Xo3IAW9fjU3yVG/iNJDUN/l208GrK0uEILDbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b3jSUg/7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="AwPT/eAJ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3245606AF56
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3245606AF56
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b3jSUg/7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AwPT/eAJ
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFRIvq1570254
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:04:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	or4Mwh4c4yR7LOmQAVvz2qZze5EAO3lHIGE6p/MNKwQ=; b=b3jSUg/7zIMTEpgw
	LJS9BVQcaTujqFHwW+ZUWkCIjGsRs61g/6M6uRY52k35vGi8RQYmbBB3kWSYdl5u
	lN7DC9KjOt1A5i2C/9qDZ/TR+wDGZzfIKZXVi+tlv9oMVLs9YQSChmC1OT7P/4Bz
	60PQ28pVl3OgtOhpdHVI2mwKvm4Vq1Cux0KMsvb5MuurTxe5YarMF1U9mmyVDZEe
	F1o7jhrFDaCVLoUCG9GMrYkYU9KuFpjdgErny2ezLa5+l4Ju/gbQsj5qcY70/Hl7
	g+Upy8OeWR05uvEwTbizaULoQYtUl9V7S3EYOA/H2QkjYQSoU/Btk5QasoUSv9O3
	0vwRVw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rjc7f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:04:26 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so362445ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876265; x=1798481065; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=or4Mwh4c4yR7LOmQAVvz2qZze5EAO3lHIGE6p/MNKwQ=;
        b=AwPT/eAJ/tnU+dO87h5XvUIer3phubvjEezhmlI9PLCBF/kO4eumv+npMGSZgkjVvQ
         7G/zqiWRFb67sR8a2heIs9vVL0eUr+moEfwSI3P/VYtbPUtx0+0I9pEfvH5hwr7FAgS6
         wahAxEZFTWkteUH2FmB+IOJJote/LnT4sdfGJVVIWxWduxz7swISG/xMucHxh7857fUi
         lsMSoBX5h1oUTNz/I9e7qyF0W35QIpeZg+3q+88J3Qh/gtFdVpC9LPMd1QWGgHnOpbQb
         PxUUS1I7IzUVy2P5OKq6BtYxe2HB9QwEYU08g5OsDCevMZp09AINiEWLN4MLLszOnOvI
         vKew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876265; x=1798481065;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=or4Mwh4c4yR7LOmQAVvz2qZze5EAO3lHIGE6p/MNKwQ=;
        b=xoi0Slj4RzE2J7635nUNzZpA/EmBrJvdp/8AodNcUMh6G+1kVfQu/bBCIykYUmsTp1
         KRAx1TiqlkwinuJN/v2hnCkvfNgJ0MLQtWnj1RhdPJE5Hm+p6WonBjvfgwW30fVNwxJV
         XCNcQ2n1jLrfpTfmu3PZQoRKx07Md+nT5EpeX5yvh/HoQuv0fITrSlqs2X37/GjpE4pV
         t+CZYQUWN1/NcjR4gPpA4QT3/O6QBeI+CNMhGhdLs2Ujyu3WzfsW+aqWoDWVWmPrGzd5
         ALWBz3fmlKuJ04nCF+NZEBUdUIXdHN/nP5+iEwkr/UBK/91NGoBCYdDca5SrzlImXK2S
         4LsQ==
X-Forwarded-Encrypted: i=1; AL+hErEOBcfTf+FZOnAQFPMOUqZZEg/ilIFh+f14fKQfsaBVCO8VcXj4i+V0V6hWf3VWk9lgosq+qlacGC/HCOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFABXB3zzZqBex99C3xbFJeKt7/HPWegMrzLEgYfGlbiV8dkbBW
	tUGa9wFUw7Nug1jJgydjXKnpTohd3LUKGxczE8b8/pyithZERwXQXSGoMFb1XF7Wvhgywq0v7K3
	l5a5OyMvYMhdjVn64hACI0p5Pi/64g+ZGhD0xp1U7m1uSxL+KJY1Q7mGmg1H7swo5DFQ=
X-Gm-Gg: AZFdTZc6eFHKU9kSnZOzowVxSpq1/PQeXotSHWg9L0jDLFki5WJKYkjG1+XYqbyOC/f
	nUDIE9awuwtFUp9I0oMBGti6VqiybcKS7n4yfSt/q3cI7vsR37kU86TO8rdUI1ixuORtFsF4UxP
	UDhjYJaemSiJV3Xyzu+sLthlLhbt+rFqZwIybxDEoyfeqmkyEImlo2NeSymV2/rul1fZcMRJKLB
	e3eCbUUgmRReEcCIhJ9l0n2Vx2U7yhzm9TETXmywo0YbU2nAglRf6VoGiof58y+sY1l4gLpldHk
	9qLfJ4PeTsXnR5iS94uu/smr+j3Wp9nEquPI15IOGKfwStZXf+twR1ICd8QYlUWA4O8kMZfbKJt
	B9CE7FVi5cIUFX92kzqXPCfsEoUtlTY5jh2ugm6lcnY1Ni1KsU9NWNQUEIbgoIBpuhG+rTo8a7Y
	R5IDHNxtEQ
X-Received: by 2002:a17:902:f78d:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f720ace03fmr41036665ad.50.1797876265480;
        Mon, 21 Dec 2026 10:04:25 -0800 (PST)
X-Received: by 2002:a17:902:f78d:b0:2f7:20ac:dc77 with SMTP id d9443c01a7336-2f720ace03fmr41036305ad.50.1797876264972;
        Mon, 21 Dec 2026 10:04:24 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:24 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:34:11 +0530
Subject: [PATCH v2 1/4] dt-bindings: pwm: Add Qualcomm Shikra PWM
 controller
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
Message-Id: <20261221-pwm_qcom_shikra-v2-1-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
In-Reply-To: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX8ltZknMaOibS
 tCw6XGhCWPkCgv+HojWyKABCwZQzyS1wDKYa7QCvapAZVLges8m37mF0yOPhzhSr+wmXSLDgojN
 mNOHKdx99hDG+Cl71ukB9JwiptWs+jF5hEfaHMKCW162t6eKMGWrSojU7QzA1HwvlfBVg5zOtCN
 RJiRbcyUSJ9H+knR+QbA7GXWKz5RMEIvug6uICYgSLd8tq+MPw0L7q69SJSjv65U4FDhAL1+dVe
 jA6vKKDetNfM8KcrbE95rkjwgza/IcJ3uGrwDziYs+6g4n6RFn7CkIsmGVx2gZ3eDIDTB+NaAFK
 dogeGSJrR7Fl9Iro4I43juJ58//yaD7LsDHdkzrOU2aIaevvGOklHq5foW2GodlZpuIKn3mxDPR
 AN8iwO7IkGXI0UjgU/JExehyzkOfNMHAYNc+rCmpwVmuGaED33O/Y1hopY0e7f0Y/6O6TQidErB
 oq/S9UYICahBqHhhavw==
X-Proofpoint-GUID: pg-Xou5XFoVsNJAnl4bRfR2EUCyFheMh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX+HRG0qEXQatP
 f543kpGzj3756EMe2Mb/Pv7e1kvR+OhXKGiRKsaBHtYfJrS+/+fZ+Maa9UM5fB7czPTD0bKEjZS
 9KcskSvhYy5xuB69uVhaSx0LzpidOXs=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b296a2a cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=CNHkx-WQ1zOwUfSxGOYA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: pg-Xou5XFoVsNJAnl4bRfR2EUCyFheMh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

Document the Pulse Width Modulation (PWM) controller on Qualcomm Shikra
SoCs. The controller has ten PWM channels in a single register region.
The channels share an output-enable register, an AHB clock and a PWM
core clock.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 .../devicetree/bindings/pwm/qcom,shikra-pwm.yaml   | 79 ++++++++++++++++++++++
 1 file changed, 79 insertions(+)

diff --git a/Documentation/devicetree/bindings/pwm/qcom,shikra-pwm.yaml b/Documentation/devicetree/bindings/pwm/qcom,shikra-pwm.yaml
new file mode 100644
index 0000000000000000000000000000000000000000..5ae9f2e1b48aca75bd9a3ed880825fc53ae80bdc
--- /dev/null
+++ b/Documentation/devicetree/bindings/pwm/qcom,shikra-pwm.yaml
@@ -0,0 +1,79 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pwm/qcom,shikra-pwm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Shikra PWM controller
+
+maintainers:
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+description: |
+  The Qualcomm PWM (Pulse Width Modulation) block on Shikra contains
+  10 independent PWM channels in a single register region. The channels
+  share an output-enable register, an AHB clock and a PWM core clock.
+  The first cell of a consumer PWM specifier selects the channel
+  (0 through 9).
+
+  The PWM source input clock, pwm_core, is given by:
+
+    F_PWM_CLK = 19.2 MHz / N
+
+  where N is an integer from 1 through 512. The output frequency range
+  for a given PWM source clock is:
+
+    f_out(max) = F_PWM_CLK / 2
+    f_out(min) = F_PWM_CLK / 65536
+
+allOf:
+  - $ref: pwm.yaml#
+
+properties:
+  compatible:
+    const: qcom,shikra-pwm
+
+  reg:
+    maxItems: 1
+    description: Register region covering the shared control and all PWM channels.
+
+  clocks:
+    items:
+      - description: AHB bus clock for the PWM block.
+      - description: Gate clock shared by every frame (pwm_core).
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: core
+
+  "#pwm-cells":
+    const: 3
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - clock-names
+  - "#pwm-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,shikra-gcc.h>
+
+    / {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        pwm@4700000 {
+            compatible = "qcom,shikra-pwm";
+            reg = <0x0 0x04700000 0x0 0xa01c>;
+            clocks = <&gcc GCC_PDM_AHB_CLK>, <&gcc GCC_PWM0_XO512_CLK>;
+            clock-names = "ahb", "core";
+            assigned-clocks = <&gcc GCC_PWM0_XO512_CLK>;
+            assigned-clock-rates = <9600000>;
+            #pwm-cells = <3>;
+        };
+    };

-- 
2.34.1

