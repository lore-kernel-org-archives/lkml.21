Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907595;
	b=yNBxNIRtoUaRqK8Rk2q7sB3SLFjdZe8GeyZcvIG5l2SSfzugel6k6LqPyzkYunQROhoO
	 1930fMMpkT1+X9SBpKnVcS0GzvswQ/Q9Lx1h6oaeG4TIKy9kDE5FBTWT+h2EZ4YhWm1J1
	 hbbv6vHwbUXDQKcHuE5GeF2cWO8djSw0Om5A/NVDv/QtoUo6l856Bd3fXD17V6u8hzAcp
	 7c0KnyUanSV8oh3zJOovHaeBtvII04oA9oJb+tOno499ftRmZSoTFpATHUEs3zNjCrU9q
	 zm07CTNy0+cjMu2FOVHyYX12oR5OG/CtbOuNW5OgmaVcWPAjQEHbU7JXW1vv+hHjpYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907595;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MwkZp4B6UaoSZ1yTBB3O7PpUa7ppUiybKBnA75BwQ8k=;
	b=zWzNAs/Vw/r/TZUkjTmnt5+LHr/DEiB89jrgzlrwwj9pCiBtN3gQdhnK1viJXCCegP5V
	 75H9pGlVgSfBKN+0d9yDLbHwQ2baxuajwigDtvKuFLMZf7ZttHEdcMNrLknV6XGSPqEI0
	 5yUWdgGbUcxpZj8KYl/v73HlTO6fj3f8tRkdJ7doFaudhfO/8bkdunWOBz6O19FM49ct3
	 uwXOUjPxhbL+lzubyzo3m5i4NnLjnmtbQ32zWVqzLy5XF6tR0GS6Yiwga1vZ414ABaSSe
	 0zS0U1JlOdS24NYn69q6ZPFkR6oUoLC4OGcOeQfom3EQ3k2Tm3B28vIbrhu8vY0wxBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NHpR7jrl;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6DF606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6DF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=NHpR7jrl
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so139888b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797907594; x=1798512394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MwkZp4B6UaoSZ1yTBB3O7PpUa7ppUiybKBnA75BwQ8k=;
        b=NHpR7jrlNwamHcXe/ZsQMoykrKvi85RIZpzho+56K8HsHW8wm8sjzBKyfQuyPFOSNV
         a5OonJsAjlmIfbKAO81qmbe9TMivp6v/J2oHby/voNfhHRTvwqiy9Nco9tYfToOSuxWK
         /5sjrMe+8zQh2Np6sz4TBtiQc7l2FCulW3bzpRAgaVeSQ0dTqEwfH+PvFPMoDLEOi5TK
         P523Q5tEZYJwJyChsrBInmlD8OaTssiLAatfCzYxagmLU2N2PC2TtTfCTFoU/lAwqAUO
         zLAgRHDLmirgGfXEtrKnRGZO2hQIPZnNv2Rsy8Go8/g6Cr9Ud9HFPHTX3RNC55y+Jjzu
         OMHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907594; x=1798512394;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MwkZp4B6UaoSZ1yTBB3O7PpUa7ppUiybKBnA75BwQ8k=;
        b=VqlVrMvpDJTv21WOFN5vkFHsu3M9ZAEDe2qdPg6BuZnCIhaA2uT2lpH+zEZG3eCbOC
         mMFdkKdgmXzr5owi37S6qq6WPAYDeBXfboD9IA1XxwW7fJ0oSi9oIriKreTOMPgWkdbH
         JF/nkaLjQeoMEgOvE4WAKSxZSpfLvNh4H7Nhb2a8jCw3JT4xyeO2BaIYgqFMDUYuxDBh
         5dYjSwmSuMqiFFfQqyajlSbpUxpaZA14mpwCOFawR5sLRrBbz0EwOiXaYHhgLokR+6FL
         AOyH/LNn7pSnkvedhKoXqKa7OW2o2ATtYzegSa1SPPCv7SOZQlnJ/AZj3MCiG9c3ZMAk
         h8Fw==
X-Forwarded-Encrypted: i=1; AL+hErEdGHIYJq3tzAvKXLwbDt5hblr4Y88QG0ibEPV6KX1hzH13CS+En75JwCOEAJvh+MLgHBmAr7U4/sXhftM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCMTSOwoM1XuQZbvCVlJstJJTgQI/mxL+D8IqKbhoMUoz9Ke7z
	o9/0+IxCSSbJEs1kKQeUxXiil2AwlwV7bUdBhGI34gEnBw8AwJZFahM+ABIy7KCin+g=
X-Gm-Gg: AZFdTZd6v/ZHBLQf1Gn+XxgSKZxVYjoVZQUIcAq9fofkISf9ZJuTlbsOLGJa54qeJLA
	jJWsXe53ytVnT9isbvqth5eug+/xPX3k1uQ15L0w04KgUcG5oLhAOOGyb6Rj1DSwA02VveieoFr
	T83LQ0hteCEehLZhb6kKS6+JhqPaP2Co1Hz5AL21S38vKdByz9Qyeh8cauxd6z0wpR5CS6pwDQ7
	XyicqR2NDMswtwxp8XoWEAZitb3xHyO2gnQU1Wlf25V/5HMBatVjjnfQ8Zk6XgF4/JuVATUtld+
	Rsoi7xgWXXJB3XU46rY+xf8Dylt3YAquQEhJ9e/TOHUklYSley2QWtlVsJnWc/v2MSnWztgdQ6A
	3lvfnegiheRzc1ap4PDiW+3XZhJeEz0kh08lNJxQrqfybb8S8InHEX7mcJyB5riFrM+DVl9InU+
	Go7/vOHPDxIuhLphdKD/3w3FXShP05dhBy8357q7Gptpi7M5H2x70hLH0JzPBF79H2qYFvLgJBH
	EWOIv4KNFV4I5nr/43pcKH59CKHE8u5eJ2OmjMhA1xR8FQiOPesX9w8fZnHLqCd0xIgOsZnuV5x
	ZWJdFT1oCdUMXpmj6/pSggAVHYGG48DyWaFOriDuWCPs1GhuCRlXpgyuNEcpiSofuXBlrmkpGSf
	cFUc/9UDE4017pyl/A5LsZBKEn8kcpUsuMnQ=
X-Received: by 2002:a05:6a00:3011:b0:8f2:39f0:5d77 with SMTP id d2e1a72fcca58-8f274e21ca0mr486210b3a.53.1797907594355;
        Mon, 21 Dec 2026 18:46:34 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm6810895b3a.29.2026.12.21.18.46.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:46:33 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>
Cc: Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ARM: dts: nuvoton: npcm7xx: Add stmmaceth resets to GMAC nodes
Date: Tue, 22 Dec 2026 02:46:32 +0000
Message-ID: <20261222024632.2155150-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

Wire the IPSRST2 GMAC reset controls into the NPCM7xx gmac0 and gmac1
nodes so the stmmac driver resets each MAC on probe instead of relying
on the bootloader to leave the controller initialized.

Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi | 2 ++
 arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi        | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
index e9765fd..af15079 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-common-npcm7xx.dtsi
@@ -143,6 +143,8 @@
 			ethernet = <0>;
 			clocks = <&clk_rg1refck>, <&clk NPCM7XX_CLK_AHB>;
 			clock-names = "stmmaceth", "clk_gmac";
+			resets = <&rstc NPCM7XX_RESET_IPSRST2 NPCM7XX_RESET_GMAC1>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&rg1_pins
 					&rg1mdio_pins>;
diff --git a/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi b/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi
index 65fe3a1..59a7333 100644
--- a/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi
+++ b/arch/arm/boot/dts/nuvoton/nuvoton-npcm750.dtsi
@@ -53,6 +53,8 @@
 			ethernet = <1>;
 			clocks = <&clk_rg2refck>, <&clk NPCM7XX_CLK_AHB>;
 			clock-names = "stmmaceth", "clk_gmac";
+			resets = <&rstc NPCM7XX_RESET_IPSRST2 NPCM7XX_RESET_GMAC2>;
+			reset-names = "stmmaceth";
 			pinctrl-names = "default";
 			pinctrl-0 = <&rg2_pins
 					&rg2mdio_pins>;
-- 
2.98.0.rc2.307.g244b56dba8-goog

