Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.92.40.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638699;
	b=4T+Rk3+fpYFfp6SQvkZ8Y/cSUIgNvOTqw4QvEs+Aj8Vu9uCCPu4Ow9WWFckOX3RO4TCx
	 RmIm3B/LeJhYfAqcf43yh67Vt9lJ4SXn0ONoru5mBAySru+KZ9vUrkBITUiEeVR/h5UsY
	 tXKvromH2lHJvmOxRyFg00/mLX0eCQBjODh0x+rgXNZDWseAbzJhG+TT2nsnbVkurTenS
	 nXRC5lq2xqpHLjWgEykA3PR7HE12s6z4YfTZHLB2doygdFlfWBy4xKMeIASotjCsJ0dl0
	 dOkXKE/XN5G060NnJmGRzoVVyvqMX6H36J/aU4tQRET6FE6kdOh2uXP3HPrSSiAnWCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638699;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=DXXjNKweYgbDLvkiv1294v2OWwDJAbfomd9bXSLqbng=;
	b=S2OdgCHGmXQtA0He+ZjPwilUFzW29CPR6NczahC28YR9IUAyLAHC9JoHGkyZIJJETFd2
	 YV7VnH6dRkiwrLRtm/0SraTt5InYdj9zuODrRXNczwAp+M4tuTJDM3mrouAqA62Tn34BJ
	 EGyDQjxYSFg/OEgXNHO4SQeyiGZBce9W5jhL2SJ5VohRQWXh1DSY4SHQGYDwDejYNH33i
	 szwsXWaoSUjyt+vwbmMgcoHS0nmNLfrk4HGDqTh7uNaBQbwbjy9kTZGnyzFHDWXVX5xbu
	 JCr7ZtueHXHUWMdTxmkNEUNjjRRI1tYujrHp6zCUZAbALRShcsMdS0wEdOLRAkKBSGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=thorsis.com;
	spf=pass smtp.mailfrom=thorsis.com;
	dkim=pass header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=Q1UI36v8;
	arc=none smtp.remote-ip=217.92.40.78
Received: from mail.thorsis.com (mail.thorsis.com [217.92.40.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AE58606A321;
	Mon,  7 Dec 2026 10:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AE58606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=thorsis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thorsis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thorsis.com header.i=@thorsis.com header.a=rsa-sha256 header.s=dkim header.b=Q1UI36v8
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 12C9C1497B7C;
	Mon, 07 Dec 2026 11:18:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=thorsis.com; s=dkim;
	t=1796638704; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding:in-reply-to:references;
	bh=DXXjNKweYgbDLvkiv1294v2OWwDJAbfomd9bXSLqbng=;
	b=Q1UI36v89dNNKSm8bJPN42Y2mPIddATm0lrIBnx1qgLFUh9r7eT1VviORb+P0MkQSCI2BC
	QNktdCvR5wSgV+9J7x7w3ZF/BbseQzxp9hrwcyhUyLwmgkKAxrDcXiNi3TxBZf6CNdC7eM
	LcT9T0id7FZ6suGk9Z3e3MRERxSL/I76tVqaut3BlSxqsKf3uVYY4B3LJ3ffl+gTG+64Th
	Wc/Re6VNWJ7u52kokN2zgvnL6Yard314vqewv8vd3sBJCA6r1lBzLZko565jeNKE3Ga+Ft
	ujZ6vq44lermTrrUlsv1vAIQcmqJb0NYAUdOmw1BC7rpk47nBUfApceEMFqGfg==
From: Alexander Dahl <ada@thorsis.com>
To: Claudiu Beznea <claudiu.beznea@tuxon.dev>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Ryan Wanner <ryan.wanner@microchip.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org (moderated list:MICROCHIP OTPC DRIVER),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 07/16] dt-bindings: nvmem: microchip-otpc: Add required clocks
Date: Mon,  7 Dec 2026 10:15:33 +0100
Message-ID: <20261207091603.37152-8-ada@thorsis.com>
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

The OTPC requires both the peripheral clock through PMC and the main RC
oscillator.  Seemed to work without explicitly enabling those clocks on
sama7g5 before, but did not on sam9x60.

Older datasheets were not clear and explicit about this, but recent are,
e.g. SAMA7G5 series datasheet (DS60001765B),
section 30.4.1 Power Management:

> The OTPC is clocked through the Power Management Controller (PMC).
> The user must power on the main RC oscillator and enable the
> peripheral clock of the OTPC prior to reading or writing the OTP
> memory.

Confirmed by Microchip based on vendor internal documentation (see link).

Since these properties become required for the already-documented
microchip,sama7g5-otpc compatible, this is an ABI break for any
devicetree using this binding without specifying them.

Link: https://lore.kernel.org/linux-clk/ec34efc2-2051-4b8a-b5d8-6e2fd5e08c28@microchip.com/T/#u
Signed-off-by: Alexander Dahl <ada@thorsis.com>
---

Notes:
    v5:
    - amend commit message to mention ABI break
    
    v4:
    - Add clocks to the required section of the binding (Claudiu)
    
    v3:
    - Removed clock-names (led to confusion, and not used by the driver anyways)
    - Removed redundant example
    
    v2:
    - new patch, not present in v1

 .../bindings/nvmem/microchip,sama7g5-otpc.yaml           | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/nvmem/microchip,sama7g5-otpc.yaml b/Documentation/devicetree/bindings/nvmem/microchip,sama7g5-otpc.yaml
index cc25f2927682e..bef0246a79f16 100644
--- a/Documentation/devicetree/bindings/nvmem/microchip,sama7g5-otpc.yaml
+++ b/Documentation/devicetree/bindings/nvmem/microchip,sama7g5-otpc.yaml
@@ -27,14 +27,22 @@ properties:
   reg:
     maxItems: 1
 
+  clocks:
+    items:
+      - description: main rc oscillator
+      - description: otpc peripheral clock
+
 required:
   - compatible
   - reg
+  - clocks
 
 unevaluatedProperties: false
 
 examples:
   - |
+    #include <dt-bindings/clock/at91.h>
+    #include <dt-bindings/clock/microchip,sama7g5-pmc.h>
     #include <dt-bindings/nvmem/microchip,sama7g5-otpc.h>
 
     otpc: efuse@e8c00000 {
@@ -42,6 +50,7 @@ examples:
         reg = <0xe8c00000 0xec>;
         #address-cells = <1>;
         #size-cells = <1>;
+        clocks = <&pmc PMC_TYPE_CORE SAMA7G5_PMC_MAIN_RC>, <&pmc PMC_TYPE_PERIPHERAL 67>;
 
         temperature_calib: calib@1 {
             reg = <OTP_PKT(1) 76>;
-- 
2.47.3

