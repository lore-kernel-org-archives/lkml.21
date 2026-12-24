Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097853;
	b=5kuLbGr0ApoQca9ip8GRrcPiAaVmy0RUwIfYKwP/4yiSlcE4co2NWfKdCoLa6VeT3dTY
	 x9RnIurMkxyXBugUyI6SXHzqZPiwOaWyOQT7YS3iKiHNNA/5c0uIXk7IRnO+Sec9aUwRU
	 4DfpQRVYjbKLQcqC0oiEYcu8FAc9RKwY+34C/PlYWgNFUKvFjukNUnJUjPOfBq2XP++8h
	 wQ/pgbUxLdoCoCMhJdyBAH4MGDFvqheoNeu0pjoFrrReE39/wWYW5nwpuxsqPy7zgTncm
	 2dkiB+ADKsAyJ7d6XN2h7/GrJo0P0ZRfae45eA/+V3K7RZeWgsUJeCWqbYFeCuRmv8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
	b=D2gLKOVMRUqj8cVQ8ZRochUUraM6Vsx1P3sd66W5eewEd36cAeZWr962IGke4bJdfOwF
	 vm8TuNVZduCWCXVXQdya03TSfZbBNEZyNYoSLti9Y7kKIMy57Jt8whanA6EyCTblpMZHu
	 9BBf821TQeoDs8peLmYfzBoWxbjeKP0TLxnAsNedYgX3ZKjtNg3ImECbQGdvxhtqNeE3R
	 KhrhveCS4GqkmvgI0VfmA9YiGeHJhL3uCWe+xrMHjZX8qQ7PBCtcjGVvRi44ySptDB/AY
	 kt86w8p+oQC6CIbyYIyQ1JIcEC1aQsmL8HTZJ0sPNcAmh/h/bzrMUcZRoFbOm34LyRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or89KMWl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pi5oJAGT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D7C606A321
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D7C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or89KMWl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pi5oJAGT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SFbW3367077
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:37:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=; b=Or89KMWlqd7Bltlr
	cyrh0iz+zlQQMQ22n6/YUFG+VQwk6Nm6n0dkgW/TIRRry7Qdds9g5PpyJPkOQosX
	vMouaRO3eT9DebNxRQALoBgDVJBnVIaxqyrVndXLUcJFl8gWBihwAZoqiahD8I3M
	hU/MTJKiq+/CyM7YRoJu0KQmkcEBMzjUBViVeM4gLaazzblMzsrl4YOWfn8/PVK6
	AxzCsRulyDt26OQx7cf/QnIpBnQ19cGXgSde4aSoonOx/HMqtdiWUFRV8OhrHqUD
	hwx3UvztltjhgAQc/FgP9yJF2BLDVY+DXJp/u6atoplmR1UAsIoh6HPqiH4D4bJ3
	Rr16qA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0ug1t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:37:31 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f229e13935so2776688b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798097851; x=1798702651; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=Pi5oJAGThkQUC0IwbZXFrMiBk3pAytJo8qrMF+BQFY1MHkhKwFXZkxG7ll5fW0DI9R
         aND1dkjECLrsO4pWUG/AOFjUTHX7H4d3ht0EVm0+SQ9tWW5CSsZ7Uu2j5J79rwV0xy5U
         YOgnzOK6s339kSUATotNlEFOisVbYTp7hlOMsG9VOPCWdjpbzPDTwMsQSNNUZ4b95k4e
         U81X0/LyQ2Io6LlXTOiyFx/NMFZ/p4fc1HHxZrbB7XY2dpg0MvjQOOyva9ddtlvFuu1t
         71QOLjN7SFKxQKf+7EF2ylCXNxBooE01D+pXT8WrP+cOjQp6XGTmMiQrASTIqkoeWJLi
         3/Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097851; x=1798702651;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jI3aE4o9Mtsle0/pqmZG1LOM2qOaheIJ65FWVRXsdM=;
        b=l4gVyCnjkaABkRJsRxOZK5ajbqjf6LpZv5/RDf+GT3ct424535JIPGJ+9a81Z11Ln0
         HFhF49WJm7gWCPgGVChb0PirtOurUuDrTaG/87hm4tiBYegO3COYyPiVhXQCefTp07kU
         xNILct6LQqXwCcnc9OHb5BuXQ7e9v3PxJaO/YRnKInK/LYDKemBqDZiSYYho/YgTu7xe
         zjKFMb7+lbulhVVtaLocJRsSBNn/O2G8z+5IhJEdvFHn4k94MHQuNinDfYtoSYWKruFm
         hClxrZ5raU3/LBzvP/caSPpNaOJ4osi+hFXga3UAmMKjgd3bq5U9k8SKSz85E7RDL8z/
         xz2A==
X-Forwarded-Encrypted: i=1; AL+hErF7wJgrtmyJzMrqIafy1MquVD9F2SrjPI/AbNbgquhqRDdojOWXVMKO2kjLzPX2OXELgBqr1hFZTrQ50S0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHeQmbtPTEsdQS/WOGBJAW9o0MgATNZEbMhiD6uEzoxAALjnwI
	X+tw+f4QUU2lRrvBupCW6L/UKU1HghI4zh0j523fqNtqd3cdQmavQL1K/D1iD4uBxNHdSi9cBXA
	yoN+QkOXzKo8djcjm2SxINdKusOWll2VEFhiYudH9LqpwRZNMU6ADic+KpeDZopLve1g=
X-Gm-Gg: AZFdTZdILwmove8LoTrMaS33dqIYldzExqfA8NTZ4LGRI+PPzUP4Oq5BGTsLtRj/nPm
	T5dizRnNzHXS/sEfdUGlDXu9fLRNwts22I+LhHWwvR4TwGVhEwnntNFfaAGS6uqV47vLO3gc9s8
	RFIVNtEd95HQvUtAVuSuItmF6iE70aR6uBDx58BmTJWzxSVN1UYUIYGMyzELTnPFr09QamvSdDl
	cMj59+jMn5FBM8meb5Xoqp93SJ5qVHv76uTzv0y9RhVl50M0psbl+y1LzM+EM2Y51xA+SgdsWFc
	P8LF58pJUmD9RmK2jzm1fzjmF1hXYhtRPA1LAnmtevl6TJ01RNuQ0moWycZH4FeR+ZT67NHBBAw
	7hzR+aCFWiV3WGx4n03hmLYQjGySrs5pzROPLTsO1vX1q3aX+mVw55ddvM7gXnFbihEun6O0Asl
	pI/2DhuwZbZ77Fq9A=
X-Received: by 2002:a05:6a00:a21e:b0:8e1:b5e7:a95a with SMTP id d2e1a72fcca58-8f274e26536mr7095120b3a.35.1798097851327;
        Wed, 23 Dec 2026 23:37:31 -0800 (PST)
X-Received: by 2002:a05:6a00:a21e:b0:8e1:b5e7:a95a with SMTP id d2e1a72fcca58-8f274e26536mr7095091b3a.35.1798097850852;
        Wed, 23 Dec 2026 23:37:30 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm12603126b3a.34.2026.12.23.23.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:37:30 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:37:19 +0800
Subject: [PATCH v2 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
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
Message-Id: <20261224-qca6595-bt-support-v2-1-7c2117cba675@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
In-Reply-To: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798097842; l=1971;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=VdhkJlp0Y7g0jTLAdIgrqHSKiUffnyg54gpo9s5CTnE=;
 b=w+Toab4nVwr0RpBq/abRXdQoZSCpPyk4UAwb+ZVr8PN5l93bYu94Qc9hNDux6CdLlWiMvUKxZ
 CTHjII3GYTqA0Hk4K6+nRmOp9YdEB7si+pWStnvkHvCAhIuWIk2CrC8
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX1M+l0/jOUqIM
 yWIuXI9mUiR0ALpvQXxf/1+WleQz2fD6Tb2xe8vOT3AS7aNoa78EoRl4/OKrV1MWlh/JHjyZLyv
 K23499837SlU8r7ZY5OcezsVIYWXNz7HcTjU4gKoFI94hVKZ1o3eTGHNgVcPva8CkQrB206N/Iv
 oDK2qg4ridwgIbBoCg5EV3t3Q9DMYQ1V+rG09W04sKXXE5HNp1YfCLZNIIDcDl3CrvTKPBu1V0r
 y8DCY7/9h86kLGKPfnPOyt4dmmTWr/eG4E9IXWLEMEj75sn2qkGvDaySduU3ONVPU0CqobWHy2X
 Dcd2hZE2mlXyv+4A3BjtDYcZ+jm20MogsOdKwwL1u/K4RRjgwKSemrKrHiLG0sNieBcuHs1iC/D
 34rW8KVZ2dgw66LdPt7ypsFlZhJUC5kfKuRcrgCaoxStbItKHnS9OaSFUI8/23qIctwdP4KPd6L
 yXk0+d7Ci93Adqhk8Pg==
X-Proofpoint-ORIG-GUID: ogNmxQ2CIX2IfN9rW9Ue51qp1nokJk70
X-Proofpoint-GUID: ogNmxQ2CIX2IfN9rW9Ue51qp1nokJk70
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX+vgcstAZh11y
 IOxBRwPqKIyK8bFV8cfJhLiKoezlBjwR/HQuPNeldWEXzGNv4n33keoN34qbSg0MFSY8Awke+OM
 LeGrc+XkU3P3dMoVwgTu0LIXgWsTXTY=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2ccbbb cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=GJwfwH6uDBmCNSumD5EA:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240029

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

