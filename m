Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253900;
	b=RI7T58Lvx/WY7e2WKc9JN/qESdJ3nHkCXuiFeSFzJZr31rrQqpfWvHSDnaPUJn2Mmgm5
	 5Cgm4FUBjY9e/9bWu48bGFLP1vNTq9NA+L2orpaA04Gk46cj+gsv9bGrpILPCLGuiYTA8
	 JWetkh4pNIHUcIr/7abl1G7zXuDh3WnDYSoc1TmDjMLlngIV5ghS5WZg6wywTV6UtFuqR
	 0Vw/AoiF/kd5JPaUz4wlL7NItUYhd8y4LHUke1rI8W/N+vBkDq2Eky9BB5R8jRPK7lOcq
	 +k5emWwxnj2Z6FtgRD033J/8HPK/R8Bm1jYum8L3ETa0sGsYTKliPJxbpAwFWbspQlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vJkbB3FhXUMPR62keBUlYHp9EIPXtxtR7jVp2sBzSBc=;
	b=04IBPVil7Y450gsyAz3s+tGmvBmI/VjNK0YFYK6Yo4nIjqMw97vVWyVWk0kTldtN/uSq
	 kdBZAaq4T1RshmU5d3rHAuw+Vk4dmEFMCAbNI5xuRgJilh7c6h8I7NGHMbeDMzPWqp+U8
	 /0oXm94HqXn7tVvSM518zGk7yYC4Jp7EqIUWqVomeluhlZRmMbOw77Zr3cqj6f8yUTVdw
	 IDziSK2k3B/MWPJi4n846nTn7w7rLs9yta41Z3jS6feYgL9FjYOJXAXHYwwKwDY+7juCn
	 ZBXrqztvHBkmQfAgvOAituw41qEIWQloQIr782dr+bAn/9Cx9v60K3PN9AxgjhUUSrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oMBHb7ZD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EQ0VENm7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16870606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:11:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16870606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oMBHb7ZD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EQ0VENm7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHLZP3307670
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:11:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vJkbB3FhXUMPR62keBUlYHp9EIPXtxtR7jVp2sBzSBc=; b=oMBHb7ZDVywo5Z2K
	I6nXGVu1oV4zulq/htBCnv3ovIl8jgygdKFmGdEuEjKEalS0L9BYnpcnQKC5WC09
	nkf1m9ChBWHy85PGYOV9eBXDBiv2EzLqoHWXU+oq/ibCpDjZXLoly06F6isoT3/Y
	zjloA6YoEuYYQFHUfZWB+a19VDU/0AWm0KD4V2rTrKzDKthwrds/eSXMfCGh2VwJ
	2lcYM5Nm7i9R0Q1tnF9WFUd0vKtGKvRJJhr/A32a+laAIoeI4LM1aRY77ghPyqSl
	tZWZVHmUiviiSJGNH9v9e6kSgnlU5Do21h0yulyshtzmz/joDXEbD5n/w9tyDWFS
	nlTP+g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdd98wwy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:11:39 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0651873abso34242765ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:11:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253899; x=1797858699; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJkbB3FhXUMPR62keBUlYHp9EIPXtxtR7jVp2sBzSBc=;
        b=EQ0VENm72m512rMIjzXE+4I3PRfcELqcfxlnrrHL5VWXpRkDwI7r49XdRMqTpg+O6Y
         IO6jHHIXWlhbNmv2ZY1aS+cAzt95Y1oBOhq97AydPkBabtEkG/YG///6DejrCdhRfwwT
         +DF+ToHAEuK22ahqCOiMMQYUCqYUMre9hhNVSiRBypnePX1XqVw1uSXw8Ndh9ZUbQbTm
         mNHuDL5W/OkdV9BTRuxdxTC9TqaPEKbZhodhPkI0QkJjy10DzymmLzYJJADH80QiJBsM
         HTuYyKMY39dEMqw7PCmghRXby5JqolVFlD1EX1Wv7aUm6PeWLI3pOkSIl+O9oAo+WaJQ
         ZIIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253899; x=1797858699;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vJkbB3FhXUMPR62keBUlYHp9EIPXtxtR7jVp2sBzSBc=;
        b=2Btx+jdIxx/jEQOkT7msCKupB5/2SGNYWgjT5+QSkyCOHBHA/0Bwcz80nRKb9Sed7K
         x+OCEBXY4VoOziappNAah4U3W13+mozbGpKajy2ktJc4L5pBFdPAupllwYkecsW5USxR
         KicBm1+h1PiBXCY8stbFSz7BV6CRkrXjwQ2Vk8iw1SP1pOPJZgqrELo8+GUpHfDctlM+
         okrRcyAWL7tRGRme30TYfwX5y4F8TiMNeDhKXbqiEqZdUzZFtHlNSmbQeQGX2zFShx90
         JrCHwt0xbYiDhXOOcmsvNtwSvdECRSrvhtTaKJmaJ8ssVEJci95WEKzjxLfonruHu+GU
         8cng==
X-Forwarded-Encrypted: i=1; AL+hErHdE0/UTVb47fEx11O9Wcq9+CIQLmP1SVEQCXFV/MDKJeqOupo9lSxGUOTo8/sjnWfjbjh0RzA2BekGEB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJDRUcHE7uJPjVfc03rYOdD8NZ1zasQX5zdazVVURQuW9Zewnj
	FD2hxvg/ToJxvYXv3V+e7R6CYuQL7oZo36su2ttXHYGRSM+gEaB+BxKLItg2fS914+GNStt9W+A
	6miPLoNdPx/+1XEOp6lZYHbvaJgbbDHmAdQz/YrfWfxIIkU1cusBXBxKo+PDgFapS4y4=
X-Gm-Gg: AZFdTZeY9jjOtU1AXn4f7BnasUd73oCK0AK6ukAWuEwPU1VbeAHxJalUnCOOApZAwco
	jddkgEsAAcD004r298hAAHsQzPIXlwJpGzgFALb3JjC8/bFzQKhgcn+/PHJPTKCnFPf66SErPJh
	amBYaXd0P6BC2jgzRkM6QOyajfb5D0mpakkzhoZzPQy+7rr/PPTOO37rbO4ikkd/pTHXIvlrVOj
	vJG8wnJx5RmWnkIs7+pQlwGevGxJIlAE32F2HE6oV9acGjH7vbgqa8f5nRPYK1FfAkCofNi08/L
	+ti8yT56KJ/HE2CDMExI+iUlj8bXxpr53e4snSDGk19/ec5p0ZwTZqBTG3FxzoYbCZFut1oiugF
	fvMTjQuG667b1y7NbixwNvcfdQSgOI+bBi4RZ7SoPvD05Hi2bYsXirptNn2lLJ2yVf7K35JIJjE
	NWT0MGH3H1Culk4fWtfanQ0NpJLD4soH4/u0z/3ghACFlpzh0BbG8KHkE5Ivm8OQ==
X-Received: by 2002:a17:903:1846:b0:2f1:5c05:f967 with SMTP id d9443c01a7336-2f49f559be2mr50681825ad.54.1797253898576;
        Mon, 14 Dec 2026 05:11:38 -0800 (PST)
X-Received: by 2002:a17:903:1846:b0:2f1:5c05:f967 with SMTP id d9443c01a7336-2f49f559be2mr50681545ad.54.1797253898033;
        Mon, 14 Dec 2026 05:11:38 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb82e0sm44648095ad.74.2026.12.14.05.11.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:11:37 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:40:59 +0530
Subject: [PATCH v5 1/4] dt-bindings: remoteproc: qcom: Add Glymur OOBMSS
 PAS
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
Message-Id: <20261214-oob-support-glymur-v5-1-7099b03ecc9b@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
In-Reply-To: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253889; l=5948;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=cZMcIPHFZ84uL85xAk/uCt5uCJGvCEH/OmSxr9GzoNU=;
 b=yTwgT1VYGgDOs0AQNL5Xj1PTm0tphoNXxXM6ofzXZMI/HhSCjPwZ72CEA2ozMXXRUjFv+f9ZS
 RZS4oO/R5l5C2ufhgX6S4/iIfdHQ0Noa1gy99uoJ/l5QD/MZNRtNf1+
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Authority-Analysis: v=2.4 cv=ApN7T+9P c=1 sm=1 tr=0 ts=6b1feb0b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=PECRw3tLk34I9mwI6-AA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: kw2YF0V12SfZrVMKRlJsdRvBNAjIYPFA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX1aktfkhQ05At
 TQmmk8aeO9lnOIQlaQftXZZx0dn9lgasXiJSyZkKnIoQ6ZrIyttgVmAH3SKTwbyjpX14QwbQBTR
 KBpBVGjr0c/YEhWw/naaCvGl4DoSbEMidrub64v3eG9snlvvdCVakwcer3FD7QWRvHtADQnN2ix
 4el/E9wgjsrPMWlQwgyrWE5vSp91i9XK0v6Oyi68XRQXPD3Y3bEtvvkYPJG25TS/qGawOw3nVoX
 59Ra94M7TvdbTGqT6ltw3/bQJm8BaR3c+1/hVkkITWj2Fj4sJJvJdje5S78QKTTtV3T7E4toF7J
 P4bfM0qiw2qn8THZwo5zGuA0p1pXL+Xf0wyNF44UJG9ZOyBGZZtdg4AvVu+VsYbvy5GAFTkAixe
 3znYAEJPI1I8g1GV2Q3wU9mgeeoyF3FrJgs2FAjJdeRYR7ig3wR+SVLVWEKaLhQu3GSEkTucSU0
 hCMqwAXvpt5HCLaDIEQ==
X-Proofpoint-ORIG-GUID: kw2YF0V12SfZrVMKRlJsdRvBNAjIYPFA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXzeVNlpUZReNA
 o65Ws2Z1xkKQJCabVnKB32EOZXidK1Dp0BavyvnIy1KpWk7qVGC8PQh9Bvs9+Y9AyZLJ/KjbfMe
 l4P08XkzdakjkSUCUv97K2r7Eyzb/DQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0
 lowpriorityscore=0 adultscore=0 suspectscore=0 bulkscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

Document the Glymur OOBMSS PAS node with its secure GLink edge,
shared-memory signaling, firmware carveouts, and power resources.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 .../remoteproc/qcom,glymur-oobmss-pas.yaml         | 154 +++++++++++++++++++++
 1 file changed, 154 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
new file mode 100644
index 000000000000..3aa96d2262f1
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,glymur-oobmss-pas.yaml
@@ -0,0 +1,154 @@
+# SPDX-License-Identifier: GPL-2.0 OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/qcom,glymur-oobmss-pas.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Glymur Out-of-Band Management Subsystem (OOBMSS) PAS
+
+maintainers:
+  - Anvesh Jain P <anvesh.p@oss.qualcomm.com>
+
+description: |
+  Qualcomm Glymur Out-of-Band Management Subsystem (OOBMSS) contains two
+  processors running Zephyr, managed together as one remoteproc instance.
+  The Out-of-Band Trusted Execution Environment (OOB-TEE) is the primary
+  processor. The OOB-Non-Secure processor is an auxiliary processor that
+  depends on the primary processor and cannot function independently.
+
+  The primary processor runs the primary image, while the auxiliary
+  processor runs the secondary image. Each processor has its own DTB.
+  The two images and their DTBs have separate PAS identifiers for
+  authentication and dedicated reserved-memory carveouts.
+
+  OOBMSS is booted by earlier-stage firmware and uses an XO clock and the
+  CX and MX power domains. Shared Memory Point-to-Point (SMP2P) provides
+  boot, shutdown, handover and ping/pong signaling, as well as fatal error
+  notifications. The subsystem exposes a secure GLink edge to the host,
+  with doorbell interrupts provided by the Inter-Processor Communication
+  Controller (IPCC).
+
+properties:
+  compatible:
+    enum:
+      - qcom,glymur-oobmss-pas
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    items:
+      - description: Watchdog interrupt
+      - description: Fatal interrupt
+      - description: Ready interrupt
+      - description: Handover interrupt
+      - description: Stop acknowledge interrupt
+      - description: Pong interrupt
+
+  interrupt-names:
+    items:
+      - const: wdog
+      - const: fatal
+      - const: ready
+      - const: handover
+      - const: stop-ack
+      - const: pong
+
+  clocks:
+    items:
+      - description: XO clock
+
+  clock-names:
+    items:
+      - const: xo
+
+  power-domains:
+    items:
+      - description: CX power domain
+      - description: MX power domain
+
+  power-domain-names:
+    items:
+      - const: cx
+      - const: mx
+
+  memory-region:
+    items:
+      - description: Secure firmware carveout
+      - description: Secure device tree carveout
+      - description: Non-secure firmware carveout
+      - description: Non-secure device tree carveout
+
+  firmware-name:
+    items:
+      - description: Secure firmware
+      - description: Secure device tree firmware
+      - description: Non-secure firmware
+      - description: Non-secure device tree firmware
+
+  qcom,smem-states:
+    minItems: 2
+    description: States used by the AP to signal OOBMSS
+
+  qcom,smem-state-names:
+    minItems: 2
+    description: The names of the state bits used for SMP2P output
+
+required:
+  - compatible
+  - reg
+  - power-domains
+  - power-domain-names
+  - memory-region
+
+allOf:
+  - $ref: /schemas/remoteproc/qcom,pas-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,rpmh.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/mailbox/qcom-ipcc.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    remoteproc@1f000000 {
+        compatible = "qcom,glymur-oobmss-pas";
+        reg = <0x1f000000 0x30000>;
+
+        interrupts-extended = <&intc GIC_SPI 86 IRQ_TYPE_EDGE_RISING>,
+                              <&smp2p_oobmss_in 0 IRQ_TYPE_EDGE_RISING>,
+                              <&smp2p_oobmss_in 1 IRQ_TYPE_EDGE_RISING>,
+                              <&smp2p_oobmss_in 2 IRQ_TYPE_EDGE_RISING>,
+                              <&smp2p_oobmss_in 3 IRQ_TYPE_EDGE_RISING>,
+                              <&smp2p_oobmss_in 9 IRQ_TYPE_EDGE_RISING>;
+        interrupt-names = "wdog", "fatal", "ready", "handover", "stop-ack", "pong";
+
+        clocks = <&rpmhcc RPMH_CXO_CLK>;
+        clock-names = "xo";
+        power-domains = <&rpmhpd RPMHPD_CX>,
+                        <&rpmhpd RPMHPD_MX>;
+        power-domain-names = "cx", "mx";
+
+        memory-region = <&oob_secure_mem>, <&oobdtbqc_mem>,
+                        <&oob_nonsecure_mem>, <&oobdtboem_mem>;
+        firmware-name = "qcom/glymur/oobmss_tee.mbn",
+                        "qcom/glymur/oobmss_qc_dtb.mbn",
+                        "qcom/glymur/oobmss_ns.mbn",
+                        "qcom/glymur/oobmss_oem_dtb.mbn";
+        qcom,smem-states = <&smp2p_oobmss_out 1>,
+                           <&smp2p_oobmss_out 8>;
+        qcom,smem-state-names = "stop", "ping";
+
+        glink-edge {
+            interrupts-extended = <&ipcc 56
+                                         IPCC_MPROC_SIGNAL_GLINK_QMP
+                                         IRQ_TYPE_EDGE_RISING>;
+            mboxes = <&ipcc 56 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+            label = "oobmss";
+            qcom,remote-pid = <20>;
+        };
+
+    };

-- 
2.34.1

