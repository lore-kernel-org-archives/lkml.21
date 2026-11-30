Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009063;
	b=GFN9hlnCnZb+E4NJMFFuV2rvFCzhvDomP/5tMYmdQOcPZZJhVHhi4Q3mQY5Dn0dqkdq0
	 yVMadOMyBKM9r6XHpJWne9/UCHfdj5i967e4MZs15X/0Ny/qi8zXIv0AUQJzZjo4crEUZ
	 dfgeQIQqsw6BgXo6uu9tekWYhwnty3m6YfP7+I1nIodZ8G63sB46Uze5WH+c1CWNZMV7A
	 3QRt5udRDhe1jumxp3qtHFo+K7RSkUUs/TdiujEGKQJRysgKIMP+4hRLPGCF0x8q3CPoA
	 S5rk2Z92z3YUrNewVeyeS6aQBh0zDo+iAgjmLXWSPpwSqGgbNomplHbaIRGYsJ5Kljg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
	b=u+VxUom+2g3SBKjv+MDkIL88y1fSw3DZFgUZYqXQ/9rRONSoEmTeOz22kqCYfamexnuf
	 sv2GmLCwpqCeHZ8p3rTxMwSfwosK7NcVCoB7pvSapmKWxr3agvfqOsZsgaxGlyrHZhYbz
	 Djo+yxx3Xwc2QYke98YFnkzdfPWoA9l5JasUUP23JhDY+Fcl5GDokS2XFrJDsqAauDClv
	 NZb/KYI4zKDFK/jSP5dEUEl9ax+PRJdFJ9gEZfFCvKnhjJiZH/BDTy3Gu1QzWXeKTqe8m
	 0AEm8n1qK7+bw4vrBZ5Ak1Yp1CM96aDa4M8f9SF5+9NvnVaWSozrdpt0E74FInNcrHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJ0KXfti;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E24B606A338
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:24:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E24B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJ0KXfti
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so416480a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:24:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796009062; x=1796613862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=iJ0KXftiaWJbiNxhrObk97PgqtEN6JUmK9R+iG4OJ1yB5B9fFIEbz703KfzGbIF890
         ZRH+AAiNFqZtNqasiZbReXNo7uJt5ehWZOlUEzQ843e2mvV9tPJ3pl97MAU5794ixPUH
         bWuhL6eAAqPvee5fWjQ+d4ta7HODV7325eazKDux8EgogrO9Q1o4HsQhqbX6S30Ed+Lr
         t3q6aYu1jqTQJ3wgUbMnuTj58YRZpVasA+GtqIOOUTMbd5ym3mpDl4B7ZKjYMYn2rgIH
         /4PE3wrMwobIbuolJyBQm+NDgBRP4CIujknFTi+CU/ptS8nrJwcIv/BTjCeaD2ubVF45
         99vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796009062; x=1796613862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=wVP1iRHI4+/+aQPMwWY8G7hqRilZddvxbqO1wd4XxjSKVoPMiKO8k948AZ0eHBZJRQ
         /6dqhQAJXLgCZgPAQLrUwjTkUeVm6QmQLoSkskedSS80Lf7Kcn17hvJVDDwaWdRGpqq5
         AUoXHBPA9mlzN5Iy1fqgkMvTzFII1XRCC2LxMJ0mWPAkz5QMYKyWGmamU5G7lFlzj5ap
         ud6mpHS6f/QXe3p4bv6BJM4s+yzBDwEFkng4hEcm3y5BNjtusJ1yl7zfLIhmO0yPR3j9
         DPIAk4utwDpPNgXR7+jZpU2Imvx7fKrtoY9i7lTXY/O+oQxl1u/n36HsmLdH0QSpxHZy
         dDiQ==
X-Forwarded-Encrypted: i=1; AL+hErHtYU+YObhboiSJdRgEWIzUk2k3w+mbQZ0pti4uFw7L2ePP1urtToL00WXERYJyYmf8WnbDqWXovFheZMg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9lD2aGBEGfSMt00Uif3pB218to4iiUnxMRHWLefGLcF8VVDku
	ZTchd2O/SXSvckSxrxyUQ6TeRRF8uXUrCNOlvc2RILiCtrrM02tcDe+Z
X-Gm-Gg: AZFdTZez0WlNTA7FEamqkaNMlSkuGeBbB/Qdq8zRehpL8R3OpndhCqJjVSvLFwXY3Qn
	iUC2eRd5EAamZNtOeiP7qxR4W7v6YzFPLygdAsEKPNZIKe9IJZwzaEY6A04dba6B+F8n1CpaSMH
	hIPxNlXHz36i9OkXkMbjtIc9p4QOe+WNNPQ4769pccBYu8Gxc9UHrIft8DBLzz/jfS1EN1DyWi4
	zlNxJxVNaZrIiQDDH+mmVgxnVEG8ufIXq+Bf4h9f3QjyIMpdFb5ZCykQywWY5e2qIcHfmZQUgAR
	wUnzLG3G43n7Jn43CBZBjGBZNA1hFsxjvhRYMhdkQTCkIfPad5nuGTnyBebb4HycqWzlUu7B0z+
	i/4qonL59BG1NL9eysVYIy03rwnkEA3fX0vVVzYkCj+LbZcObg+WqLCvSsgvjuh2roaPK9/EKsg
	bKxQqe3b8iNyp94N1MMnJ04ApD6tLTgzvRMUHx7yp3ApbzFKRwawek1JbGk/mvtsbV5fiLwAnwe
	WyduQT2P7/gtCaEfc7/sgqIa3GP82zJ9NxP3GhAbXMsVhqUc+CNz+D2M9lClVqM+rhU48TTXk0r
	kwxIZbnwRLIFD0k66d++7VWyl26Wm7kpcNU4BTMHKPHKRWbTqsh20Qy5ku0l38YTBJ/DJ1D+B4i
	6FeRy+AoR2Bo=
X-Received: by 2002:a17:90b:4ccb:b0:3a0:7261:d58e with SMTP id 98e67ed59e1d1-3b41c8dc8aemr31953218a91.22.1796009061898;
        Sun, 29 Nov 2026 19:24:21 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53207150a91.7.2026.11.29.19.24.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:24:21 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>
Subject: [PATCH RESEND v12 3/3] arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC
Date: Mon, 30 Nov 2026 11:23:46 +0800
Message-Id: <20261130032346.1720769-4-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130032346.1720769-1-zychennvt@gmail.com>
References: <20261130032346.1720769-1-zychennvt@gmail.com>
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

Add I2C controller nodes to the MA35D1 SoC dtsi file.
Also, enable the I2C2 interface on the MA35D1 SOM board and
configure its pinctrl to allow communication with the onboard
NAU8822 audio codec

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      | 20 ++++++
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       | 72 +++++++++++++++++++
 2 files changed, 92 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index a029b660e8dc..488567f830a6 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -57,6 +57,18 @@ &clk {
 			   "integer";
 };
 
+&i2c2 {
+	status = "okay";
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_i2c2>;
+
+	nau8822: audio-codec@1a {
+		compatible = "nuvoton,nau8822";
+		reg = <0x1a>;
+		nuvoton,spk-btl;
+	};
+};
+
 &pinctrl {
 	uart-grp {
 		pinctrl_uart0: uart0-pins {
@@ -100,6 +112,14 @@ pinctrl_uart16: uart16-pins {
 			power-source = <1>;
 		};
 	};
+
+	i2c-grp {
+		pinctrl_i2c2: i2c2-pins {
+			nuvoton,pins = <1 8 4>,
+				       <1 9 4>;
+			bias-disable;
+		};
+	};
 };
 
 &uart0 {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 7228ad4735b5..28488889f564 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -372,6 +372,78 @@ uart15: serial@407f0000 {
 			status = "disabled";
 		};
 
+		i2c0: i2c@40800000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40800000 0x0 0x1000>;
+			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C0_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C0>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c1: i2c@40810000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40810000 0x0 0x1000>;
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C1_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C1>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c2: i2c@40820000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40820000 0x0 0x1000>;
+			interrupts = <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C2_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C2>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c3: i2c@40830000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40830000 0x0 0x1000>;
+			interrupts = <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C3_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C3>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c4: i2c@40840000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40840000 0x0 0x1000>;
+			interrupts = <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C4_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C4>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c5: i2c@40850000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40850000 0x0 0x1000>;
+			interrupts = <GIC_SPI 124 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C5_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C5>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
 		uart16: serial@40880000 {
 			compatible = "nuvoton,ma35d1-uart";
 			reg = <0x0 0x40880000 0x0 0x100>;
-- 
2.34.1

