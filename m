Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397064;
	b=wuO8Q2NikLLOJPBeWGpoVkI9N6pJUHhozMYeavRcC20e1xuyb63pYyJ9K7xERjKEb0vp
	 kWPmVhxiIHbCmty/88oKViQI2MOE25ZQJ2WG3yG1Hs+kQPGY2thQDYd/wmvPfD3A9I2Qq
	 JFpf0fzLL2e+Rhd06Ub5yUOHR5q6xe8e0/vk4g6t5G7n8XDD3cOkyNcgqpgKD3/KcX21m
	 k5qZLAoZESyUPpqn7tHmAPdtmhxSO1D05KhpwGQ9DNf5uc9KhX1/2E2291wBj6ALc88cB
	 +y1RyhLDm4D1gbTHjt21DCJLSCgy7sDINnh9znCfLyNkaZFWKNKeNyEUB9UvZwJ0W0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AP/WaXh0pYqAPOjIx+ad/b7Df03n/K8EQBSnip/9eb8=;
	b=skAn6wo7TwYEKI6NWDttoLDS8YexYfge2deWfawCIIE5x5V4Rizisb3OZ9m2kMO0h+Ti
	 jtWojFSV8Cj/378XXBZyslbWS7jyeFEUG0EPphyqNf+lVUZj4OXYaxjROwg0Ny/+0bBHG
	 jiNOGZ8srESItMASRQP0Rje6fKXHG5/ZVJPc/FjXZiiv0hBwj1KvkqnHcLOKQBI4gXhYu
	 cUIv02QFNKZq+0drQ/s7CNtDyqFySkrRuSgYd9WHfS3SbiN5u4F3ai8UVC22/JWib3owK
	 SBsuvv07eFAyjgvbDObvDOooRsD5IKHwo/24cW6evipIZTupBL+zGqzFB+2cB7QklSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kF4ztq2V;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D28606A686
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31D28606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kF4ztq2V
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c527383d51eso45620266b.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397063; x=1797001863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AP/WaXh0pYqAPOjIx+ad/b7Df03n/K8EQBSnip/9eb8=;
        b=kF4ztq2VeXjnGBSbCTIVaH0q0nBPiMp9zV/AaqF5VlM/J45++QX7sNsi1l7dSY+2cf
         Bb9huVwsMk0rsiGNT4LwjZJ/aZ3/bH+P+H8Iqjwllvqxsu3SavWnHl+2LXY8FvQfKWoB
         6oLRLC4ZSpHmXGHgIvWdIvUHplkL93Eok9eJmmjPsxqTDW8DDfUAenFf/ZiBRfN//Nfg
         5/Z0GNb1TARIJmtuXMzUXmjxvY5nfz1WCgxr+itxOpcLAchr8IiWyCNBDhf4T+e2CZDT
         f1STRFGlK1wMXWV6uHaJ/m6tV+UsZvtGUjXEVsxIUWQKM6NxFgLzIi6jbUF0MBM23Y9u
         6RlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397063; x=1797001863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AP/WaXh0pYqAPOjIx+ad/b7Df03n/K8EQBSnip/9eb8=;
        b=fsfaosXwQRXPyg06kGSfPD4KlyOmqRS2Z46UFFZ+Bn6k+ULPQIczWy8RiXZGBfk3R1
         n5L2vysQK36Y9wnuxU3aTP2Aluzf8cvwP2f7Ko7PvOSmGeonYNSSzzbT2UxBNyqLX0Jq
         1SHnTCjM3e1hl8hojRacfs2q1H67S7nFn6y+BxLx0iPMJV0+ezx24ygjzX6mysCx0KxV
         Gw67ySNUe9kqrcz7uRZjpyz4qQyLncZG1fxC3PFqO/rUY6SONFWrEeI4Yks7vjaiZXhy
         oaVjPlgHquTU/IuypGyevSsgMwZ3k3D5PN3L2ooJSmnZcJ/Kpg4jpLsH+BM73Ss3vYOB
         xCVw==
X-Forwarded-Encrypted: i=1; AL+hErF+OnfAJ0ESEgCcSYK38oOqIP37Lp6teawhmPPaloM2/ndNPt6qZLTXDBHnbsgqQhFLwgndFMx9abrW3xM=@vger.kernel.org
X-Gm-Message-State: APuU4Z98asy2aXNFvgsrij3s20IBqLFp4mUIGtyXzHRtu2dVoP9K4cO1
	M0BOz26Ec26Okk/gGLEG28LkxWjN3mFcN6GxcsARrfN5Iu6kvphdeftO
X-Gm-Gg: AZFdTZfu3atcFRpMiWWzYxNroWQuBjYG1LLm/ZyYdPP0W1Xzfemyzwx2oXGcBLKwPIO
	UFQHIvfoD4REw5zNj33MtD0pvlf+u/ct/zZJQ4CrI0OIDLgrbDYTfkOAT08K0TmBsKtJ0ZnUq4y
	Q7MzXpcMVaRAO7GCrvAU+xqESgBzCEf6RUUHYGMwM7EzEnisreC64GxKynBWwUYnKf4R26oWyWh
	LnjuJbHNgLlrQ+ar/f/JTp8HTsPvwkL6BIoLtKOuDGwkvVP8oOjCb8gMf8uiERJJfdT3mgCjhb+
	g2EWcfNnWxoCuV+ZHCZolE6U0/s/46x91tXpeJG3P1opq19mI7tQ9KsaLLfnknpmpehGjmZXhsp
	7cuQ2BZM6s0ORzeQlXVoW0VB5VewNgZ+2WoPbgmK9IBUrtEHGRhj9/z3vrEM/u9dzmAFOxyqOTm
	HB0amY4Hua1DEM/rIK/PbHvBhotST/aPCRwhxzBgjINViQ7XcR2TM1yVNMtM1SY6+w/1BkMlAc4
	EuNKxJfnMH78hXOrDNS2FLNfqMpUplHJMe4FBP09Xfx5ScD2aWgf4O80Bck92mCBdEeZym7VFdI
	pG/NmHH7clTrDsU/TqRG65xlrwLrPw/ecE70UXlM0UXjbkq8
X-Received: by 2002:a17:907:1b21:b0:c51:b2d:acf4 with SMTP id a640c23a62f3a-c5262242d7cmr179529266b.14.1796397062627;
        Fri, 04 Dec 2026 07:11:02 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:f785:7f17:f988:40ad])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7568sm129047866b.2.2026.12.04.07.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:11:02 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 4/6] ARM: dts: broadcom: bcm47622: Add TWD, reboot, MDIO and SYSTEMPORT0
Date: Fri,  4 Dec 2026 16:10:50 +0100
Message-ID: <20261204151052.393800-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204151052.393800-1-wafgo01@gmail.com>
References: <20261204151052.393800-1-wafgo01@gmail.com>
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

Add timer/watchdog block, reboot via its soft reset bit, the MDIO
controller and the first SYSTEMPORT (WAN).

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c..e1d20799b 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -152,6 +152,19 @@ nandcs: nand@0 {
 			};
 		};
 
+		twd: timer-mfd@400 {
+			compatible = "brcm,bcm47622-twd", "simple-mfd", "syscon";
+			reg = <0x400 0x100>;
+			ranges = <0x0 0x400 0x100>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			watchdog@80 {
+				compatible = "brcm,bcm6345-wdt";
+				reg = <0x80 0xc>;
+			};
+		};
+
 		uart0: serial@12000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x12000 0x1000>;
@@ -161,4 +174,28 @@ uart0: serial@12000 {
 			status = "disabled";
 		};
 	};
+
+	reboot {
+		compatible = "syscon-reboot";
+		regmap = <&twd>;
+		offset = <0x8c>;
+		mask = <0x1>;
+	};
+
+	sysport0: ethernet@80400000 {
+		compatible = "brcm,bcm47622-systemport";
+		reg = <0x80400000 0x10000>;
+		interrupts = <GIC_SPI 96 IRQ_TYPE_LEVEL_HIGH>,
+			     <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+		interrupt-names = "rx", "tx";
+		status = "disabled";
+	};
+
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
 };
-- 
2.56.1

