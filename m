Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399783;
	b=PusyO8YJafTjmW+pOdYjCwFJoP2qGDlk5lX/bU8tRV9R6qv73V2DOI52A6wu00H3TyJq
	 fQvMj2jd1QyQ/ia9T7S+u6xvBQ9PdhRAa3eyuq7ovBNCOJrPmEKeeEdt/Aj89MNU6+SZG
	 azAjNQqkqF0wxP1LWpNeyRF45Yttx5PO4ruAbkNeRlThv/ePESfobDBMXUk0NmPNxk6DK
	 jiHD4iPe6KQZlLleS+2oR0/E8HyJ1RMJFdOwxHqfGJUvVt/5brYJZ70ChYMEHkvch0NBU
	 swR2yRmOy6/2iWG+X9vqr/kxpqfn6a0A1dZs4veaZAAw699rpJAmTvMUS1hqo3nc5WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399783;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aeWlxbsKr21ftxwOdKGl0cwPyEEWCLJX3/vKq37FZpc=;
	b=Ods7d4iu89t3e7ibvhVJRl5dq5HnlyxrSM1+IvEmhMkr95Mv0joUuuiXGvGy3i+/3XTS
	 j3I2Kjw+o7wSmOlQ/ZBz6b//PG14C/+Lp/Ca94JFIFgQIoeTJehTjOEZPaNk62uixO2XU
	 6yi8y/ovSGMBJHy9425qrVty+B2D4hN2mBb8ZTal7XmsNxTq2gEfa1bLQzy2H7hRPE368
	 iWAs84vUNUM5kHVOuHjZK2RDRhlp6+rdcomeMW5Jhp+3j21r1J/ioEoYfjIUfypsuOiJx
	 48mUXpOfCeU4ib9A1aBn72fQAlacLsQIzlcfKN6fiLPi2XK4daCsnlWeYkD83UDCkbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+c9uzOx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ss09M/QV";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A89606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79A89606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+c9uzOx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ss09M/QV
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bUfW088942
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aeWlxbsKr21ftxwOdKGl0cwPyEEWCLJX3/vKq37FZpc=; b=o+c9uzOxuaQCIuE6
	eO9Oc5foSO0Nzrh4egog9pdcRphHFTAU/uDIcEA+OcebHgXND37G1IBRgI2FfcQl
	EJmHD7XbhOfLHbDxxhZxoH8m5QLd/J0zYRkbj4s/ZATTVhbgSXjoZ3RJ45AFBCBN
	hFE5MrI71ARbqZL/3pGm+34MNMOJqN5PZOmpLEL3OGfpI9JEuCtETg9yzvmwQ6Lm
	mFukZXgROsXL0QNegYZ8zh+kLb/WsLdSmErYLkfMuj1Fvr6sHCd2O+3AZvqk3RmA
	7+XXi6NFqWUlKO1jADEAmIpOD+T58jrn3zUGXWKXWMj1l2TspCy0qqgVWpA4cxlf
	G+auMg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbqvj0bs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:43:01 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso1283266b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797399780; x=1798004580; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aeWlxbsKr21ftxwOdKGl0cwPyEEWCLJX3/vKq37FZpc=;
        b=Ss09M/QVD8SETtpkZ7tbvzPrZVjEB1P1NYTqTD0iRCWPzwnKEZJUWe5n0mVuDhHgX1
         ZlpfsDFidzwRxXc13C2Z3F2Hza6vVL21yTsROoSVxS/TQbIlcHM7DN1lzulpUYnTZh2T
         h0s1ogyiyznJn1QJzNxtEQcRcxtl8BjazWYl4sjHhXdnxOOgOIccKR6boHKEcViJlTO8
         w0w/COIGoVb8JJMy8oWdnZFlEgif5eSaAmxyt9gG94DSjLeZ2Hn9+rVrarj01C6ixVmK
         shHVQ2Fd5bApxaPZKt6o2ynKt6zdgXGYLiwm60klmL7RvpDvXUpkrYUU6DG3NssJMH7o
         gFvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399780; x=1798004580;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aeWlxbsKr21ftxwOdKGl0cwPyEEWCLJX3/vKq37FZpc=;
        b=edqdSLTqYG2zljkrgwmZRPOJoI8jsSVVbsJgLaBR+YngkGJKNLldOHfcUMM60slNta
         UWy056F0XQ11PW+F6JYYO6gWVPZmWgGsCsi25g+L7ZMsOn7PGJ5tza5OEE7b3N0TubCy
         i2cJphm8dJrP+f+aVjqdZFEjMinZYvmdX2s+QU/RuCm/Tm1nkcv7zCIaAPzZc8jiAefJ
         WQ49xe4oq3Tof7FJsg9f5/kjqzRB8xktsvoUUGgQDFVxbbFWUQ++PlkLbHqjEeQv2sp3
         5uZn6aNl+F2JWYoTiUbBTlBmLiwGpmXdwOcAt5e878kKJjxwVrvpXMZFF64PTjfLOI/+
         2UFA==
X-Forwarded-Encrypted: i=1; AL+hErF0bS1hvPq1sqDBFDw4IR7ruTL4OLBRWp05WZROq41njX7PYGev+IjadaWx00R7SeIM6802AHBUO5/BC9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq2WF01aWQJc35EtDYtWYUUH4QsI0mHrpn24C04FU015SVVkGl
	pwbUkT8iDCjPEUwhNLwcQGpArE0QpyLbTuvo3HMIbuUvNW92ye0G51K5YAyPhJH8YRN7FEoxtmh
	QSye3mTi1wOG4TMcvarBAoA4Sh7qhKamZS1Txmm4JSKzSbenEOCGWggP3b2mN7jqkZ8g=
X-Gm-Gg: AZFdTZfCdxz7bTqdw0aD4s7f5lwuOE2ZR73OkJdjE+bSCgyIPaIgXmpSAsNjMy7qgkS
	rlSGxeBklQgy9PeFs2iOREQgPkCYInf0+IPpXN5/x73DnhEMzGuzwuUSBylUJDOiz+6QKLm/5nx
	8tEzq7jals0k+qPwodHk89DDovrrcRA6ULEVylcX/+eVpY4T85pKku/88f3SozHEQ8wx7KsKkbQ
	14RuWzn9Ug901EcKddH8jkxs95IDeTCqqrulT0RVRaWO00gNSM8+ORuihD/1hht8s0TjKX+16fI
	NHcJ5Z5irqzwmPCLPYG12b7UCABThVewka2nDiD/zt3sqc5itG9njv2pb9kDBiVEV0huXTLTLOy
	/YLG208NfTr6rz4cmwoLg1+d2VX017EtB7cITyw5YKa1mIojHb2W1o38ksFMol4qOZcJ+/dZr/A
	No0/1nokjrfdf/E+v1
X-Received: by 2002:a05:6a00:9503:b0:8df:f722:c19a with SMTP id d2e1a72fcca58-8f0a360f9b7mr1119771b3a.52.1797399780432;
        Tue, 15 Dec 2026 21:43:00 -0800 (PST)
X-Received: by 2002:a05:6a00:9503:b0:8df:f722:c19a with SMTP id d2e1a72fcca58-8f0a360f9b7mr1119744b3a.52.1797399779851;
        Tue, 15 Dec 2026 21:42:59 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1aede0sm3924415b3a.35.2026.12.15.21.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:42:59 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:42:44 +0800
Subject: [PATCH v7 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
 address layout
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
Message-Id: <20261216-nvmem-byte-mask-for-split-macaddr-v7-1-4dfa1b4e15d3@oss.qualcomm.com>
References: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
In-Reply-To: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        loic.poulain@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        mohd.anwar@oss.qualcomm.com
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797399772; l=5277;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=lvg/XvVimby351UnM4u8Wn4UV/VJxSm6Fonfi7V9VyU=;
 b=cfcLhBSZmE8FXuvLJWqPkS7LIf2GqYxAbRV8/tWnFYGBtGaTAg+LCKTAt5KtZ6dbfGBU8JRBd
 HM6DQK8+XvzArUs6Oq5i7Pn5U54ziKWgEBIKoTKKNLSTH3q8D8lAnDs
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMiBTYWx0ZWRfX6CbNWTdOvjxO
 r/6wtylWzc5/y8wjPfVjMlaYIGxiO2fpfUPB2lk89bQU8EjKgapxhvIgmeA30Bqmain5X+9LNg3
 q1J1rh9DfUt7A5BEMZeu/pzuepX+048=
X-Authority-Analysis: v=2.4 cv=bb3+w+PB c=1 sm=1 tr=0 ts=6b2224e5 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=pPdH3-osudoqJMaQR9wA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: qYjQoNfvRbSvT3yJHWBUIndfWkFnP9k3
X-Proofpoint-GUID: qYjQoNfvRbSvT3yJHWBUIndfWkFnP9k3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMiBTYWx0ZWRfX0v27KlTOkGF7
 3J8yaAQG6IlVoKM6qKtfWCNFhkBX1VRT6tRD1T1GS5m0gQcmUxWduY+JYQFLwUmLkP/mgURC/co
 vPNMvH5demCUUgExF1UchunDnRhYTILlPal/jhSIscWrF6QssXnQEKlsKGh+faXGRhvxBJC0/sI
 MHj+imaYGeR1OP9qGrxy/jYsmTnNT5JVxM1Lv1YM61vILpGrcrSk2/Z4TvW8abfys53B3+WvAR1
 cVv2/pXkrbKboPxcS2s94flZjfxwPNAoNdGrqGvyuyzqPlWmDQBBnmt/NvPZI938HATm8OwNjhN
 o8oIuHKPrKV4yv+D2gZwAxs8IC0gNTE8XUqDEOINNsxUa0Kh2weyXyVXBNdSvqgEjTo7RJdiaQ1
 1IpaeOHJTcQABIZooTgXxGdS8NQAz5yrEdqGMNjgkZrs7fZIl/3zhkuUKBrW/MlX2Ud87iHDsTM
 tiiLFx+I49rq12XxbvA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 phishscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160022

Add a device tree binding for the Qualcomm EUI-48 address NVMEM layout
driver. The layout handles cells whose physical bytes in QFPROM may not
be contiguous.

Each cell node specifies the physical offset and size via reg. An
optional qcom,byte-mask property selects which physical bytes contribute
to the 6-byte output address; selected bytes are compacted in ascending
bit-index order. Without qcom,byte-mask the cell is read as a plain
contiguous block.

Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
the layout and its compatible is referenced in the binding example.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../bindings/nvmem/layouts/nvmem-layout.yaml       |  1 +
 .../bindings/nvmem/layouts/qcom,eui-48-addr.yaml   | 98 ++++++++++++++++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
 3 files changed, 100 insertions(+)

diff --git a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
index 382507060651..66ebda995c58 100644
--- a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
+++ b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
@@ -21,6 +21,7 @@ oneOf:
   - $ref: fixed-layout.yaml
   - $ref: kontron,sl28-vpd.yaml
   - $ref: onie,tlv-layout.yaml
+  - $ref: qcom,eui-48-addr.yaml
   - $ref: u-boot,env.yaml
 
 properties:
diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml
new file mode 100644
index 000000000000..fe5cb0a3bafe
--- /dev/null
+++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml
@@ -0,0 +1,98 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/nvmem/layouts/qcom,eui-48-addr.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm EUI-48 address NVMEM layout
+
+maintainers:
+  - Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+
+description:
+  Layout for reading 6-byte EUI-48 addresses (Ethernet, Wi-Fi, Bluetooth)
+  from Qualcomm QFPROM. Each cell node declares the physical offset via reg.
+  An optional qcom,byte-mask property selects which physical bytes contribute
+  to the 6-byte output address; selected bytes are compacted in ascending
+  bit-index order and unset positions are zero-filled. Without qcom,byte-mask,
+  reg[1] contiguous bytes are read and the remaining output bytes are
+  zero-filled.
+
+select: false
+
+properties:
+  compatible:
+    const: qcom,eui-48-addr
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+patternProperties:
+  "^[a-z][a-z0-9-]*@[a-f0-9]+(,[0-7])?$":
+    type: object
+    description: EUI-48 address cell
+
+    properties:
+      reg:
+        maxItems: 1
+        description:
+          Physical span within the NVMEM device as <offset size>. When
+          qcom,byte-mask is present, the highest set bit index in
+          qcom,byte-mask must be less than size. When qcom,byte-mask is
+          absent, size must be between 1 and ETH_ALEN (6) inclusive.
+
+      qcom,byte-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 1
+        description:
+          Bitmask selecting which physical bytes within the reg span
+          contribute to the 6-byte output address. Bit i set means
+          byte i of the span is included; selected bytes are compacted in
+          ascending bit-index order and remaining output bytes are
+          zero-filled. The number of set bits must not exceed 6. When
+          absent, reg[1] contiguous bytes are read and the remaining
+          output bytes are zero-filled.
+
+    required:
+      - reg
+
+    additionalProperties: false
+
+required:
+  - compatible
+  - "#address-cells"
+  - "#size-cells"
+
+additionalProperties: false
+
+examples:
+  - |
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        efuse@360d4320 {
+            compatible = "qcom,nord-qfprom", "qcom,qfprom";
+            reg = <0x0 0x360d4320 0x0 0x8>;
+
+            nvmem-layout {
+                compatible = "qcom,eui-48-addr";
+                #address-cells = <1>;
+                #size-cells = <1>;
+
+                eth0-mac@0,0 {
+                    reg = <0x0 0x6>;
+                };
+
+                eth1-mac@0,1 {
+                    reg = <0x0 0x7>;
+                    qcom,byte-mask = <0x5f>;
+                };
+            };
+        };
+    };
+
+...
diff --git a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
index 566304ed4c78..d7f48d4ed1ba 100644
--- a/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
+++ b/Documentation/devicetree/bindings/nvmem/qcom,qfprom.yaml
@@ -42,6 +42,7 @@ properties:
           - qcom,msm8976-qfprom
           - qcom,msm8996-qfprom
           - qcom,msm8998-qfprom
+          - qcom,nord-qfprom
           - qcom,qcm2290-qfprom
           - qcom,qcs404-qfprom
           - qcom,qcs615-qfprom

-- 
2.34.1

