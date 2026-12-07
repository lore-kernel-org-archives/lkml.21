Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641134;
	b=WbsNbq+AXFZRavv6bos/R0zH1JDG2Zt7bRxp/IiypWlaxlcZLpJ8GgjYhgPtFTPhkl4S
	 78c551RmMNepp5RrXreI3NBT57l+Hgi++1NPbbfwggQ/RbZvQqFYubr7zVLyuMhtPkbe3
	 KjPaiYySsC4EluIIXnN1qC5I2usqle+jbSJYarsMpVugA5LJ9vCBQODhguNvO1COa2H1w
	 grVex0q+ctYQzbM9wHOSRyh7rjEVYTC5P4Kvy9uYNukpEa0K9ZmL/RWDZTm0BDxz0tVp+
	 X2BL+K6rgsEvrF7vI2jbZSamA+260aUC3inP1PLjKJJNpD5eh4T0nKy0INpPIIHe/sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641134;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oWwLQGs/NKbmn1iDvlvGZXgylIcrfulxS6PoJIE8jUA=;
	b=2NCBKG70gPaj6cD5lwnWdVGOJLhfHJpDVsK50c/VHYwOVpZMOdIMD8En8wPeb6qkq6UI
	 DqvnjMHqg90sfFI/+XdLO2Sc+ER1JBXyuhhSAur8X5AQ0SsALVrh7AolHia12FhAhRkNx
	 G0m4TZXGx/QWm4s04GYsOOFwoURuzzNR2WSfMdFDXh99RJrb+IDAv6MrGgpoSJgzhmYco
	 To/jK2X7xOrjc1WBt9e4AAcQrIRztXYz4vEGPC4atU6Xbx5BP/wlK5jllQEKfWuiMDMvi
	 qUb8GEzheTcSaiy6y8FWPVNt2T4bd03s96s+jjPfi7GvpYedIn2/z0oHAYOxSoOeAeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=euLGEKX6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jm+wH033;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAAD606A33B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AAAD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=euLGEKX6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jm+wH033
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7APqKI1527274
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:58:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oWwLQGs/NKbmn1iDvlvGZXgylIcrfulxS6PoJIE8jUA=; b=euLGEKX6dcKqy5Hs
	KYIerAJsld9OSLc2bAeSa5AQ50SolK7FbhliE2r5Z655k3De9hP+AJZ/T2TZXvAf
	0OgtZxfu9mG7iMxbqkfWCkNRzd+49+fM+yp7zyltcdvMPK8tsVKabvpqDQPrHzP2
	c7uG0ltmkhUx/dsSaMgKAbuaWNDVyPH5coKhUtMjCvZPHHLQyExCy4D9uyCDp/3V
	ZDxOSAkd2QkGxx2f3Z70YkJkWGCaKkc7uxAbJXwjjtI2tH8kczfMK4wX+VpBhkHJ
	ekzrnvjT9ZKToGUvZKgtLzQ2T8PYCPtzS9k+JGdUA03slTJIS1yjhDFDcDONHVQl
	rIe6WQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsg66u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:58:53 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce13fef9edcso799121a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641133; x=1797245933; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWwLQGs/NKbmn1iDvlvGZXgylIcrfulxS6PoJIE8jUA=;
        b=Jm+wH033vZS2ny2kZdAMrbZ5tjq7MelYwp3g1pweilCG7VMHJWW8DmQUYFidnwhxMa
         o9StTxKB6vvcSky5HTLfuYOhCpAbVBhdQIzXkQRvbPV+X2CFcjKJixfsA5CQIiplwOTH
         Vfin5dTKfw3lGLoaXpa1bfBo5nxNeh9xYX7yE7lVfPTGb9D+stM24bzqWBB7jQQqBI6S
         GwoIosqvkPP70PUHJq00ubxhMV0BhU59injDhACezUOa5v5VWGEinE++DzhYxkP+Q51b
         T861jTtpIZ0nks7MBm59y1G5mm5cmIBT3tkkYPX4Yxw5CaBS9jTwYKTrK6wVzgJjXanL
         20HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641133; x=1797245933;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oWwLQGs/NKbmn1iDvlvGZXgylIcrfulxS6PoJIE8jUA=;
        b=R4uJ+wKNMcmNZft3M+ml5Q8uiI4eNI0Xye68pu0gmHw1USQu21OmdniX4Q0HwNZjPC
         VJ1lsQ1CgT2dZZhTAhQ23zgOOE40SeJmPTyLVhXs8p3N3t7YHfQI1Cq5+/Uf6uoFo1fD
         RNnYLExRSfPwGRIzDI+avWRKOr2lDK0e+eVKXmD+qNL8MyUhiXhge5RM7QZd7uSKZysW
         +qzhXovvcsBw+Tk8HgUobugBLplA+78qlHcrR5ho4gAqiHEQts8I2Iw0NUSDkqXXD2K8
         A6ZVYc+I8e6l3pRHFFkHBYIypujPCLSai2WmTncYmjkbkhi/pHjKM0f+VbvrQhUq+5vd
         +TdQ==
X-Forwarded-Encrypted: i=1; AL+hErGnNWC0h3YgW8IWsZegy6yHxCuIrXxzUAcVog2MzwYuAYtvl+9rHcbopBOLPUQMEPhL143QDpoEiW+HoZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyXc9XXGUKJCl+c7ZkBu6I6m8OPUHJ/RiQwyoC7fgBpuKZgoQ2
	sQ2oQ64Gbh87ikEpHNnSGLRH91kliEI+ors7/U5Hl7B7XENm9qjYFBN6fH4IXerboouLsKNTPK6
	a49fz3aSFVi3i5eR6DCTLuZbnMSRdgB2F9bXwF6PilMfMnFx0Fv/LkYBnojjUEUyJYKU=
X-Gm-Gg: AZFdTZdn5PmoCyK4x2qV4EfhuPIh2AZcnE6E2/PiCXRkIeMtgNhRosATf42PzjXaof6
	xgxnnPfXiIGOoAs7hLplSAwZY54Nz4cNP0tzQxqXA7owl4JmRFlz9pWUZCWfKXNIwTzS38gfH8V
	DTYMP9IHl81ZOEcxiv3EHe8j+GATxrWyTLnHJBdIzhyRjRUob+Ey+5bTIuWBovUhNuXUv5q6+IX
	ZxDThae+I9Mh/mwh5dKdAPuD154fNUV0vZnI2anWVdq8ohRjNJ4jHLZRmdplgYrWk8P3YL8PdHl
	bhyyD4rGS5JceabCoJJ+vi9RKz+oRwp9rl/w8mO0DDTPdTAfuI12yUJVJ7gLv10TFls/8x8L70e
	nUeKkbXex3HWxYGrjr87CToQn66Z84SvPDCRtWnUMo5fBEJwA+sUPxYF28RdqBBj5UMvN3Eamdc
	dd5OLb65EGtL6sl9kLrAXbq2Vnb+tfshNV
X-Received: by 2002:a17:90b:2e48:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b7e57fbabamr4320656a91.29.1796641132686;
        Mon, 07 Dec 2026 02:58:52 -0800 (PST)
X-Received: by 2002:a17:90b:2e48:b0:3b7:e57f:ba82 with SMTP id 98e67ed59e1d1-3b7e57fbabamr4320638a91.29.1796641132188;
        Mon, 07 Dec 2026 02:58:52 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21914978a91.12.2026.12.07.02.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:58:51 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:58:38 +0800
Subject: [PATCH v6 1/5] dt-bindings: nvmem: layouts: add Qualcomm eFuse
 Ethernet MAC layout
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
Message-Id: <20261207-nvmem-byte-mask-for-split-macaddr-v6-1-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796641126; l=5071;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=kfvdiLMKFgQaNX0kkn4KlepghpjDh9fipVjYAhTdvjM=;
 b=ywY+tT8IyKQBxaVSh2Bso7SvY3XFeknQnvQKSOIuheugoCQCyBgKduDHgh0kUlXjidbgp1Vuj
 CyFvHGiFnd7AOFD4AFDngDcd+IKbPfj5VCEIHq8muFgjoFkEkckashK
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX262jPWZyFB8g
 HZlBvWLLflUbhpXDt0lfLzz0fp9UbDlR4LHKYDUoKnRAL2CbOW7S1UBHFVYGhkQGypl9Ks9PrzO
 Lcnakj4zxk+lOp1cvdqboNtabM66y9Q=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16916d cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=MMB8tABw5GYY5NK98d4A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: VkVPGyrCBAioGhJYudoJZQpmd9mDzSnt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX6pzytCcVHiEt
 UbOlnihSwy+9G1vqmH5NEGBvdCsLpF7Z/4jxuzM2piYDlGaKCAyFoO+ZL90J9EVPvPhVmDodo80
 g9IXhE4eQPQR9wxqswVe6LbC3S458Vqq7TfHDaKI0JAK4Z5h08p3uIqO4LUlkB2LLopW+kCHMGg
 jMv0eyIZJunTA/gBnqb+kG/OS49HdYcDago4mDJzLAdFZXX0yei4GAq6TEF82524NIEQ6R3Jcnw
 lEBX94pGIM38Pk/A0QFfv8I3Pm464uMDLddLLLSfOE+9VhNAuKY0QkPVg58oMOEVNztcBQEGFan
 HSLM5+kU/LJt1SvC3mkAELscr5DmHFc6ouas/VtvtM8IMoIOfMdGcRm2swfL7o+aHgZKO0bnt9H
 8jPrWxMiH2odUDV20DrL46nw2uDyr2xuL5KI71raXv1ENk9tmzrJwTOpf0xtywtIaj49w4Hd2jE
 VUdawUy3Uz6RH+j3+jw==
X-Proofpoint-GUID: VkVPGyrCBAioGhJYudoJZQpmd9mDzSnt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070033

Add a device tree binding for the Qualcomm eFuse Ethernet MAC address
NVMEM layout driver. The layout handles cells whose bytes in the QFPROM
may not be contiguous.

Each cell node specifies the physical eFuse offset and size via reg.
An optional byte-mask property selects which physical bytes contribute
to the 6-byte output MAC address; selected bytes are compacted in
ascending bit-index order. Without byte-mask the cell is read as a
plain contiguous 6-byte block.

Also add qcom,nord-qfprom to the QFPROM compatible list; this SoC uses
the layout and its compatible is referenced in the binding example.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 .../bindings/nvmem/layouts/nvmem-layout.yaml       |  1 +
 .../bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml | 93 ++++++++++++++++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |  1 +
 3 files changed, 95 insertions(+)

diff --git a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
index 382507060651..1d1c219d77e6 100644
--- a/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
+++ b/Documentation/devicetree/bindings/nvmem/layouts/nvmem-layout.yaml
@@ -21,6 +21,7 @@ oneOf:
   - $ref: fixed-layout.yaml
   - $ref: kontron,sl28-vpd.yaml
   - $ref: onie,tlv-layout.yaml
+  - $ref: qcom,efuse-eth-mac.yaml
   - $ref: u-boot,env.yaml
 
 properties:
diff --git a/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml
new file mode 100644
index 000000000000..5c87b2ebd630
--- /dev/null
+++ b/Documentation/devicetree/bindings/nvmem/layouts/qcom,efuse-eth-mac.yaml
@@ -0,0 +1,93 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/nvmem/layouts/qcom,efuse-eth-mac.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Ethernet MAC address NVMEM layout
+
+maintainers:
+  - Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+
+description:
+  Layout for reading Ethernet MAC addresses from Qualcomm eFuse (QFPROM).
+  Each cell node declares the physical eFuse offset via reg. An optional
+  byte-mask property selects which physical bytes contribute to the 6-byte
+  output MAC; selected bytes are compacted in ascending bit-index order and
+  unset positions are zero-filled. Without byte-mask the cell is read as a
+  plain contiguous 6-byte block.
+
+select: false
+
+properties:
+  compatible:
+    const: qcom,efuse-eth-mac
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
+patternProperties:
+  "^eth[0-9]+-mac@[0-9]+$":
+    type: object
+    description: Ethernet MAC address cell
+
+    properties:
+      reg:
+        maxItems: 1
+        description:
+          Physical span within the NVMEM device as <offset size>. The
+          size declares the byte range from which MAC bytes are selected;
+          the highest set bit index in qcom,byte-mask must not exceed size.
+
+      qcom,byte-mask:
+        $ref: /schemas/types.yaml#/definitions/uint32
+        minimum: 1
+        description:
+          Bitmask selecting which physical bytes within the reg span
+          contribute to the 6-byte output MAC address. Bit i set means
+          byte i of the span is included; selected bytes are compacted in
+          ascending bit-index order and remaining output bytes are
+          zero-filled. The number of set bits must not exceed 6. Absent 
+          when all 6 bytes are contiguous.
+
+    required:
+      - reg
+
+    additionalProperties: false
+
+required:
+  - compatible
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
+                compatible = "qcom,efuse-eth-mac";
+                #address-cells = <1>;
+                #size-cells = <1>;
+
+                eth0-mac@1 {
+                    reg = <0x0 0x6>;
+                };
+
+                eth1-mac@2 {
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

