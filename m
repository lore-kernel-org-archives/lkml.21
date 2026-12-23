Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=5.75.144.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021120;
	b=4PEeNR1N8UmD1rc8AEU3Xh5hru+UfapWm2lH/xp46GUCJ8j3zufyydh/0gd5ZSEjCfZI
	 LqhK1ewc//0b229ljG4kkwCZtXT3RdB318Dv9hwRILQos+OAlJmR4BtPOL+sPfpnXpi6C
	 EMV/vbIs3hBnGiq+OgjihpXy/bWcWA9K9owtqtABG7/hA9b5prTC5aDWddr+MbwJ++rUI
	 69142V9LQz8zpTYenbew4XGrYYl+vg4hbfAG+wLgbnZzRyZQuykr/9ar6olNRT8SCheqG
	 FCdc8euA4M5myB31XaYPQO0QHkT0sJ9nPIADMZn3CDGcZYVNexKV8PbsSrxHqruu2OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021120;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Message-Instance:
	 DKIM2-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=iMT/Esie/zwBACV+iCCmBiwFB/kyFUa9nhstKKMnfuI=;
	b=PKbVqO2Z8psTVeoKSf5dSPbQElwb6NcoNOvQEsklcSx0wIiW5PMP5/iDjQPi18u7kQG9
	 iwu1uKbnzq4fbGZOesJ2qo7KDeED/s5Xgpfr8nLJ15oVF0CAT/+hcYVEk2tR7CH0Zbuzv
	 oSjRyrMTXf+KfPTo7aTJPUKKAF1sdSWMEOtyaObvRWOHC5rVCnKwkk5Res1DYAujtvdcB
	 ZWTGsochuLtlsytwe92aXH0d+T30PH2+JUITGr+kZT6kVzk3PeUmMw8Okr52fUFUztPiX
	 HyTeKoS+ryuwb6LF6Ll4C2JB4RqGAp6z7Pllgg57uA5T868WFJX3IHWIHl7j/Mjhrwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mainlining.org;
	spf=pass smtp.mailfrom=mainlining.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b="/Fuaw3+G";
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=huzAdKKN;
	arc=none smtp.remote-ip=5.75.144.95
Received: from mail.mainlining.org (mail.mainlining.org [5.75.144.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A65606A337;
	Wed, 23 Dec 2026 10:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A65606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mainlining.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mainlining.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=mainlining.org header.i=@mainlining.org header.a=ed25519-sha256 header.s=v1-ed25519-20261206 header.b=/Fuaw3+G;
	dkim=pass (2048-bit key, unprotected) header.d=mainlining.org header.i=@mainlining.org header.a=rsa-sha256 header.s=v1-rsa-20261206 header.b=huzAdKKN
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798021116; bh=iMT/Esie/zwBACV+iCCmBiw
	FB/kyFUa9nhstKKMnfuI=; b=/Fuaw3+G4o2Q0JCX1r0e+yy+HFP+6kVXr/kVnZpN/MRkoCePkN
	kLIpGabJ1q5z/S0jIqaulDTDUUWMv41sDpCg==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20261206; d=mainlining.org; c=relaxed/relaxed; r=y;
	h=To:Message-Id:Subject:Date:From; t=1798021116; bh=iMT/Esie/zwBACV+iCCmBiw
	FB/kyFUa9nhstKKMnfuI=; b=huzAdKKNdYIDy7wWmwVT/2sFboEAEpKtVJFrXNeRAmBYh0PKL1
	GgO+F6DAtntFzwdrpoqqZNe9vJ4/UBF92ljoMO/jmpLA3Ixado9cklpSyw1vfns/gZ1eZnKsIWk
	tdUtSAGWcXWQAMUol8aGtC4LyHBY1Qn9ty4DI+OMjs5AzDUxWGn1uZdM30fjIlVkuNZAOZY2/7Z
	HuGcQ6p8u4xE8PPb5CT8+4BaOFOraX0l/R0EwHfDrlFylObeEjj8Mu0L+z8aFDYkdWTVQDv8gIJ
	udLhZ9L6NLbTo2Hl1tDJynaSn7Zuyoh1y/GsYFYdjDBHJD6Ip7T6U5wiF4lsWN5aUKg==;
Message-Instance: m=1; h=sha256:8kyMgV1VzpTOzYt5PoDm3F/mxYVIQP7yBtdBd76j
	Y6k=:C4rSY7/IpJxKtTmYCYpY7yQ4TDJkqJzChPob6wCsKlc=;
DKIM2-Signature: i=1; m=1; t=1798021116; d=mainlining.org; mf=PGJhcm5hYmFz
	LmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=; rt=PGFiZWx2ZXNhQGtlcm5lbC5vcmc+,PGFuZGVy
	c3NvbkBrZXJuZWwub3JnPg==,PGNvbm9yK2R0QGtlcm5lbC5vcmc+,PGtvbnJhZHliY2lvQGtl
	cm5lbC5vcmc+,PGtyemsrZHRAa2VybmVsLm9yZz4=,PHJvYmhAa2VybmVsLm9yZz4=,PGJhcm5h
	YmFzLmN6ZW1hbkBtYWlubGluaW5nLm9yZz4=,PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3Jn
	Pg==,PGxpbnV4LWFybS1tc21Admdlci5rZXJuZWwub3JnPg==,PGxpbnV4LWtlcm5lbEB2Z2Vy
	Lmtlcm5lbC5vcmc+; s=v2-ed25519-20261206:ed25519-sha256:dsY74E+e+NIwQZlkBgCy
	6bThbCrPVVsNjXi972E0RSJ9zQOv1tqET5DZOgXPgZ9765d8alQ5aszy0ZdYsjeZAg==|
	v2-mldsa44-20261206:mldsa44:rG74r65McBj0Ndh4SniIblcCiCMjnzVBmqzARnaqG9Zn
	bByKHPDXhxt8cJPQvCTEkfCrn24rqDfIijslLy2VTyYnN5Czdcp7Hk4HWumdta9thlXC7ViG
	82H+qjWxzSLFILPnCQesw+bQRIf2Cjis3HSO9O22IvWMxjhaO16NZIfa2fDF/+krqSfzqQmy
	D++lagQQS6A7jl5TC3J/fwvb01fpDZrNQZXZCD2cAY5+JtnjX5DKl1upwXeNXUiH37igfOeg
	ce9+A0oOVBJYCemTcZ4T5nrautBtsPJANVkQ1mGOuImRT2OZC8R9XEp298gK7yGalPV8sQsT
	iiIn26R0uik3ngLl/BtS/9rdY1UQpXrkgg9v0VR63Uhy6ol0PKiT4wt6EymQPuCSKXMmfakb
	+xsZ91TWhv3B2Wq6oyUUJN/u57T4qEFoMKXTJD3+pSCv34VzIvpCHFK2jU/4+NJsHueBhAtS
	zT/AHi9Rswv/kJw4Ie+MnZeTdbqW9NqiJ5W/qFF09HYz0lgbsPHclhO5cQlIK/oBfOqocUvG
	4yf3B9wM6bV76cN12CnaOs6ojHQvRJx4GEfCoslNpGDlv06RkbhFUK6tmia+cx+In2WdIqUP
	ecfS+igirgmI57C2yqZZTKVZq8783RZio+krbtqYJdF432GDaaNsM4GcgiN3cfdP3PKWXqJB
	e37pGyXF6NrbwUlNWNGJSCG2y6Jc0XohVfo7FXW+ut7uhQPqcU8VKpvMDK0FNbeVEqQXaIRj
	+72rrl+dNMhgUF2z0GGh3P+nN++05zVC1TCwA+na+KffpcsD44BlLnhVyQWwI4cPrakuy/sN
	O9aXcYAOAS8PeC0gYUXRhIQAe9O6Mb6hipR2A9zmyEgXeG3IXGYFVNIVX8TBBWeUM6SS1VMA
	JywyK1GLumP8AKO7del3XgtLI5KVnDcdXqfOQ4bfeMyMXzcEs75Q8SV9urCH2sT4fdSxrmFP
	w8HSS32vuATRi2Tkp0KYJc09aTCMV+7qC1MJCkOG/2pyhrHJnP870R1JbXgtUpXvHLnigno3
	566E6o4PIvbrTu433F6ENVogrmodL/AgEq8lABES/nXqyB6XQ1J8tMo0WHB/5fMVBVx7m63B
	oiXqhkeZ7HWNgATXjPemE27/ujR3Ff+M4uw3GhV6F+wxOeZRvOmATBxlA5gVqhAGum13xGBB
	uztVkUA6DodciaUuxU+/n7uz/hUkXdxqNFaSXYquHwOxmjeQwmXBdCjD7AnRzVuMep3iNT9j
	EjMR7xKKNwgnD9uF2DdRa24GqrIko3xRrVX8yqSzobzJ/HoQ7AmyL+cGowsxaheFlqZeeQLI
	J823f6s6+efoNwZH4SRqy/7arVNB0rIUFXTjwVtujrIWd35wLzRomngW6w1AKt9PqvEFlgmi
	rDU961WyRkFyIygNYQukjyrULYmu0EdgUA3Kq72AmGaWr6gE1qm/Z20LbtWkJgmvhjUc6m6h
	VN2BsYYmNk52yjqY7jvOufUx5nHT6EtD5HQm/uAdbda7iU7iUQoKISRs/s+6q+8fCZ61qGiZ
	EPJQTgNq6vT05unyISsYgwpt6x7ysQKXHvhRdX3Wc4I+WTigarE6YxJ/AALsRXBUmhslj8nK
	c+z+ZGfuqQTOasWnUkWiVSkw8XeFFub1pQQ8eN6tK7DLsQmmJ4c9j19OF1cSn5vEQVjFn3sV
	tD0X84xdzB1Ti2RHooQgoLPT157GqV0D2LWAsQhCPpF5R6IcaomU9AK7AQLcx5/qsUvveMTp
	ID55AuQxa/H5b6fxpKRgMm0wf4OVJEEprxNza1XT+FN0yJRWg4er8ljFK/xKizT0+ApqYpZb
	MMAEHScZhmw9OrunJCkdlxNVpE+x6ElgIwLQfDmdSYC7iV8CG+llBISujR6iH7Pbmcs3C0w2
	JTDqonu+hAHL3w+M+XPzTyJvBX2/5FlgT1/bjHP/hEkMc0QrJdNxD1WzTASEkoROXXIKWT/4
	+mATgG8FUk4/HY9jrArLTLjEjPd0XnL1edOAvjq85fDb8RDKxmqHy6FqWoZ3/ccUDhTICxug
	q9zCRd4dVRbNj9CpYxtpTQCdvIS/sajQ7N0hLa63zfvpQS6dJdgIXzKpbZRadhyTTNO0iBTj
	C+ajlq6P1CZOOH/loxlGEaOBf6tIAUjBiWv1HxoC7A+6C57N3LHBNvLKiV6ao4TVmDF3y3Gq
	bzTLI4X74F7qyb+QA57Tl1YX7j8PDIx2wFvOjXCHWEywZaa64Z87tpbwPEE/lQ0cyjoC8lAf
	uuc5pftwttaDhQvn53tedEvZ9YwtpZernTNVc3x2b3XcVBzqxmfKLand1Kbg42uvXTtP+W8D
	101U3su0DRhCbR8VLPEkOBhgjUOCZtYb1eQTueAVtwF9RF5wWHsRDkuHORUnJN9jyiYzAT2k
	fiESn/F/Eq0qc8cnsUNi/SaLsDigu4C7jdTqyLxBtjGkWhqs8mC9PZqU5ECBkHjhF8+DXTtA
	g5dBYf8A4/KYKNrXwU+9XHdq5g7a+2Py6dMKjuAxLP8XvuuGQbzyuFuoDCXXT3W6V+NUxB0r
	RmHowf7RuRCz7oMvDKzycXpyYoT9Auvgebba6hENQl6xlPNq2ABfaBYyP5/8fOXg89Ymzk6p
	MdShofh1cPDgX/oUskicz9WoApCnVLtHlqD8vSgkr9fY6TiuINGoTTCeytJlsspdWgwpbSHe
	QmXyp9suV0hWNJ+Rb71I2N/ykhK6MmqkZi2QxiyYIVidZNIkl2bU2oMSSkY3ZGYIzRHl/Zgj
	DwFZ820uRVw2gKBbBlAWxCa6rKO/rvoIqe588EsUwF8L2O6cheUxV9aHO7bCqkW8vbKK7Cyx
	SQQCUwvrFpHlmrxUrRieN8mf5gO8Cw3fUhTFMDQSFe+ntAMPA+Gb9vGy+yswPWYx1ijiboyJ
	tc05n7uCRI97f+Z2o/LPDmSCJuBI6dmczsMQ5G6EmIRoCMdEwxSbJQrCn2SojdsKHtk7UFV8
	xR0QHcF6gozqMur/4dT2AGQLZaSEM1TNMMZPgXd1Aqjuoq3uGWy0oqjoQu+RMyhfkmiB97rt
	QLxkijpWvOGsXXGfEZT9O1PES+SoGsHz6TJbYKK0pMu93ssCDhsqL0FQWF15fYWImrS+ytHo
	ATdNUWWBlqKzy9vt8vYIHSo/Q0l6g4SJiouZo7bc4uXx/P9CRV9lcJefqqyywM7U1d/t8gAA
	AAAAAAAAABMhNkc=|v2-rsa-20261206:rsa-sha256:oL++1Cv4VqokGVrhyDW0puVTmzfJ
	wnA61Ifv4DSDyveWhPV0t+qkpRFHF0k41edaW47X939U26FKa6p8BJqY2ZYSL65pt+K4h9kx
	AIDjylahvKbPBruHT4nejetCJfmoNpyYzahixCMBn7h2lIJHsW0vaVVFBdnbxmcWBDOOlWsw
	ZLsrs1Og6CX9yew79QpF03Sdsx4CFlrDEK9nIeEHcuJAoKvqKCj247ltflx9EWBoysxGIQSx
	e5N3dbsp3pwOCvkoYWz/w4HIhGVgYrwR/6KCF5rsAGD9BMhNdWYD9mJf2Y7Zye8A1/hr6FmH
	iyS60Z5oIH6z5ArEUWsiLDz7TA==;
From: =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
Date: Wed, 23 Dec 2026 11:18:33 +0100
Subject: [PATCH 2/2] arm64: dts: qcom: sdm450: Add initial support for
 Samsung Galaxy A20s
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261223-a20s-v1-2-95a8f829d0ca@mainlining.org>
References: <20261223-a20s-v1-0-95a8f829d0ca@mainlining.org>
In-Reply-To: <20261223-a20s-v1-0-95a8f829d0ca@mainlining.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Barnab=C3=A1s_Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798021114; l=7483;
 i=barnabas.czeman@mainlining.org; s=20240730; h=from:subject:message-id;
 bh=C4rSY7/IpJxKtTmYCYpY7yQ4TDJkqJzChPob6wCsKlc=;
 b=Z4zj+wsexKg+uXT/j+APy7dj9BcifJ1fqi5Nwr4bFM4p7gLGC2WCpDJk7X8+yLbJTBxvZE0M0
 RNTIMVktx2KC0HgjJXr1gpzP2XBlh8pm7Y6KPOTj7CvGJky6qvsk+Fg
X-Developer-Key: i=barnabas.czeman@mainlining.org; a=ed25519;
 pk=TWUSIGgwW/Sn4xnX25nw+lszj1AT/A3bzkahn7EhOFc=

Add initial support for SDM450 based Samsung Galaxy A20s.

Signed-off-by: Barnabás Czémán <barnabas.czeman@mainlining.org>
---
 arch/arm64/boot/dts/qcom/Makefile                |   1 +
 arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts | 293 +++++++++++++++++++++++
 2 files changed, 294 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615e..ef9beae5823e 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -393,6 +393,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= sc8280xp-microsoft-blackrock.dtb sc8280xp-microsoft-b
 dtb-$(CONFIG_ARCH_QCOM)	+= sda660-inforce-ifc6560.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm450-lenovo-tbx605f.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm450-motorola-ali.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= sdm450-samsung-a20s.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm630-sony-xperia-ganges-kirin.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm630-sony-xperia-nile-discovery.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= sdm630-sony-xperia-nile-pioneer.dtb
diff --git a/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts b/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts
new file mode 100644
index 000000000000..5be32a215327
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sdm450-samsung-a20s.dts
@@ -0,0 +1,293 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Barnabas Czeman
+ */
+
+/dts-v1/;
+
+#include <dt-bindings/arm/qcom,ids.h>
+
+#include "sdm450.dtsi"
+#include "pm8953.dtsi"
+#include "pmi632.dtsi"
+
+/delete-node/ &cont_splash_mem;
+/delete-node/ &qseecom_mem;
+
+/ {
+	model = "Samsung Galaxy A20s";
+	compatible = "samsung,a20s", "qcom,sdm450";
+	chassis-type = "handset";
+
+	qcom,msm-id = <QCOM_ID_SDM450 0>;
+	qcom,board-id = <QCOM_BOARD_ID_MTP 0>;
+
+	chosen {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		framebuffer {
+			compatible = "simple-framebuffer";
+			memory-region = <&framebuffer_mem>;
+			width = <720>;
+			height = <1560>;
+			stride = <(720 * 3)>;
+			format = "r8g8b8";
+
+			clocks = <&gcc GCC_MDSS_AHB_CLK>,
+				 <&gcc GCC_MDSS_AXI_CLK>,
+				 <&gcc GCC_MDSS_VSYNC_CLK>,
+				 <&gcc GCC_MDSS_MDP_CLK>,
+				 <&gcc GCC_MDSS_BYTE0_CLK>,
+				 <&gcc GCC_MDSS_PCLK0_CLK>,
+				 <&gcc GCC_MDSS_ESC0_CLK>;
+			power-domains = <&gcc MDSS_GDSC>;
+		};
+	};
+
+	gpio-keys {
+		compatible = "gpio-keys";
+
+		pinctrl-0 = <&gpio_key_default>;
+		pinctrl-names = "default";
+
+		key-volume-up {
+			label = "volume_up";
+			linux,code = <KEY_VOLUMEUP>;
+			gpios = <&tlmm 85 GPIO_ACTIVE_LOW>;
+			debounce-interval = <15>;
+		};
+	};
+
+	reserved-memory {
+		qseecom_mem: qseecom@83600000 {
+			reg = <0x0 0x83600000 0x0 0x2d00000>;
+			no-map;
+		};
+
+		framebuffer_mem: framebuffer@90001000 {
+			reg = <0x0 0x90001000 0x0 (720 * 1560 * 3)>;
+			no-map;
+		};
+	};
+
+	vph_pwr: regulator-vph-pwr {
+		compatible = "regulator-fixed";
+		regulator-name = "vph_pwr";
+		regulator-min-microvolt = <3700000>;
+		regulator-max-microvolt = <3700000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+};
+
+&hsusb_phy {
+	vdd-supply = <&pm8953_l3>;
+	vdda-pll-supply = <&pm8953_l7>;
+	vdda-phy-dpdm-supply = <&pm8953_l13>;
+
+	status = "okay";
+};
+
+&pm8953_resin {
+	linux,code = <KEY_VOLUMEDOWN>;
+
+	status = "okay";
+};
+
+&pmi632_typec {
+	status = "okay";
+
+	connector {
+		compatible = "usb-c-connector";
+
+		power-role = "dual";
+		data-role = "dual";
+		self-powered;
+
+		typec-power-opmode = "default";
+		pd-disable;
+
+		vbus-supply = <&pmi632_vbus>;
+
+		port {
+			pmi632_hs_in: endpoint {
+				remote-endpoint = <&usb_dwc3_hs>;
+			};
+		};
+	};
+};
+
+&pmi632_vbus {
+	regulator-min-microamp = <500000>;
+	regulator-max-microamp = <1000000>;
+
+	status = "okay";
+};
+
+&rpm_requests {
+	regulators {
+		compatible = "qcom,rpm-pm8953-regulators";
+
+		vdd_l1-supply = <&pm8953_s3>;
+		vdd_l2_l3-supply = <&pm8953_s3>;
+		vdd_l4_l5_l6_l7_l16_l19-supply = <&pm8953_s4>;
+		vdd_l8_l11_l12_l13_l14_l15-supply = <&vph_pwr>;
+		vdd_l9_l10_l17_l18_l22-supply = <&vph_pwr>;
+		vdd_l23-supply = <&pm8953_s3>;
+
+		pm8953_s3: s3 {
+			regulator-min-microvolt = <1224000>;
+			regulator-max-microvolt = <1224000>;
+		};
+
+		pm8953_s4: s4 {
+			regulator-min-microvolt = <1900000>;
+			regulator-max-microvolt = <2050000>;
+		};
+
+		pm8953_s5: s5 {
+			regulator-min-microvolt = <400000>;
+			regulator-max-microvolt = <1140000>;
+		};
+
+		pm8953_l1: l1 {
+			regulator-min-microvolt = <1000000>;
+			regulator-max-microvolt = <1100000>;
+		};
+
+		pm8953_l2: l2 {
+			regulator-min-microvolt = <975000>;
+			regulator-max-microvolt = <1225000>;
+		};
+
+		pm8953_l3: l3 {
+			regulator-min-microvolt = <925000>;
+			regulator-max-microvolt = <925000>;
+		};
+
+		pm8953_l5: l5 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+		};
+
+		pm8953_l6: l6 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+		};
+
+		pm8953_l7: l7 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1900000>;
+		};
+
+		pm8953_l8: l8 {
+			regulator-min-microvolt = <2900000>;
+			regulator-max-microvolt = <2900000>;
+		};
+
+		pm8953_l9: l9 {
+			regulator-min-microvolt = <3000000>;
+			regulator-max-microvolt = <3300000>;
+		};
+
+		pm8953_l10: l10 {
+			regulator-min-microvolt = <2850000>;
+			regulator-max-microvolt = <2850000>;
+		};
+
+		pm8953_l11: l11 {
+			regulator-min-microvolt = <2950000>;
+			regulator-max-microvolt = <2950000>;
+			regulator-allow-set-load;
+			regulator-system-load = <200000>;
+		};
+
+		pm8953_l12: l12 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <2950000>;
+		};
+
+		pm8953_l13: l13 {
+			regulator-min-microvolt = <3125000>;
+			regulator-max-microvolt = <3125000>;
+		};
+
+		pm8953_l16: l16 {
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1800000>;
+		};
+
+		pm8953_l17: l17 {
+			regulator-min-microvolt = <2850000>;
+			regulator-max-microvolt = <2850000>;
+		};
+
+		pm8953_l19: l19 {
+			regulator-min-microvolt = <1200000>;
+			regulator-max-microvolt = <1350000>;
+		};
+
+		pm8953_l22: l22 {
+			regulator-min-microvolt = <2800000>;
+			regulator-max-microvolt = <2850000>;
+		};
+
+		pm8953_l23: l23 {
+			regulator-min-microvolt = <975000>;
+			regulator-max-microvolt = <1225000>;
+		};
+	};
+};
+
+&sdhc_1 {
+	vmmc-supply = <&pm8953_l8>;
+	vqmmc-supply = <&pm8953_l5>;
+
+	status = "okay";
+};
+
+&sdhc_2 {
+	vmmc-supply = <&pm8953_l11>;
+	vqmmc-supply = <&pm8953_l12>;
+
+	cd-gpios = <&tlmm 133 GPIO_ACTIVE_HIGH>;
+
+	status = "okay";
+};
+
+&tlmm {
+	gpio-reserved-ranges = <0 4>, <135 4>;
+
+	gpio_key_default: gpio-key-default-state {
+		pins = "gpio85";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+};
+
+&usb3 {
+	status = "okay";
+};
+
+&usb_dwc3_hs {
+	remote-endpoint = <&pmi632_hs_in>;
+};
+
+&wcnss {
+	firmware-name = "qcom/msm8953/samsung/a20s/wcnss.mbn";
+	vddpx-supply = <&pm8953_l5>;
+
+	status = "okay";
+};
+
+&wcnss_iris {
+	compatible = "qcom,wcn3620";
+
+	vddxo-supply = <&pm8953_l7>;
+	vddrfa-supply = <&pm8953_l19>;
+	vddpa-supply = <&pm8953_l9>;
+	vdddig-supply = <&pm8953_l5>;
+};

-- 
2.56.1

