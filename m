Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057901;
	b=w1a1Rt1Fii8+KjsAczOubgurBvc3hdZyWFJigsE6Jg687h1E65O4ZhsJ109sWIL5LsqK
	 MYpUdu2BoB0sg75dR5ye/WwqzfuEYfaXsUkdRnQtv1A2GuxOXnrGCloaCVQHauvwCGbz/
	 1HGQZY4cOQwW92XYVj5ecvhGnwst5ZbG6xSgGx5Hdis80X7UFSVB6gK4eNNGkpQRlQynv
	 H5hDsYeRjv0oa9ZnD+1CDuqQUpjFuzUy+vklXlejmMvrUNnBrMzs+0bCsHT7XfIuoDEj8
	 wO4p2j/Zp09YtAEd9zIEHbhyhOLfv5NGC5wU4odDg9cjX5hlAf488qKNnG24VzdAmTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eja44YwgIOaWPf0dlhg2dy2rnCwQZo38vmxlOuqUITE=;
	b=hsf2M6VzCviAiWQ8lpCNWI32Bd0Fbl/Tq2GFHylX3m17NDzSYwwZB9uM3MMJccHCx+k9
	 nlrr4fpfJleUwMhDVV9nkYdcWxBpDOvmFzWRBRGL5ISIzLAHBGt3js5MxgXWYss/cjHEO
	 fsVHiWSyATd3wWSOMYkrDWT+tIN20biaXBONQVe91WhfjWSCsh2QNebL2S4fRP7YjLMHe
	 TbbuWvmHoAcyayNzpx1QtD56DQn22pUPE9a35B0PVvWlDplUPH4KVTe9jwe2SZVMem+X5
	 Umo0lxVMVK7B/O5KyjVRGYv4ofEHzHHY5l0jrmfZy2iSrm9PqIoJzcRpcXC9eX4rtjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmvZCmxB;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E5760A3806
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E5760A3806
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qmvZCmxB
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ecce8cff9aso1574616f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057899; x=1798662699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eja44YwgIOaWPf0dlhg2dy2rnCwQZo38vmxlOuqUITE=;
        b=qmvZCmxB4z8OyiuemddORZhUoPbPNw7o7V7cq7xLEwwilT/cW0xj5ilTv5R2jCRnbV
         Fi7SIXp1BkMkz6rpXtz+mO3yTb7bSTVUDjx29p0wXJLKKqqrMBgXOHd0I6lGkMz0Ln+8
         EnK7VbAz8mdFOvSdW8/jvVr7XVn72eByCaC/6CzW81ZMMLfD1IsKBAgDDVCq426/TNHt
         xatDkfIMBJ1LV6xYoRY/xYoTS4QEwkJga3hMqGbllaE36sxqrAIEAnvE3z96JH7VAcoy
         3ksU8s7ohIO+UBkbTo94+VGe6MrYtVWhNEkUSNKthOJbn7IKq9JeBOkQ6fbZGlTgtxvl
         mZnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057899; x=1798662699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eja44YwgIOaWPf0dlhg2dy2rnCwQZo38vmxlOuqUITE=;
        b=rle7ENxWOXgmRhfnlLGOZ9ne0n4WnprGfvfsh5O4ER7aBYXSQDh5a66xMXqIHFYYrD
         XQtJgHSM/ULiT2CW757l6sSb7cV94Clpw635chv/YweS+TjS8XE4+j9scOtjWaKg2W72
         lLrNZgex/I1n8h6Qq0D0ICk71WeiBDUBuRNbjIOHt1Jm0ZQpADpJRec59PpZ/vTxUG4I
         8q2LRMgSzOb8kLIZDOlXfKkdCWvTuz3jCrGKCd0Or3dhKlhQ5Lt3lZ+Ym4qdE/TwBgyA
         Z2wb7ZOiZBV0JeJfcyXVP2bpumDMHT1eqcdzDKdWyPCI0q8mkc0ybo8cNaG0zg674VPQ
         H3+Q==
X-Forwarded-Encrypted: i=1; AL+hErGWRvHxSCx4QM5TNVok4J3OXgOIIFptdDUD5rgXSLNWl9rlBSFpt6wIwn3Htn+AVX5YqlUQNHWDIAv84X0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEM5REy9V0HWK1xTHzGXZm8S4X96ek6kbax0i2TKsRTw/u/R/6
	gf5p1MOBsukEfWMoWNNin+lQI6W6cMmkaBanSZG/cGMWSIBhRpvpU6ml
X-Gm-Gg: AZFdTZfXF8UoyFZaia5pm1SfoAk7sVksPja2RL1xd3B6M1nCfNeYlb0VNua9fM8SAmK
	p3Gu5H416AzEV4hAKcpsQrQShV10QVnmFzNC++bBh7wVOkchPIFzgUM37v2/pElA1g+MOSYx+he
	yixb5CUa0Y5+QoAhjNlLC+HUnorhiPp/MkjAqID9IyVbomDUHxDG0ry6AzHgxnkH3bHga9A4pDl
	K61LxMEqwaqGvBtYurY1Tplmlmvob0bcJQU8WxSXp4QBbZRwCtviJ0ixbb6cfZkJx4xsf10CorG
	gILgN7QzIwDWOpt4/OCSfqVsgBkuKzS7wR4gvcsD+pzSaHi8jSEU1aLQtvQ6aumaWJ2itPMYSsL
	VNPnIol4+kfS7HOoF4UuVD43xzpat4YTcIB34xp64MNsW5KB00CkQa4L/V6ZDroPRqDMIvZ2p3e
	S6bkaOTzICpFeDnhmOvBl4IBtn6C8+y84hnjOxU0SlBRE3/Jy3oazng6LBLvH9a+/sQSWl3JzKq
	b5q5ifvOqDgkB5QD2IqISHtPuy9bYwazKtr0bnSnTUR5K1MMi/xn6fOe/KgZWtnDHv1ETygW8io
	vjK0qSJ+gb7fIhfjICZsWLBnqjbmZ3v3DUQNDOYD+dJjj/6G2IP8WAxf0AfFWCbAxaIoimXXFJe
	7P2Ts1uF7hcc6E37L2K+2t5GdjUwQ+ef81qBrtOjcS61j7h5MZ5RweFe7zk1KKoXmtZzqrYhje+
	FiydYtQaBjg0Rse0D8ZPUcXDF8TKfG9hn5AcUV+5Fer7cl6hDU7lifAQ4=
X-Received: by 2002:a05:6000:240b:b0:4ef:f31c:9a21 with SMTP id ffacd0b85a97d-4f00dbfcec9mr12290020f8f.17.1798057898818;
        Wed, 23 Dec 2026 12:31:38 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:38 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH v3 7/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
Date: Wed, 23 Dec 2026 21:29:58 +0100
Message-ID: <20261223203117.1652562-8-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Describe the IPQ8074 APSS CPRv4 controller, its calibration fuses and
voltage corner OPPs. Supply the controller from PMP8074 S3 and connect
it to the APCS array power mux.

Add a CPU OPP table and connect all four Cortex-A53 CPUs to the APSS
clock and CPR power domain. This enables CPU frequency scaling, with
each CPU OPP requiring the corresponding CPR voltage corner. Use a
standard OPP table to describe the CPR performance levels.

The cpufreq driver uses the SoC ID to select AC or HK frequencies. AC
supports up to 1.3824 GHz and HK up to 2.208 GHz.

Pass the speed bin and fusing revision to the controller and reference the
TCSR register that supplies the firmware CPR mode.

Co-developed-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 136 ++++++++++++++++++++++++++
 1 file changed, 136 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index 1771130f9d5e..f7f6d4557d10 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/clock/qcom,apss-ipq.h>
 #include <dt-bindings/clock/qcom,gcc-ipq8074.h>
 #include <dt-bindings/clock/qcom,ipq8074-cmn-pll.h>
 
@@ -45,6 +46,11 @@ cpu0: cpu@0 {
 			reg = <0x0>;
 			next-level-cache = <&l2_0>;
 			enable-method = "psci";
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr>;
+			power-domain-names = "cpr";
 		};
 
 		cpu1: cpu@1 {
@@ -53,6 +59,11 @@ cpu1: cpu@1 {
 			enable-method = "psci";
 			reg = <0x1>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr>;
+			power-domain-names = "cpr";
 		};
 
 		cpu2: cpu@2 {
@@ -61,6 +72,11 @@ cpu2: cpu@2 {
 			enable-method = "psci";
 			reg = <0x2>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr>;
+			power-domain-names = "cpr";
 		};
 
 		cpu3: cpu@3 {
@@ -69,6 +85,11 @@ cpu3: cpu@3 {
 			enable-method = "psci";
 			reg = <0x3>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr>;
+			power-domain-names = "cpr";
 		};
 
 		l2_0: l2-cache {
@@ -78,6 +99,83 @@ l2_0: l2-cache {
 		};
 	};
 
+	cpr_opp_table: opp-table-cpr {
+		compatible = "operating-points-v2";
+
+		cpr_opp1: opp-1 {
+			opp-level = <1>;
+		};
+
+		cpr_opp2: opp-2 {
+			opp-level = <2>;
+		};
+
+		cpr_opp3: opp-3 {
+			opp-level = <3>;
+		};
+
+		cpr_opp4: opp-4 {
+			opp-level = <4>;
+		};
+
+		cpr_opp5: opp-5 {
+			opp-level = <5>;
+		};
+
+		cpr_opp6: opp-6 {
+			opp-level = <6>;
+		};
+	};
+
+	/* HK and AC speed grades share corners; the SoC ID selects OPPs. */
+	cpu_opp_table: opp-table-cpu {
+		compatible = "operating-points-v2-kryo-cpu";
+		nvmem-cells = <&cpr_efuse_speedbin>;
+		opp-shared;
+
+		opp-1017600000 {
+			opp-hz = /bits/ 64 <1017600000>;
+			required-opps = <&cpr_opp1>;
+			opp-supported-hw = <0xf>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1382400000 {
+			opp-hz = /bits/ 64 <1382400000>;
+			required-opps = <&cpr_opp2>;
+			opp-supported-hw = <0xf>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1651200000 {
+			opp-hz = /bits/ 64 <1651200000>;
+			required-opps = <&cpr_opp3>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1843200000 {
+			opp-hz = /bits/ 64 <1843200000>;
+			required-opps = <&cpr_opp4>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-1920000000 {
+			opp-hz = /bits/ 64 <1920000000>;
+			required-opps = <&cpr_opp5>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+
+		opp-2208000000 {
+			opp-hz = /bits/ 64 <2208000000>;
+			required-opps = <&cpr_opp6>;
+			opp-supported-hw = <0x1>;
+			clock-latency-ns = <200000>;
+		};
+	};
+
 	pmu {
 		compatible = "arm,cortex-a53-pmu";
 		interrupts = <GIC_PPI 7 (GIC_CPU_MASK_SIMPLE(4) | IRQ_TYPE_LEVEL_HIGH)>;
@@ -848,6 +946,44 @@ watchdog: watchdog@b017000 {
 			timeout-sec = <30>;
 		};
 
+		apc_cpr: power-controller@b018000 {
+			compatible = "qcom,ipq8074-cpr4";
+			reg = <0x0b018000 0x4000>;
+			interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&xo>;
+			vdd-supply = <&s3>;
+			#power-domain-cells = <0>;
+			operating-points-v2 = <&cpr_opp_table>;
+			nvmem-cells = <&cpr_efuse_ro_sel0>,
+				      <&cpr_efuse_init_voltage0>,
+				      <&cpr_efuse_quot0>,
+				      <&cpr_efuse_ro_sel1>,
+				      <&cpr_efuse_init_voltage1>,
+				      <&cpr_efuse_quot1>,
+				      <&cpr_efuse_quot1_offset>,
+				      <&cpr_efuse_ro_sel2>,
+				      <&cpr_efuse_init_voltage2>,
+				      <&cpr_efuse_quot2>,
+				      <&cpr_efuse_quot2_offset>,
+				      <&cpr_efuse_ro_sel3>,
+				      <&cpr_efuse_init_voltage3>,
+				      <&cpr_efuse_quot3>,
+				      <&cpr_efuse_quot3_offset>,
+				      <&cpr_efuse_speedbin>,
+				      <&cpr_efuse_revision>;
+			nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
+					   "cpr0_quotient1", "cpr0_ring_osc2",
+					   "cpr0_init_voltage2", "cpr0_quotient2",
+					   "cpr0_quotient_offset2", "cpr0_ring_osc3",
+					   "cpr0_init_voltage3", "cpr0_quotient3",
+					   "cpr0_quotient_offset3", "cpr0_ring_osc4",
+					   "cpr0_init_voltage4", "cpr0_quotient4",
+					   "cpr0_quotient_offset4", "speedbin",
+					   "fusing-revision";
+			qcom,apm-ctrl = <&apcs_glb>;
+			qcom,cpr-mode = <&tcsr 0x6008>;
+		};
+
 		apcs_glb: mailbox@b111000 {
 			compatible = "qcom,ipq8074-apcs-apps-global",
 				     "qcom,ipq6018-apcs-apps-global";
-- 
2.56.1

