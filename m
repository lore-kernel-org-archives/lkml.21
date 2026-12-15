Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315844;
	b=a0Lg4HmJ/DQ98JzV/jCLhNq5AvIWkvzrEqfQwP6ZFVFnKZDkbPwanT9mcHGrw+LCSt+i
	 pMj6sSUnEdva3qexE+Ci381E5OYVpeKn/SyugAHrRIGVLc1VtLk548zGecD25ZyVs5+HF
	 yJ7RHfvJEQjfYe3+PcbEqLbNj7oZbNdt7mi1VycCMMJApr+eSv1xKr8yOPdRuy4T7taZP
	 A48Lu0yNGfjYX9WnK0e4KSJqwEgUugzMJiqN6kLUwvJ7ciY8OLK2fbjKg11UZb9oFtS9y
	 +h3Xnwh3OynpRao+zHWW4ObxpaFpTqXgPTFvY0aM9YEe3/XANvNOh930FdphQ1qqBfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315844;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W9haql/jKRBzS4yr0nP8glOsbNgUcggbfQZ+CT+L7vA=;
	b=Qa8BHOSwSeTyQ5T3M8/1N0Zd719vtvrtSap4r7REmKI/YDIIi+g6XNNdChYUSuo5KdG3
	 cRY9gL8/tfPo/nGJWbWi3+V8Z7qe+I42ETMG3TsAmhHE7a4VObWt+O9oe++4ZV7C84BIP
	 wsehnch+qf/4yECE5AvIDDidmK2vyZ1iIm7h0m1yk2eqn8sRzmwnRYKwS3vUzbZazaiUF
	 7arXg6tI6PFmwIj7itwia9u1TLKNefraFUMd4KUaH5a65FQD92LDe2+N+hG/FRA24N9kj
	 rc4sMFnlUEr6a6KZXa5iJepmpsIZ1rnasGH3ZJUwnOKKrTQBQ9iIKm1DT7KwrgkIZlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YgElxqkb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xt7HOMGO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD99606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD99606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YgElxqkb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xt7HOMGO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53OSo144941
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:24:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W9haql/jKRBzS4yr0nP8glOsbNgUcggbfQZ+CT+L7vA=; b=YgElxqkbSrtN/1cG
	RyrvDCvQGTtp7ZcDZCW3zoWew0x5R4lsrQ4UZhrmaDSVGdvmoc0ky6jaW1G92cmu
	ARXAZajePaLBgddJxjCshZOSA9Rc5+dWxphrwJm2eE9wP36FPZv3vZaZN927CoOP
	mm0s4In0CV422qHdXSshSlmZLlOPmjpVtGkysCUSI10ppKmy07aFh1ElsuJhUX7l
	YPzJ1NbNSSwEH4xBw2WzYIRcizseb8H6wpbS1NHCieEHYFSXxRrOvjTRzJjyOT3G
	LzuIDwsLwm5oNCqu3BTKVI6J8zVBR6K8Ya59N95DOw6bv+A9K5TUit7Z61hC36r1
	mqY2zg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mg8fn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:24:03 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e2f8d587a0so331823b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797315842; x=1797920642; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9haql/jKRBzS4yr0nP8glOsbNgUcggbfQZ+CT+L7vA=;
        b=Xt7HOMGOH8Cug+zWzCrkGHKP0t80GmuubwHsIdL27hImxdzDbmpHt0fELXd0QDGZ++
         Ea+R1DwgZm+tJWvTFV4FNpvL5d4W+mc9vk5Kf6yvG6Yg89S7LPmIvnP7FWzF+rRUuUsz
         5UF+eF2HJBmfcqXmbdPfmaLoSDX69NRxvYbIhs+9AuiP6S3yVdE8hPHZSB3dXFt0Ko05
         xUEWgCQm/QLL8jBP3fQQsYdGmSOnYpRZDV7cT6nkaqH85l4PCDrEKXJC9xzwjsW2sxwh
         51akCO/qkswk/84G8Gu7fnosK+0zhN+HxHLBD7CrdpocFlnCNd+kLdaycTEMq//vs/86
         1Qpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315842; x=1797920642;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W9haql/jKRBzS4yr0nP8glOsbNgUcggbfQZ+CT+L7vA=;
        b=XeN9uOtxtOZ4QzsusJAZcx6R/Odbm7Navpnwir7v+TD8bY3glWPwLnDmFYhELc8Xa4
         4hLKzcp5EM5fu3sRcooQKPUQQmEQvfAZb/lovOk5X2w5aHUxeGXALTXI34kPELH63voA
         IWkggRbm+2GHYy2XTv/6XCzL8iz4WOJi6GL1I1IpbGTGW+Pm5uFKOAI+suVvd0XOPWm1
         Oi5edZNnB4vShO+jRkNSEwyU+HEKeXhRPRZswfRYqbBqgSSs0kn4JNmmXUQccaUfN4ML
         +mA+FiS5nvmiQSRRQ1g1kPRYLdYzYnkRsZCg4C2XdIqZltiofgWxFl3LCzXWMD1xss4Y
         ThQA==
X-Forwarded-Encrypted: i=1; AL+hErEN3XLjGP8FXWVwx7trGY0UnA6lUAZWIeniJYdYwZA5p/EAXR63oWfUNCamlr/P38wiR039RrO4qQwfFH4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wP+ZLhw82/77d8yaTO5Sn6ZFM33tXjLbYhCzB4MLXXUznt8Gy
	zuolsUkA9q/qsfoTiVlHGu0gVXvpyL308cd7T0ov9765u4ymLr06iroPEFec3rNv6iGKBZZWQUS
	i8aVtr9quNc/8djOcYueLgO4/6+sE9jACbQDmaytBAwKplIgoZ0/QO1mqHsIROmLEzB4=
X-Gm-Gg: AZFdTZfc9jjLNZs5lA7E7zRSoSZ+Rw3MnOcM/elpdhd+MbsdzuY8bWQ5ANTh2EAtWbD
	CN3sh8PWxdjWOB0dL2+gdZgKKZEygspMvqv8KZIfZgK7DWKStVdH7Ua7Eijes9YvK3brlg3i4G6
	kTSlfKu2syp3oA1WFf2Xp5aW/4oi9RS4G/8HA746FBIzJGaQ5ljqkMWGx561CyKjUH6TkI+fVMi
	VHGwXxQ81ZSQOxM0ILOR09+oy2Z+XWuePZ8dU2+WcvYxV0U8drLDFyZ4Cl6gG4ZYsQLzhpUy2cJ
	Go5pjbTSezrlDXeo1DzDqp/+5EZaUbCH8M3GzDZRc8O6O3Ubzmk20WTyPhxrdSjgGTPBuThpGRm
	OacwyI8D8ffs0/U5GXdugAM5d+lNNN0IunIGOlTQVxrf2j2vspUC32cqKQ09RM8SrSJ7sIYI8qG
	1X7us=
X-Received: by 2002:a17:902:fda3:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f4a91f1339mr69833325ad.6.1797315842104;
        Mon, 14 Dec 2026 22:24:02 -0800 (PST)
X-Received: by 2002:a17:902:fda3:b0:2f3:f013:628f with SMTP id d9443c01a7336-2f4a91f1339mr69833045ad.6.1797315841545;
        Mon, 14 Dec 2026 22:24:01 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a29f49sm7765865ad.18.2026.12.14.22.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:24:01 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:53:37 +0530
Subject: [PATCH v5 1/3] arm64: dts: qcom: talos: add ethernet controller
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
Message-Id: <20261215-qcs615_eth-v5-1-9866182bb24d@oss.qualcomm.com>
References: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
In-Reply-To: <20261215-qcs615_eth-v5-0-9866182bb24d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797315830; l=3164;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=oH8qSECcjhO2rLTILnyHdOlzyl46yK0UjoKGONALIPE=;
 b=Az4S+Mav7puvss2iriqjp8w+eBKaxYtJViK5BUgpRTxqkK89xUTBWCoVbcK9u8xiLFltL57qS
 RWZPgenAzPICvRgmmespfXU6qKJxTDEP8k0wq+BiKxydb/3MNpWesWX
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: xSWdDyqin1wqe1JPPCibV4xoTI13QmRh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX588oDkcTuw+a
 I1YGSEOjIwxiQTRfbAIRIg9U4PKUD7/aKAdEUvSiLvqfQ4ExIquC3MgDNY1LzBl/y4U83p6yPHX
 caiWaL33nepgVYQBqdHMtpkQGPjaln8IlrpevOKWRxdmbNuqjX7I/MLd2n/f8oZIXZeS/jOllZK
 frE1/fR2r9D+ZnPRUdjajAqsL8slxEKEt+kRrbV/PR+0zujuGwQN391U9an6ibQmVjHnZC9PjNl
 JB1bxcwHx405sPcLYlLpP4N9v9+r/hfaNQms6u+OnCFb9SE+hNjJtOdAmyurXqnXZ4Gvi5agHcx
 wH9p7fRmcrZa0l4D02ml2mlWLnaSqKEolbVoS3lMN9NvSLD7buOidDlKDFLBaHTHN4XlPTGxf5c
 tLM+Ft+2fsFUz/VgDVwzCINywXeaPETzz8/j41JGxqR7whOk3JKd86EZBuZFhy3rvH0xYxbb4HH
 1XWCuC1V+RB5ga9d0EQ==
X-Proofpoint-ORIG-GUID: xSWdDyqin1wqe1JPPCibV4xoTI13QmRh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyNSBTYWx0ZWRfX8NEe5zNUAqLd
 SjscExDe3OSZ6WpLvDjpxEUlf9NiDrncAVULXLlEKUGv1Yn47tKioFENJDyEEagcSKolq4a//5n
 L6vCgsa0bzGHQgYyZUY8DiwIYOv1oC8=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20dd03 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=ZWzSwBzrMbhtH_27vQkA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150025

From: Yijie Yang <quic_yijiyang@quicinc.com>

Add the Ethernet controller node for the Talos SoC, along with its RGMII
pin configuration.

Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Changes since v4:
 - Rebased onto talos.dtsi.
 - Moved over the common pinctrl and MTL queue setup to talos.dtsi.
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 88 +++++++++++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..a5290b16f2b4 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -696,6 +696,64 @@ soc: soc@0 {
 		#address-cells = <2>;
 		#size-cells = <2>;
 
+		ethernet: ethernet@20000 {
+			compatible = "qcom,qcs615-ethqos", "qcom,qcs404-ethqos";
+			reg = <0x0 0x00020000 0x0 0x10000>,
+			      <0x0 0x00036000 0x0 0x100>;
+			reg-names = "stmmaceth",
+				    "rgmii";
+
+			clocks = <&gcc GCC_EMAC_AXI_CLK>,
+				 <&gcc GCC_EMAC_SLV_AHB_CLK>,
+				 <&gcc GCC_EMAC_PTP_CLK>,
+				 <&gcc GCC_EMAC_RGMII_CLK>;
+			clock-names = "stmmaceth",
+				      "pclk",
+				      "ptp_ref",
+				      "rgmii";
+
+			interrupts = <GIC_SPI 660 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 661 IRQ_TYPE_LEVEL_HIGH 0>;
+			interrupt-names = "macirq",
+					  "eth_lpi";
+
+			iommus = <&apps_smmu 0x1c0 0x0>;
+			power-domains = <&gcc EMAC_GDSC>;
+			resets = <&gcc GCC_EMAC_BCR>;
+
+			rx-fifo-depth = <16384>;
+			tx-fifo-depth = <20480>;
+			snps,pbl = <32>;
+			snps,tso;
+			snps,mtl-rx-config = <&mtl_rx_setup>;
+			snps,mtl-tx-config = <&mtl_tx_setup>;
+
+			status = "disabled";
+
+			mtl_rx_setup: rx-queues-config {
+				snps,rx-queues-to-use = <1>;
+				snps,rx-sched-sp;
+
+				queue0 {
+					snps,dcb-algorithm;
+					snps,map-to-dma-channel = <0x0>;
+					snps,route-up;
+					snps,priority = <0x1>;
+				};
+			};
+
+			mtl_tx_setup: tx-queues-config {
+				snps,tx-queues-to-use = <1>;
+				snps,tx-sched-wrr;
+
+				queue0 {
+					snps,weight = <0x10>;
+					snps,dcb-algorithm;
+					snps,priority = <0x0>;
+				};
+			};
+		};
+
 		gcc: clock-controller@100000 {
 			compatible = "qcom,qcs615-gcc";
 			reg = <0 0x00100000 0 0x1f0000>;
@@ -1642,6 +1700,36 @@ cci_i2c1_default: cci-i2c1-default-state {
 				bias-pull-up;
 			};
 
+			ethernet_default: ethernet-default-state {
+				mdc-pins {
+					pins = "gpio113";
+					function = "rgmii";
+					bias-pull-up;
+				};
+
+				mdio-pins {
+					pins = "gpio114";
+					function = "rgmii";
+					bias-pull-up;
+				};
+
+				rgmii-rx-pins {
+					pins = "gpio81", "gpio82", "gpio83", "gpio102",
+					       "gpio103", "gpio112";
+					function = "rgmii";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				rgmii-tx-pins {
+					pins = "gpio92", "gpio93", "gpio94", "gpio95",
+					       "gpio96", "gpio97";
+					function = "rgmii";
+					drive-strength = <16>;
+					bias-pull-up;
+				};
+			};
+
 			qspi_cs0: qspi-cs0-state {
 				pins = "gpio44";
 				function = "qspi";

-- 
2.34.1

