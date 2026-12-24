Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100197;
	b=gRq94ek6HKtaxEETa/D3Ai/FzWe1lXZUb7w8v+i8a8TJu+kuQv1L9DRHa9rQTVcPMN89
	 3y0y/DDk4/ZhT6/sKWOBkrznsnMItxm/irZJVeJ5lTdYHLa43EhDmXle7LA958VS0ob2o
	 nbF0ZXsDOWYDNTo4aIIXfHPKut8SkuCusGNjawtIDf0kvVdW8fOwV3rTtsCqc/D3499rK
	 IBlQIjfOtEyS/dIYhXGcu21be1QvqmgjnP1NPAGwjPDY3/gsgWSXC3I273tAak8N3fhlh
	 tl4yq4AjK9Lf908cc15rcKmfOblwW+eIQOgWVVkAITXQDkB74gLDGGDxARNe7or9RkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
	b=t7b7yWLAB2Mhih3kXVG6N8Ve53cblrXAiinPrQXwR6U3s0Lms811InOmiNY/AFfYxbOE
	 rh5gFeCq6S77U6CHOA6roBKN+5fcxgMx3xK+pcpU8LmDk+vZuXQ7k+oK6/GN5JRjC5FHb
	 ZpHGi65MioOIciEcwEYPHqBwM50By7YF7nM9VbLb6ZA+D+XwZkgH8IGczt3eU34ifEEq9
	 CPAsIe5Gw4nBnEXS85y1uqTi4+TTRfoeanEbrCWVcmn7CUm6QCiV/g4+LGAnAUY0IG5WG
	 uzDKgNQW1H19rCq9xhuGbMCt/toZAY5t2UIKHaPhCv8WmYf9XKTr1NsOAFP9Rbnf+Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aV/11yOA";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BU6OT0KC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F5C606A336
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F5C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aV/11yOA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BU6OT0KC
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SUQq3722000
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:16:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=; b=aV/11yOALGPbphrl
	mS6q/jGJtGmTfnIzd4RIYjOtEB8nFQ8GG9V1SMolJ6Exy8kzN03l465G9SSOtVNb
	Xd22msk5+o487BNwEppdqzpv5BGX2jZf1btvbz/8Ni3GaAl9TMjJF+Tl0/0ecRlV
	VtrZN/24GvYXzSkSVUS2d4Q7lytVFQe15H8s2OXGSAjyDmhCgmZmUZiqXijidLl/
	uGnRt2KmRhwWoZfuvn0Bdop3p5Z1AvGhz2AbPEIduxglg1a4RRtG4zohZxZ20baC
	NgWrwZs507YnFRD2Vu/eH4UXdeX67MeLKZuqnvnAtFoEloD3pWjlhZQYdGJPEWHN
	2zIouw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbctybb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:16:35 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38d15a426ccso1240314eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798100194; x=1798704994; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=BU6OT0KCf2NI205DMmtgOfR5HCpInL8GyMw9odML3CW54p6aDUR6iFbtNE/UzNXeYS
         maNWs4WBIl7xCqAYnolTX4Hzgj4J36WYB9maO3OAFw0GfoPU/J3oE6sPygeiT7RwwxCl
         y37PX4idx7d10rNk4RCrWJTac2Ez2p2auzGWhXe4/A+b3WqANKHFf7CAgzmY8qjZGPkS
         YMK/5oGl/GF9ot/bxxwdN3DXipZt8XKLi/6FfPV8xX4aKMZpCcUiRoirIG57H6KBdAtN
         6XXO8gr5eP3M2xgataNQPQyjCJzNXAyopUULNtDtw5QuIw5pkQlSBrLcrbhYlSOcRusk
         SJWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100194; x=1798704994;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=TDCoR8eLYiQ7QIWVZWHrQv9TEralQhsxF+2KeDx97KuzXoyIoaibA0PkzJYmQl5ogQ
         8lme0WZmB5WaOJSw4fA/TwXYxzgMYYB+YgXqdez6hs/Cuv0qayrYQtfudjSQm1vDPJu+
         HcKsNJK68f9kYPhTyFy71iSjWhFoiLQLN6+GkOdRAymQ3/sJ0qDaiQCmH1WS3XI8r6vI
         8qOwefXZiL2mfmi8DIplzhrY//IbtoOat7ge75iE+QozmuF1SPjE/11ZDeIpYOVE94Ji
         5DSZ6RF3V4ajM8yY8XvE0/iwD8sOvtfemh1E2VLhd/s7E6JEHtSdBhxxFay4luEa0q2S
         oFJg==
X-Forwarded-Encrypted: i=1; AL+hErEPVWWixVu7ybTX2rjmRpU6s0WxhqH7JrtAoEoqE3u/Sy0kfPg9QMEQ54HfoqQVg/GpRdWV702Z8aDncJ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRTea+emnZ96+xVjjn4jt2pj0qk0UBEqxTr4hbi+wo7/ri5FdQ
	rdqsd/ygTrmV8fRAquFQhDL9EESEmxCubzQ0BI6ybN6hMoQl7h/iigrPSJmmSjvDbWe+9kRCF7a
	ShYiszUYbfVsZrEppcIauMt62uS3+tGeONe4bzGDoKHToKdTg9YbtSBmDZsykWvvoBUA=
X-Gm-Gg: AZFdTZc0Yjwqzh+HnYdmY4HAypYxuiofPq9EBSy+ouEME/LRl+YCnM7eBaKwJbqJRsq
	fG/eI03b48tLuiGyTS1bNbC4UyHQuCNL/fX0PxYHSeV6Usk+PyxcejhP0yN+yYE9cHIR1Dl1a0g
	29ZAT86F981euEmfoMNWyTl/H2oCVYmNbGAwToEDI3+mqpTsAT3/1sCMEpGWCFrcGxx9IHPG/V+
	eWYNhm7cgwjlJzkJgtz+JNAOmHhB98ylAm9DPn0ypvCvxUrjjlnVb2PKy0CmFDQWAI85ONYU8Rb
	qC4rjNVwuH3Oo1UnXfxoU09uWPwXSJrFeasmIXnl/2mGwhp+6hxohWmuAJgoKUBGMQ88wdKIR4y
	hoiyc36mZkrvpJ3f1fWqHmI5i3gUhiogaRfSunzLEhp2hqqSODUbwYrNl65Ztpbn8YgY2iCfpFj
	niw+LqY+s9AJWJz1U=
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr11302771eec.8.1798100194193;
        Thu, 24 Dec 2026 00:16:34 -0800 (PST)
X-Received: by 2002:a05:7301:9f04:b0:389:a368:7ef6 with SMTP id 5a478bee46e88-38b1822f399mr11302734eec.8.1798100193559;
        Thu, 24 Dec 2026 00:16:33 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm60862913eec.24.2026.12.24.00.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:16:33 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:16:24 +0800
Subject: [PATCH v3 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v3-1-49834b21deec@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX5SOd5Wznt9nD
 uU3zTD+pCyF9Cl8oXgBtC4IzB+8CKEvFDNjHmVrOnE+QT4I5uTwMC4DROMMPu1SKFMMrQIP2cWC
 Mef8Kln5sSxR171f2N3qMKjbY47/p7Q=
X-Proofpoint-ORIG-GUID: sC531ED6WYmHd1iWmI3Ol3JovmkGNvhv
X-Proofpoint-GUID: sC531ED6WYmHd1iWmI3Ol3JovmkGNvhv
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cd4e3 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfXwQJ+VQ/5Fb5j
 +LzK1PVBfkzUy5y/+LFL/huhkcuTlSEWuTCuHViJ9ADdQw7a1s/Zn775EbJLniWs4wUwu02e95M
 hLm+3rkwp9OwX5VKTZ3V04Ngk05RiopvbJPTOkcJTINXkoVlKDMGp+lSj22Z5Ee1qZGn7eCCmzC
 JWr5ZB660nEhY3Zok0obPzurqWJz8GGVSaHTar2KdiScVkvWFjIDDxL6PEp7DFjA9KXW6cs6G9T
 gMceib7e/FNp0BOjGWKpj5VpmEovAL+LPlpgLU82UEnUu0H4bmQNR6emcn8FVOZebbUMQl6c5G6
 uen/fMlEffRfS75pKyZ/xfTL70UZkqRUKgyCEbcdDHLmB+//zR7Cm8hZJDH+Oq7qsVsiqeIXoCS
 /FePo+pYMiygM6eEYMfip4MDjcgyb6lxqA4oScsIn22fKrPK8elwaNAZONjuiiav40R0jmT6heW
 oXTBJLDm6eRQVw3s8yQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240032

Add device tree binding documentation for the Qualcomm QCA6595
(Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
controller in M.2 Key-E form factor. When the PCIe device
(0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
automatically creates a serdev child node; no regulator supplies
or enable GPIOs are needed in the Device Tree.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
new file mode 100644
index 000000000000..ee06a53ea26e
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
@@ -0,0 +1,41 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/bluetooth/qcom,qca6595-bt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm QCA6595 Bluetooth
+
+maintainers:
+  - Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
+  - Rocky Liao <quic_rjliao@quicinc.com>
+
+description:
+  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
+  Key-E form factor. Power sequencing is managed by the M.2 connector;
+  no regulator supplies or enable GPIOs are needed in the Device Tree.
+
+properties:
+  compatible:
+    enum:
+      - qcom,qca6595-bt
+
+required:
+  - compatible
+
+allOf:
+  - $ref: bluetooth-controller.yaml#
+  - $ref: qcom,bluetooth-common.yaml
+  - $ref: /schemas/serial/serial-peripheral-props.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    serial {
+        bluetooth {
+            compatible = "qcom,qca6595-bt";
+            max-speed = <3000000>;
+            firmware-name = "gnnv20.bin";
+        };
+    };

-- 
2.43.0

