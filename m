Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160954;
	b=jIYjzIEDrv5GqfYbLFy+5BYJYgCPuFMHuAVSGW8bSnuT3e2NH/fjDs25iZxDth9TLPlG
	 m9CPxC/RULvy2lCEh8IVoUg+Ef5t7H+MHOvnXpeDL9ljwgGsJo+Or0WmCB4WMOjK0fAOS
	 Yfw7dGZ7zlOoXB6RMcK9YZqDtLNMUOe/SzgwelyILPWxtAUM3huGUD+T6J+6zusqf1I3m
	 +qu1/ofLUy70aU99BVZf2lmZYPusNwvmVqB4Ita+QPlrZTbOH1RdxSiAhl9ki0fz0Rc0Q
	 ZL27HAVdRXFxCY+pJu6pbCW8LfQsMt3f1PoMQ7dsaJ0hfAvuUPeUAcFeCL1hbWeJ/6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=daJzuC0S1F9lQ+Gik0xg7yRUaH0O8D48Fi0pw3HSkNs=;
	b=XrAuBZ+VQ/coxsx/Au3zZrw5oGGJzR+3qoc/1QT5K7X7K5kB5LDPTjXDjNizU84FO6KX
	 lPW4WYIQz42s8rOZUx+VN+gjgf+GeksfuTUUg+khRM/ex5GpUNt826YaGHz1mkGDn8UGv
	 t145WQ28oyfHqC16PCn16kfsgEckcIp1VJzJ863M0qi414TBwFoYZHkt141FHpNWFJqvh
	 cPhL7+qQdtAkTzFHv2yM3PrUsMfm2qLl/WUGS8X0DT1/+Hv8WRtBavfVAD3xAdsA/JD1M
	 79dn5aV6bW8T4GjR6EddoZbSX+R/9VIhrwZ+ApHyJ8fZbvWvgo4DUPbPyZHaqeGyMkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMpal1Fr;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4DD9606A6AE
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4DD9606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMpal1Fr
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso117661445e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160952; x=1796765752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=daJzuC0S1F9lQ+Gik0xg7yRUaH0O8D48Fi0pw3HSkNs=;
        b=XMpal1FrbmvbOlvRlJMZk9HqqAgK1szMkIVb0KXqj6p8eIz6StSj6Jw2PEk06wRXfo
         5rE3Lw+YaduEU/JsVsB+rfbg22/l+OKV63PsoWllEUU24s1VxX9D+aSKhcRUra8LnOvR
         yCIcd9jZS740HyYW5y5yc+ljg8r7Yp2Eaba8h5yA0AgGM55JykfFX0b2RWl6fZFr6J7m
         A9ifDmxUYsy0U2geGbvHqC1C/vxq1bq+lYHbyKivqWD2eG29qre+fBIZunwjOGgtEsOT
         PNBzFrlldBXVRpKGw7rfLIYom0mPtghYlv0sjH3aUjUxd3rE834OacuPJTVplPvQGeuJ
         CDPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160952; x=1796765752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=daJzuC0S1F9lQ+Gik0xg7yRUaH0O8D48Fi0pw3HSkNs=;
        b=WrnqjAKo8He9nIxth21UFYF2e/T9uybyIP8/+oHtWb20dT8J86C9Zf0hmoY4/o5qaG
         0/8+k5LNGMVZxTFYqyhgWDZI5IrTtOyE5DHRz7viiAdSGFAPlroQCd/3OkEpgLRIgsGx
         1cVj8Ts7Fjo+ZPwZPEaMiSxmu6TkmrvbY5QtwKyarDFy39Sow5rgRLvm4Qn6r5v/COWI
         nGikCagetp6BlpDNpz3jgdoeRAUl6bcejZj1g0Dd2CPOMgOKBR8ZxAJ+5PGGPuwBd+FP
         lj0ktr454Cx84Gf48M46V07acNWRyUSLvUKlyTJQMAotCc4pagG23DrRo4ceZgBIOiFn
         +qEQ==
X-Forwarded-Encrypted: i=1; AL+hErEjgmeSElpE+70S3JRNbIpo1KX7vJl1S9poBDXjEuBsRUZz27AGEru9wfqQZL/Yq3HmZ7XqxASp1i/2ikc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zljUBsrxBzDSLETsHOiNTLxs0hjDdx1fp70Jheec/qXpRTxal
	ggTObLFCPffC/ikLy9JnibLRvtEm4WGN2NYVE4Vf8Szc8hTf28lhfhNz
X-Gm-Gg: AZFdTZcx3BSmJa3n8z5DJ/xcnBGO5O8LnHhiX3f3KxIWz74bWAAePmNesyqYhkq0B6S
	rr2bVLxUbW1UslULCnkUEke55VmKh9Bi8N78uruVqxHZgjqzDN28sNhyeF6EvWdN1KfhusFXQva
	fP8RmMVu5m8dzYNSE0d+fvIfei9X5HiV8tmdYKtaCunCWwQNDIEzrI/Dcx4PWU+T3sCtaSgjloI
	7wCcjdWqQcWQ7lGZ0V0khf97eJn/fZe2e7svARM/8OMVQe8hsdGiGutEQDBnJ/sPdyhFaykRmMr
	X4H7oWB3pJXRF+f68HaRK/1vsQ+VocMD6nSfNfhzFkaaehLsS8rezQ3lmFWMjNv4EJ7zSnu2Kdl
	YIjeQ8VeRyqcRPxgv0F5EIUUWjzW6BivnUv3HUiyag4ub4hVZnVCrnO/lgNWn7SiZdJ2pnZLEFG
	GBJnIFA8TgXFOzdJiw3rdL94Ws7YBugt2LI0EE5M/yUcTSKlOvC/LC4S1jhlkiTWwAU9h0l/CVa
	evdNkrj2kbOuCwJenpjbSdrgeoDTYOfrdV2X5kZHdKXwlcBjp/rC0MIY53DzkPXDU71v0+mSiNa
	fBAYIUSGFlZJ21ZJnzmIKeHLzfCkvgu0Q+zX4xpF94iW3SIa3LxN7mQlCi1uz1pPPR9rsCtvX3H
	3JKl1EG6+JEapcLjeBDEr0nQOeS33/UBeDA82UhLBRCwfvoyNgQN6sdvY3/yhZvxuCNAj/pxGo+
	2FXVxjIvqw40Ky6N6eQbobFqiNmzo0CG1r
X-Received: by 2002:a05:600c:8486:b0:4a6:4d6b:a840 with SMTP id 5b1f17b1804b1-4bb88819468mr771682045e9.31.1796160952123;
        Tue, 01 Dec 2026 13:35:52 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:51 -0800 (PST)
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
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 6/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
Date: Tue,  1 Dec 2026 22:34:19 +0100
Message-ID: <20261201213534.343361-7-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201213534.343361-1-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com>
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
each CPU OPP requiring the corresponding CPR voltage corner.

The cpufreq driver uses the SoC ID to select AC or HK frequencies. AC
supports up to 1.3824 GHz and HK up to 2.208 GHz.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074.dtsi | 138 ++++++++++++++++++++++++++
 1 file changed, 138 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
index 3859c54b5ee4..025810e8c046 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/clock/qcom,apss-ipq.h>
 #include <dt-bindings/clock/qcom,gcc-ipq8074.h>
 #include <dt-bindings/clock/qcom,ipq8074-cmn-pll.h>
 #include <dt-bindings/net/qca-uniphy.h>
@@ -46,6 +47,11 @@ cpu0: cpu@0 {
 			reg = <0x0>;
 			next-level-cache = <&l2_0>;
 			enable-method = "psci";
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr 0>;
+			power-domain-names = "cpr";
 		};
 
 		cpu1: cpu@1 {
@@ -54,6 +60,11 @@ cpu1: cpu@1 {
 			enable-method = "psci";
 			reg = <0x1>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr 0>;
+			power-domain-names = "cpr";
 		};
 
 		cpu2: cpu@2 {
@@ -62,6 +73,11 @@ cpu2: cpu@2 {
 			enable-method = "psci";
 			reg = <0x2>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr 0>;
+			power-domain-names = "cpr";
 		};
 
 		cpu3: cpu@3 {
@@ -70,6 +86,11 @@ cpu3: cpu@3 {
 			enable-method = "psci";
 			reg = <0x3>;
 			next-level-cache = <&l2_0>;
+			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
+			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
+			power-domains = <&apc_cpr 0>;
+			power-domain-names = "cpr";
 		};
 
 		l2_0: l2-cache {
@@ -79,6 +100,89 @@ l2_0: l2-cache {
 		};
 	};
 
+	cpr_opp_table: opp-table-cpr {
+		compatible = "operating-points-v2-qcom-level";
+
+		cpr_opp1: opp-1 {
+			opp-level = <1>;
+			qcom,opp-fuse-level = <1>;
+		};
+
+		cpr_opp2: opp-2 {
+			opp-level = <2>;
+			qcom,opp-fuse-level = <2>;
+		};
+
+		cpr_opp3: opp-3 {
+			opp-level = <3>;
+			qcom,opp-fuse-level = <2>;
+		};
+
+		cpr_opp4: opp-4 {
+			opp-level = <4>;
+			qcom,opp-fuse-level = <3>;
+		};
+
+		cpr_opp5: opp-5 {
+			opp-level = <5>;
+			qcom,opp-fuse-level = <3>;
+		};
+
+		cpr_opp6: opp-6 {
+			opp-level = <6>;
+			qcom,opp-fuse-level = <4>;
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
@@ -902,6 +1006,40 @@ watchdog: watchdog@b017000 {
 			timeout-sec = <30>;
 		};
 
+		apc_cpr: power-controller@b018000 {
+			compatible = "qcom,ipq8074-cpr4";
+			reg = <0x0b018000 0x4000>;
+			interrupts = <GIC_SPI 15 IRQ_TYPE_EDGE_RISING>;
+			clocks = <&xo>;
+			vdd-supply = <&s3>;
+			#power-domain-cells = <1>;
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
+				      <&cpr_efuse_quot3_offset>;
+			nvmem-cell-names = "cpr0_ring_osc1", "cpr0_init_voltage1",
+					   "cpr0_quotient1", "cpr0_ring_osc2",
+					   "cpr0_init_voltage2", "cpr0_quotient2",
+					   "cpr0_quotient_offset2", "cpr0_ring_osc3",
+					   "cpr0_init_voltage3", "cpr0_quotient3",
+					   "cpr0_quotient_offset3", "cpr0_ring_osc4",
+					   "cpr0_init_voltage4", "cpr0_quotient4",
+					   "cpr0_quotient_offset4";
+			qcom,apm-ctrl = <&apcs_glb>;
+		};
+
 		apcs_glb: mailbox@b111000 {
 			compatible = "qcom,ipq8074-apcs-apps-global",
 				     "qcom,ipq6018-apcs-apps-global";
-- 
2.56.1

