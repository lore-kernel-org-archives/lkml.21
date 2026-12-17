Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496059;
	b=Ha3EHHUXOnB01+QG+zax0nfQ09mL8AfTJcSNPUY1tzGHfkd7Jb0cikD6DucDiGHXj+5O
	 Y1/y+gs7QhiEgVs4hPXr4AY9OMc5cEX25vUmL3nWkQ/SyAcumUMPZECZLYGsMkisXTkhL
	 TNKOBrQAUFlvlyk1b2aqOuQLx/syAy3OfAA80IyyTWLiWsMj7qStm/TG3ZkSqgar36ENy
	 fQCftcXC1nBQdVPs5+FLTjL67LX+lB2mx+Hb07lS/Xf2aDjFpegif83uO90GJ8hUu8U/D
	 s06g2PHv98AQtIGjxMWTKHUeWAImUzyLKugMFDwRD9ai5cBBQwxQ9gDU0kW/724xVEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496059;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7VhwSP439x89nioi2qJgHdJsG0p0Wp74rIj1f9toJ4k=;
	b=I6k3XGJcFfItkz0ZElBUkgU7GTizZZKkpDykxyIqS8L+0BagFFr/RhEAG+49xWGEIzVS
	 E1Jk9NfeqnbvgaYCM+ZNp6ImB5mmlLoDq2CxhNz7MTY4HRxR9U+C5ucCT9QHudUtjy+PG
	 HNKpzqwfLkXQneBW7IlBwXAiUjcaCCLKO8s31TrQmG17O9CO3nN6LSUpOLeGxCr1jYzlT
	 vFqC4zr8wmM5+3Ym51XQBDlnEkZSfetokAnIVHRM10/ydlB5DOl95kDoR67/0WDkI80Bf
	 2Tqt7Av0icpRFRx4ynwn+Nc3ClApaG2AWtsvHAMBRcVZkR28NxPtCO5Pp+ysHo+kpcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nC7SA40L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PN2vugcC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5234606A683
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5234606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nC7SA40L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PN2vugcC
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7boe81859840
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:27:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7VhwSP439x89nioi2qJgHdJsG0p0Wp74rIj1f9toJ4k=; b=nC7SA40LALzovX2T
	/9XM9AeF9c8aiQGNWGMl0s8nPIEbiyLBYipNTBN/WhD+rfB+vsvQy0sTT4z8ylW1
	Wa3zOH8CaltkpHTmwbyZq2TvK3knPWJM74WPLGzuV/KyCm0oeqvdTDeI9EMv++ux
	bPn1/A/xXfacpSkmJnnpFE78YYj+SJtkbyzjxtfLtc3YBXT4ADQO63MsYX7Umsuj
	psZD3yOwJTWAPp8zpw7V4USDw0leEgAeb8nxnGYnTZIY1Ckz1FZSxcyskB2TiobI
	1A6RGCDziP1Jp6Nb4ulUKx2FOjwnjY64nUadT4xLnlalZV47uy5c3XGKu1+8B6RP
	m6GGtg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51chq1y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:27:38 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e052d513b9so412310b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797496057; x=1798100857; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7VhwSP439x89nioi2qJgHdJsG0p0Wp74rIj1f9toJ4k=;
        b=PN2vugcCJBqmI2vTL5KLedUiFXKKqSAUc0eKWgSTAV31vlm7f4koJ1qaAlK3KE+zVr
         LX1tZ7MbxlYn7psLVxUXOVLKqSXb/ar7IFbbyr11YOFN0oQWWSaT1EfK8f1oqrwhrkJi
         zbL7b4RJDlPEl3AYrziVOAvtL3f8kWjqvhVy0dYGk6IGXrS+0ePF4eXy6oFv84j3/Xsl
         OUOqyL5uqEfuWQlagrvnqUPSP4Wu6SQqtWVdZzHvipwU1d2EZhMa+MvORDYiI3s2z8N0
         oXpo/5A9kKPPaLnyNqTpE7J5iriNx3l31pwrd2GQ+hKsBmkKFrP307giJEGT+RZeF5vK
         z+jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496057; x=1798100857;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7VhwSP439x89nioi2qJgHdJsG0p0Wp74rIj1f9toJ4k=;
        b=uyMPKra+QmgvO2JqBMkX1Whlq78sFq2QtAKrGoLu3RDqfbALjqjIwRyBuNG2E4ij0q
         6yPRdUF1l1S2qIV+FqJAnCwSY90fR9lXYC0YSLR60Un3aeQ0suxNi1MncU840OoF8V/7
         hDCOB3tcDQTDMEEXnL5YC6hAvlD5OHHD+lf0MM/gJre/FxMHFbhPZVLRCrdixoJYckfo
         pPXcjNH4tJhVsfkTz+HOP48e6ub/KUgUwvST18U23u0sL1WHygW0WKBARSAWEHOC36ot
         SnpgXgh/6JG3+A7Yl+I3LM/KlqDEbLUh2MlPyRvvrezpQY65G7XMD8SnDlX8ZQa8MVfJ
         IWBA==
X-Forwarded-Encrypted: i=1; AL+hErFq0tmQcUVLrBFIL4hOWhXpobJCeXgByAL73YM9ApN7hItJ8ruyR9F/j3maR0notavxebs4dhRj3QTNI7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuqNl+F/T0QVoWKXAc0ClVsyWKGTGUgBN4kYXSwOcGVoopYV4/
	vMrh+GtwFJnf7uQlBjNt182npwn71qqZ0+Y9DUWk8QGSx6wDRk5n9hvisWVdmJemjcLqKdyxB6c
	lHjdRvc2iNaE6/B5SwL+Nww8ESkKcAhqSAWRa5AMAmyNWUF9COUq+Cz2jjuB2ok0jzVg=
X-Gm-Gg: AZFdTZdkr71G9PBtPP+RiRkjR0u48xTUlW3iNXbZU3dGDfd/jU03ooMuwHuC5RSx/we
	bnDKlw9tjrtIIDsw0D2Ht9ocD26KZzVjrl0yrUiW+w8ujOAWvyNWSYVCY5vr1YXPzja+9NCkm/O
	8dZEfFlpS4M00YZNjPoR2Bm5U8JROJnOCLgbWkv/KsEb+YyZnz9qA6zcYrnCoPMRSwqsz4hHNG4
	RA+AnwvaF0jX35k9wpjNW6g62/KQS0pEkrqdJBXvNWY9/kC7+r0G1GKPm8MIfS66AzlUtAERqb6
	tdInUUX05FoP9rh33CYrTxWeVyoST/4xIGekHC1DoNOZkSAygy34HP6SweIGifpUEaqcEPjAqDW
	78j/nU/ofLzPdf6hmVwhDrT9YMmEqblzUoLvGvhuYe+BeE6mlO1TIILWTh03AHBc+cKMUJuaWbL
	KxU1dNdl+FlV6StgAN
X-Received: by 2002:a05:6a00:4c9a:b0:8dc:7ad2:b925 with SMTP id d2e1a72fcca58-8f210609210mr757500b3a.30.1797496057427;
        Thu, 17 Dec 2026 00:27:37 -0800 (PST)
X-Received: by 2002:a05:6a00:4c9a:b0:8dc:7ad2:b925 with SMTP id d2e1a72fcca58-8f210609210mr757480b3a.30.1797496056899;
        Thu, 17 Dec 2026 00:27:36 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm7529100b3a.22.2026.12.17.00.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:27:36 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:27:20 +0800
Subject: [PATCH v8 1/3] dt-bindings: nvmem: layouts: add Qualcomm EUI-48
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
Message-Id: <20261217-nvmem-byte-mask-for-split-macaddr-v8-1-fe594aaa9653@oss.qualcomm.com>
References: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
In-Reply-To: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797496049; l=6631;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=MDPUBI8WQeiX2MBqkiCZPHU+e8glIPeuhReIQgGEeaM=;
 b=V88hdSv69VdtJn+1rUBCIPEkH1aQe49ouQXMQYEGEO2YzKIwOmP6H8Z/OVinwRdWCbS6JHJqT
 dvsRIy9rwKtAAckGyWDqAeHH/J01DlxX9q3Y8PvX75A0W0/rVpU5ng+
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX11bvLmKBGF2t
 pK31ENGC+lcqTOH3UdwPPwJQ0IAC9uddBexT40irH7WQcIBjQsAZClpJ1F0/UKWROuBkQLv5ow3
 KyVlbVZtl4o5ADjf4Skipt9GfMMKek8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX80bfq3GGBobh
 kea/+SW+Ro7+XPPmfcT/tvbWqm4n9o+1XPLDopxJ8mTqB9pGF52Nbdk4swXo7ztZkC5tAs26ULs
 IIErv6o8th2ScqzYDG6OyeZh0Rv3l7WD+wGi5Ozgsc11aAPb91Z+q0/ZOck9F9F2o3Lrxuyncu4
 Yiu/3efWiN7ZTK/1j59a1LAxP/wvT9uGkoZras3vU31b0uugXPWZKdHmVBjyWblzwnNRW68kLJA
 Jn+664FSeVueGLINO/ScRuoeKdx9y6+KjW/DgtnTHiX+iLGtkEb963gig8cqvmfdLBQ7lVpD+Yp
 cnfE6lU+vgM0uBgbXBSCeWB4i5vgO7tacJTmIMSylnASdZfR1QAI34uZbx93kl9h3HTOIEYRHj/
 EL5E3zCtdok42nsQAHFtOlTLsY3sXgTmV8y4X6OMKCYehoHE1B0K1svuts0M3Ilpj2ISfVoetCU
 7DO5z/c5npvGKSQRnMA==
X-Proofpoint-ORIG-GUID: Lho_cD2v6VVZuLMV_nWyQ8VloBHkOTQF
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b239cfa cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=MtzjFkNENXciH4H4VV4A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: Lho_cD2v6VVZuLMV_nWyQ8VloBHkOTQF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033

Add a device tree binding for the Qualcomm EUI-48 address NVMEM layout
driver. The layout handles cells whose physical bytes in QFPROM may not
be contiguous. Each cell node specifies the physical span via reg and
must carry qcom,byte-mask to select which bytes within that span
contribute to the 6-byte output address; selected bytes are compacted
in ascending bit-index order. The bits property is incompatible with
qcom,byte-mask and must not be set on layout cells.

Plain fixed cells that do not require byte-selection should be placed
directly under the NVMEM device node alongside the nvmem-layout node;
the NVMEM core handles them independently.

Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
the layout and its compatible is referenced in the binding example.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../bindings/nvmem/layouts/nvmem-layout.yaml       |   1 +
 .../bindings/nvmem/layouts/qcom,eui-48-addr.yaml   | 137 +++++++++++++++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |   1 +
 3 files changed, 139 insertions(+)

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
index 000000000000..68b868a9e389
--- /dev/null
+++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml
@@ -0,0 +1,137 @@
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
+  from Qualcomm QFPROM. Every cell node under this layout must carry
+  qcom,byte-mask which selects which physical bytes within the eFuse span
+  contribute to the 6-byte output address; selected bytes are compacted in
+  ascending bit-index order and remaining output positions are zero-filled.
+  Even cells whose bytes are contiguous must set qcom,byte-mask explicitly
+  (e.g. <0x3f> to select all six bytes in order). Plain fixed cells that do
+  not require byte-selection (chip IDs, calibration data, etc.) should be
+  placed as direct children of the NVMEM device node alongside the
+  nvmem-layout node; the NVMEM core handles them independently.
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
+  "^[a-z][a-z0-9-]*@[a-f0-9]+(,[0-9]+)?$":
+    type: object
+    description:
+      EUI-48 address cell. The unit-address is <offset-hex> or
+      <offset-hex>,<index> where the optional index (0-based decimal)
+      disambiguates multiple cells that share the same base offset.
+
+    properties:
+      reg:
+        maxItems: 1
+        description:
+          Physical span within the NVMEM device as <offset size>. The highest
+          set bit index in qcom,byte-mask must be less than size.
+
+      qcom,byte-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 1
+        description:
+          Bitmask selecting which physical bytes within the reg span
+          contribute to the 6-byte output address. Bit i set means
+          byte i of the span is included; selected bytes are compacted in
+          ascending bit-index order and remaining output bytes are
+          zero-filled. The number of set bits must not exceed 6.
+
+    required:
+      - reg
+      - qcom,byte-mask
+
+    not:
+      required:
+        - qcom,byte-mask
+        - bits
+
+    additionalProperties: true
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
+                    qcom,byte-mask = <0x3f>;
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
+  - |
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        efuse@784000 {
+            compatible = "qcom,qfprom";
+            reg = <0x0 0x784000 0x0 0x1000>;
+            #address-cells = <1>;
+            #size-cells = <1>;
+
+            /* plain fixed cell: no byte-selection, handled by NVMEM core */
+            chip-id@100 {
+                reg = <0x100 0x4>;
+                bits = <0 28>;
+            };
+
+            nvmem-layout {
+                compatible = "qcom,eui-48-addr";
+                #address-cells = <1>;
+                #size-cells = <1>;
+
+                eth-mac@320 {
+                    reg = <0x320 0x6>;
+                    qcom,byte-mask = <0x3f>;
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

