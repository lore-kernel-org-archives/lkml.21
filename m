Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797964890;
	b=vi0unB1R6IwTal/bueIAqPSpV8OZ9wGJ+VWjfyi5T8vXnDDXbltPBxO/DPwIukBksDWo
	 veyD/SQrgDU6V9vPK+rKyN2Ys40MTT6aeFqQwHGkGDfr053CpHyzE5DaUD6h5T9HTUYsx
	 LWVSvJwORKIf3A0FbU2RoDzb7qJMvSdFEA2crpcDY6voHFPvC8g6lfa9C/htsHnzgnIQJ
	 02IlqiEwGhx7PU1IusXlUssDGWp5llIPzYk2dqT7uhlG0cioXjPBkQ+uo1jxFirXQK6OU
	 Ct9x8UuKk/Sz398DaF4pDpqAnvhbH1a9YOg954vKIrWxPvzWDGon7TQnhFrfJ/ODfIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797964890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JjiMK2mDjUYqTeLxUSmd50Bm9iJ/qP/zSzZpUONbFQM=;
	b=Q2yhAPQDbugmJnVMFsWxG/xaCCAJibHQChaX7hIj6JKsgjjUkSC3NKtr6Q2bmXYt9WFW
	 hpOeiiIrkqYhEyBxPlfIKOn7e4j533jfneoas/LOYrSYEGS7E8E8tqhKriAPkvejaJSMb
	 Wim10dDYyhKKJTYls+hqdK9yoDpw8PT5i35RmbR85oRgW7ClX1k8c+m8QRbeRyn0UDUog
	 5Epfw/e4Df9t9D/M5fgxtCVmWwZDlzcnQ2Uiq0/rZcoBnAPRV5NaE7BGwZiydGtvgwRp7
	 im7gqeRT7BxUORY9vzTWYb5oqOLAGVGO2o0eW7TL0jZh8qf0EwQmb51b8inFsYVWXUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3hwCQ7Y;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839F3606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839F3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3hwCQ7Y
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56c646b924so179127966b.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797964888; x=1798569688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JjiMK2mDjUYqTeLxUSmd50Bm9iJ/qP/zSzZpUONbFQM=;
        b=m3hwCQ7YseiFJncWxUsElzbDWdYPrywMnZKh2/pQaFPTC7tmz9cZjQOe4PN8pHQ4Fj
         oViBu3bi207fBnibhthhzhhwV9xH0gnRH02yh6sSrlYAPmCTpi7NHhCVOVeIw5WEk+eP
         ju+O5BvSSy6gRfDW4fQrBd2DHZLA6pQdmurzxVmF9D+7gfRJZ1LEeZh+dAJxgSVSz0fa
         v+HjfMWigfuakvh9j17p61m8zeuzT0a8UoYxaF40hnZyZvelbnCKKw+rXHYMpS9/nH92
         l5wxGPyzpYhZPA9GH+W0kamwLmAuyVWV01XsaqXzSF81dD5Q/7q96sjvu83ZlJjPl2Td
         u/vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797964888; x=1798569688;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JjiMK2mDjUYqTeLxUSmd50Bm9iJ/qP/zSzZpUONbFQM=;
        b=ejCK0GFqZtyDn6LJIAdvDcS5f//NZq8YjW+4cWmxVPzKNzvndcaR0Uenxomo2Xfwhm
         W2b/QdqjM7LtHEETf2cBeEce6pQFkZAO/s3+KdfDpR3BCL/8pDk3ladKCsi4CdYhxTnE
         IeMODDcZ+deOCCs7r8ea/LrFCoXXsWkYBFHnHC7HO90ixJDW2J7SQLGGrVovci5xYqLB
         Le5ryhIpD99nczSPniyYsaj6nLTCNisNmY42PIBCt471OKWpNuABdJNn+XhHJs3dUn3I
         Nf99nwF7ZlVjyhDbiPAO68Sq17xPTUi8AfKED1QrQfEnu9DUKjp2DUw5Xk4hWwpG/VvP
         ANbw==
X-Forwarded-Encrypted: i=1; AL+hErHtyiy0Wgjv+FPS9Uu5NPj01UiJpSaheuvHyUorBWOtCGJ6ffCtO6+aDJ+W5uBo32SHY09SNdJY7Z6+jp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGXUCLvmkQKNH+oDWxpX5mQSpgkLq9SxjepsxKstjfx/3re1J4
	5LAiZaYtLylJeNJOuyX+VZPTzZI9g+c8dkMHcldF4yAqwX2epohiaeY=
X-Gm-Gg: AZFdTZfkju14Prh+f9XoRCCJemZSvGilnYSh/+X+4LagdR7jqd6QU7IMxxrPveMUlEa
	344TdsLSCumPdanL5FhndAT+aPwEporynMOPSqbC0KCoTCFTLTBGfYdmW58C/Xqd33lqH1Y1wks
	BH/3HF14+vsfwc+5z6LCtJNyf4uuGH3JR/up80VmNuI3LP7IJp8wqXPfVWlND8TaT9yDBB6F76n
	mtajAeAmR4pTLVvrP+h8qsk9H5tlAZX2xmlnpvJGcOz338NrlQfYH7xPExcOil8A0RYbFEjzEEJ
	uJh4/gnLHpBc/VBzR+Gflb2tMbR3mlEPDGUyIhmqUL/Cg/1nusqx/EJ759PmUO1bJ4RLaFu4c/T
	Dc3VRKQ1PtaVDpOandzcpYaqWwNtMC4tPRIakC+gx3/ei0m7KVPeb+xRAcTPigEA8IjAM35/upu
	EF9e0nGD1xuGPkgUOppS+vE1tXMnBaKaTsVFWVvEGQimhxLILfk/mB7pE1aFPnDwmbAUxbRbgP8
	KGkfTNb9G8XqGehNYeKxNAwnpIuL/oc+9XjylKxN1+9GNfTEnLLfH4jfeHDg+Bgw8e59sXeNhsE
	o2zoHn+BD8k2OSxyiCjqkUYz1bB93DVOlL3xEH9q+86oLmHflwX2ViajF1g4CwnrFjuZOUISbsT
	f97Z092JAvdpQQZ0n2EgMLK5Ql4TZe3hlTRMPcAljy5cfvzMiTHg/xjSS+7XW7SdbeTFs45lytm
	bBUhEuLfw+yvwlaFx0AF+dyOZKjB4SEqgFMGfg+ZgTy1xFjdmFocvX3piyKmbM
X-Received: by 2002:a17:907:94d1:b0:c59:9cbc:e5fc with SMTP id a640c23a62f3a-c59ea9478dcmr184135066b.47.1797964887555;
        Tue, 22 Dec 2026 10:41:27 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43f789sm265542666b.12.2026.12.22.10.41.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:41:26 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	barnabas.czeman@mainlining.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] arm64: dts: qcom: sm6125: Add cluster idle states
Date: Tue, 22 Dec 2026 19:41:24 +0100
Message-ID: <20261222184124.9888-1-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Switch SM6125 CPUs to hierarchical PSCI power domains so the last active
CPU in each cluster can request L2 GDHS or L2 power collapse in OSI mode.

Downstream trinket-pm.dtsi specifies CPU mode 3 and cluster modes 2
and 4 for L2 GDHS and L2 power collapse, respectively. With the cluster
mode shifted by four bits and affinity level 1, the PSCI suspend
parameters are 0x41000023 and 0x41000043. Use the entry and exit
latencies and minimum residency times from trinket-pm.dtsi.

Leave out system power collapse for now. It requires RPM notification
through MPM, which is not yet described for SM6125.

Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
---
Changes in v2:
- Drop comparisons with other SoCs and the test paragraph from the
  commit message (Konrad Dybcio). No device tree changes.
- Retested on a Xiaomi Mi A3 with next-20261221 and local board support.
- Link to v1: https://lore.kernel.org/r/20261217161628.18833-1-majidhhdri@gmail.com/

Depends on: [PATCH v2 0/2] arm64: dts: qcom: sm6125: Add cpufreq-hw and
CPU idle states
  https://lore.kernel.org/r/20261125215550.1834075-1-majidhhdri@gmail.com/

Prepared and reviewed with AI assistance (Claude, Gemini, Codex).

 arch/arm64/boot/dts/qcom/sm6125.dtsi | 122 +++++++++++++++++++++++++--
 1 file changed, 114 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm6125.dtsi b/arch/arm64/boot/dts/qcom/sm6125.dtsi
index f30f7b16db6a..4ba29fec58d8 100644
--- a/arch/arm64/boot/dts/qcom/sm6125.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm6125.dtsi
@@ -44,10 +44,12 @@ cpu0: cpu@0 {
 			reg = <0x0 0x0>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 0>;
-			cpu-idle-states = <&little_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 0>;
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			power-domains = <&cpu_pd0>;
+			power-domain-names = "psci";
+
 			l2_0: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
@@ -61,10 +63,11 @@ cpu1: cpu@1 {
 			reg = <0x0 0x1>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 0>;
-			cpu-idle-states = <&little_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 0>;
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			power-domains = <&cpu_pd1>;
+			power-domain-names = "psci";
 		};
 
 		cpu2: cpu@2 {
@@ -73,10 +76,11 @@ cpu2: cpu@2 {
 			reg = <0x0 0x2>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 0>;
-			cpu-idle-states = <&little_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 0>;
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			power-domains = <&cpu_pd2>;
+			power-domain-names = "psci";
 		};
 
 		cpu3: cpu@3 {
@@ -85,10 +89,11 @@ cpu3: cpu@3 {
 			reg = <0x0 0x3>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 0>;
-			cpu-idle-states = <&little_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 0>;
 			capacity-dmips-mhz = <1024>;
 			next-level-cache = <&l2_0>;
+			power-domains = <&cpu_pd3>;
+			power-domain-names = "psci";
 		};
 
 		cpu4: cpu@100 {
@@ -97,10 +102,12 @@ cpu4: cpu@100 {
 			reg = <0x0 0x100>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 1>;
-			cpu-idle-states = <&big_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 1>;
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			power-domains = <&cpu_pd4>;
+			power-domain-names = "psci";
+
 			l2_1: l2-cache {
 				compatible = "cache";
 				cache-level = <2>;
@@ -114,10 +121,11 @@ cpu5: cpu@101 {
 			reg = <0x0 0x101>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 1>;
-			cpu-idle-states = <&big_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 1>;
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			power-domains = <&cpu_pd5>;
+			power-domain-names = "psci";
 		};
 
 		cpu6: cpu@102 {
@@ -126,10 +134,11 @@ cpu6: cpu@102 {
 			reg = <0x0 0x102>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 1>;
-			cpu-idle-states = <&big_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 1>;
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			power-domains = <&cpu_pd6>;
+			power-domain-names = "psci";
 		};
 
 		cpu7: cpu@103 {
@@ -138,10 +147,11 @@ cpu7: cpu@103 {
 			reg = <0x0 0x103>;
 			enable-method = "psci";
 			clocks = <&cpufreq_hw 1>;
-			cpu-idle-states = <&big_cpu_sleep_0>;
 			qcom,freq-domain = <&cpufreq_hw 1>;
 			capacity-dmips-mhz = <1638>;
 			next-level-cache = <&l2_1>;
+			power-domains = <&cpu_pd7>;
+			power-domain-names = "psci";
 		};
 
 		cpu-map {
@@ -182,6 +192,44 @@ core3 {
 			};
 		};
 
+		domain-idle-states {
+			cluster_0_sleep_0: cluster-sleep-0-0 {
+				/* GDHS */
+				compatible = "domain-idle-state";
+				arm,psci-suspend-param = <0x41000023>;
+				entry-latency-us = <360>;
+				exit-latency-us = <421>;
+				min-residency-us = <782>;
+			};
+
+			cluster_0_sleep_1: cluster-sleep-0-1 {
+				/* Power Collapse */
+				compatible = "domain-idle-state";
+				arm,psci-suspend-param = <0x41000043>;
+				entry-latency-us = <800>;
+				exit-latency-us = <2118>;
+				min-residency-us = <7376>;
+			};
+
+			cluster_1_sleep_0: cluster-sleep-1-0 {
+				/* GDHS */
+				compatible = "domain-idle-state";
+				arm,psci-suspend-param = <0x41000023>;
+				entry-latency-us = <314>;
+				exit-latency-us = <345>;
+				min-residency-us = <660>;
+			};
+
+			cluster_1_sleep_1: cluster-sleep-1-1 {
+				/* Power Collapse */
+				compatible = "domain-idle-state";
+				arm,psci-suspend-param = <0x41000043>;
+				entry-latency-us = <640>;
+				exit-latency-us = <1654>;
+				min-residency-us = <8094>;
+			};
+		};
+
 		idle-states {
 			entry-method = "psci";
 
@@ -228,6 +276,64 @@ pmu {
 	psci {
 		compatible = "arm,psci-1.0";
 		method = "smc";
+
+		cpu_pd0: power-domain-cpu0 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_0_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>;
+		};
+
+		cpu_pd1: power-domain-cpu1 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_0_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>;
+		};
+
+		cpu_pd2: power-domain-cpu2 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_0_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>;
+		};
+
+		cpu_pd3: power-domain-cpu3 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_0_pd>;
+			domain-idle-states = <&little_cpu_sleep_0>;
+		};
+
+		cpu_pd4: power-domain-cpu4 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_1_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>;
+		};
+
+		cpu_pd5: power-domain-cpu5 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_1_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>;
+		};
+
+		cpu_pd6: power-domain-cpu6 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_1_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>;
+		};
+
+		cpu_pd7: power-domain-cpu7 {
+			#power-domain-cells = <0>;
+			power-domains = <&cluster_1_pd>;
+			domain-idle-states = <&big_cpu_sleep_0>;
+		};
+
+		cluster_0_pd: power-domain-cpu-cluster0 {
+			#power-domain-cells = <0>;
+			domain-idle-states = <&cluster_0_sleep_0>, <&cluster_0_sleep_1>;
+		};
+
+		cluster_1_pd: power-domain-cpu-cluster1 {
+			#power-domain-cells = <0>;
+			domain-idle-states = <&cluster_1_sleep_0>, <&cluster_1_sleep_1>;
+		};
 	};
 
 	rpm: remoteproc {

base-commit: 457855803966543b2fa0d6407e87df50820ec572
prerequisite-patch-id: 3fa224cf152930c63b3564eee347d30c16596a6b
prerequisite-patch-id: a740a349159822f05fcb435999df867154c352a0
-- 
2.56.1

