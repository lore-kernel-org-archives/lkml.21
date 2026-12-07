Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.92.40.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796642412;
	b=FbF/CdOwbo3a6eYxv8nXESuePoTcUI+dT9kGWYMJP0il+uJIBGe3ytiRWvI8YE7qLIfj
	 5gx1XjPSXwrekVdomaoueFjB2CHJCJxW0vOT+T7lo4ggOTlFKMO/HZ2nFAukamTYR81Jz
	 mXXCbM7o/9bgbiYkCSJKdWiHw0bI4uA2+6g0t2hZL0hrao964ttkszNPgo1ppWtQZ+LKC
	 HamGIVVL36lampCwQX0/vDc3UaqiBNShFuerWjUkEPwdze8CdJXIdxvBVRaMetNgMzpab
	 g4G+4UEo1vkeTD+V0aEc1ln9Gp1TNP1epuda0iMgIBVM+gF6WYbtMnNEC2J3/TKYRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796642412;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=jmfk0esMUczfTAu+UQevv7K2Qi4FT/mtgbaSksxBCtg=;
	b=jleouj4YBK8j9EbhF9ipaSHl35eWLKITpGwM4Ze8vfCfRm2pzUQABT/Jaexo6f2Nk0WH
	 cMZzZMO/yWa0sPwi89YdaOWMs6W2a4Hwndmp6cF1DJ3o4RVGfAXwCS+Z2Dlf3JHruRMD3
	 2Xxz/8Z7CrVclTMsdcL7afXM/1pvftmoApkykZJSynVgkfxk0gTg5syIGzuw/bM9S9wPX
	 Lpi74nZ4A1J+GVuvrhyMEfYQXtpXCD/8p+QAOtzxihAKHL1A9oAwT5j9xDNuOBhmvAvMX
	 EsqBZDOyeOo2F1e3ncshx5E4g6k9ZVwrMsoEtKZHIQrxhu/V/YhXVch57KeIXxmZjtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thorsis.com;
	spf=pass smtp.mailfrom=thorsis.com;
	dkim=pass header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=rM6nUMnR;
	arc=none smtp.remote-ip=217.92.40.78
Received: from mail.thorsis.com (mail.thorsis.com [217.92.40.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A5E606A689;
	Mon,  7 Dec 2026 11:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A5E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thorsis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thorsis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=rM6nUMnR
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C2D051497BBA;
	Mon, 07 Dec 2026 12:20:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thorsis.com; s=dkim;
	t=1796642416; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=jmfk0esMUczfTAu+UQevv7K2Qi4FT/mtgbaSksxBCtg=;
	b=rM6nUMnRCbfYoFb4G15oUnisR0rRMUdm8asIe8s3RDfjmayD/Fl4oygc7HUH+iwDH2lUJv
	ag9n/jcb0lCP1oHvMEu94E1oQI2awIk1rEjiQhXUBJp+RMiIk3aEVnZtcQXAkQdzPcaimG
	rSHjPr4xU3LPAIVImZa7gCrVtIWnk/cQ0wlj8R0xzSIIIy3C7TboBTjgLg7h6vLzitkSqa
	uHBpyM/YJKElNOcqBt0TIDh7oE7Joq7x/9WQHRX16L4yz6/X4PmnvSh5oyYibSRhM9xpne
	Zdk5JWBIJmU4PPqJxjTbPbN+nIMo9toeRpxanmmzhfJ1PpEKvq9fLFsXmnicGQ==
From: Alexander Dahl <ada@thorsis.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ryan Wanner <ryan.wanner@microchip.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Microchip (AT91) SoC support),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 14/16] ARM: dts: microchip: sam9x60: Add OTPC node
Date: Mon,  7 Dec 2026 10:15:40 +0100
Message-ID: <20261207091603.37152-15-ada@thorsis.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207091603.37152-1-ada@thorsis.com>
References: <20261207091603.37152-1-ada@thorsis.com>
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
X-Last-TLS-Session-Version: TLSv1.3

The One-Time Programmable (OTP) Memory Controller (OTPC) is the secure
interface between the system and the OTP memory.  It also features the
Unique Product ID (UID) registers containing a unique serial number.

See datasheet (DS60001579G) sections "7. Memories" and "23. OTP Memory
Controller (OTPC)" for reference.

Node disabled, because not critical for normal operation of the SoC.
Can be enabled on demand by board dts.

Signed-off-by: Alexander Dahl <ada@thorsis.com>
---

Notes:
    v5:
    - Remove #address-cells, #size-cells
    - Disable node in soc .dtsi (not critical for normal operation)
    
    v4:
    - Dropped new microchip,sam9x60-otpc compatible,
      use microchip,sama7g5-otpc instead
    
    v3:
    - Removed needless header include
    - Removed clock-names, not part of bindings anymore, and not used by driver
    
    v2:
    - squashed with patch adding the clock properties

 arch/arm/boot/dts/microchip/sam9x60.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm/boot/dts/microchip/sam9x60.dtsi b/arch/arm/boot/dts/microchip/sam9x60.dtsi
index 4b777c61c1e09..5b3fdbbab999c 100644
--- a/arch/arm/boot/dts/microchip/sam9x60.dtsi
+++ b/arch/arm/boot/dts/microchip/sam9x60.dtsi
@@ -155,6 +155,13 @@ sdmmc1: sdio-host@90000000 {
 			status = "disabled";
 		};
 
+		otpc: efuse@eff00000 {
+			compatible = "microchip,sama7g5-otpc", "syscon";
+			reg = <0xeff00000 0xec>;
+			clocks = <&pmc PMC_TYPE_CORE SAM9X60_PMC_MAIN_RC>, <&pmc PMC_TYPE_PERIPHERAL 46>;
+			status = "disabled";
+		};
+
 		apb {
 			compatible = "simple-bus";
 			#address-cells = <1>;
-- 
2.47.3

