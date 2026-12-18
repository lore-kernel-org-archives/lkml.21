Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609963;
	b=ded7kX29hJWe3BOYJOgFYUCmUgP0EwPWeExKnAzf2lo22nfMhFLloBm6C1/8maFL6Kjl
	 EGbk3pkx9gVfdC+T54tRafQHWPkCSnT+SIkuGcLk2OdVBvXDnQazSbKrV1WaBdQSYyabT
	 b5qNqTJh6ADo8Sd0jTAEn0/6sVHV4DtLhBVoP2G2Yctdc6A9jeU2QvG8zh/OToE8RZ6Pw
	 glxvVp63AykdiFJP6kEWl/4uA9aRKOMAAF49EmyuKBWho10JZFRvYt9k2nBULsVun4T3D
	 Rp4VfMcAQNMxqhGA/WtWIUhJzNfvmN3XuxmrochRihGYPC3XCu3ur5ebgEU/M/sX8gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609963;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=ETlxSp0T1c8AX/VhONDrS4J1SKrQaJ/+qnMHUEdlhTc=;
	b=4IAqz6VZFAGuUnC2sOdhvijA1BTdjgx6+WIrHhAxC2Yx6/ZggcCgcm7x4YjVjM199X2m
	 0EcmYwaBioSruEMZuShvoDsx5KvVkjsa2vciJWH++4aYC3M1qKTMI4vx1GLVneJg9gMhr
	 blq5Yeu6zKZY+xTg2tQ+w1WHvFwcP9ALM4y3bkD1Tnm7fvImQ5Weftoqf7txZrXGzK72S
	 ihcIieUQ+R4oy0mabuN2lswu0EaM8liLc8PLyH0QGwfyeKvGPjAbvKRtYwSjIo8rBYVgu
	 xlzpUm/4QW4HnHxZqpPreKrLksb+4/uuHrU5SAdN+niCGEjRrKY7ZCqHgMd110/xmCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x3+cDsyo;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402B2606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 402B2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=x3+cDsyo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 046214E41A24;
	Fri, 18 Dec 2026 16:06:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C69216044E;
	Fri, 18 Dec 2026 16:06:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 60B4A103C1006;
	Fri, 18 Dec 2026 17:05:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797609959; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ETlxSp0T1c8AX/VhONDrS4J1SKrQaJ/+qnMHUEdlhTc=;
	b=x3+cDsyorojnZvqvO3o29d1AyvxwsbziZlltB3/Fl5iY+DpHbQdz8V6EEsVr57bPYMFV6P
	T8HroOvzWTk7vP2KZx0Lc41Nh2z6sCcOa/7GSmAUDk02Nv1Qnz9rQmHW11dZYKmJSXpGUi
	zeJQlrNx+Br9X8qqR8qLigpsJHTZJCyjG6D/sDLBrM0Vkt1hQrYfbI3VpEunYYu3SrOQ+k
	lsSzm9Vigycgcexr8hJaECp3tE5Wb1KaEIBPXCX5ADW4lNz2udA3mBTiUua1QUZPG7e0aG
	saY0zJo19z7nuzIJVaxx1po5LdVs1QNEtJDQ2cbBK/yrFTwRINmoBMXdHPp7sw==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Fri, 18 Dec 2026 17:05:38 +0100
Subject: [PATCH v9 4/5] MIPS: dts: eyeq5: add MSI controllers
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
Message-Id: <20261218-eyeq5_msi-v9-4-d93f214662d9@bootlin.com>
References: <20261218-eyeq5_msi-v9-0-d93f214662d9@bootlin.com>
In-Reply-To: <20261218-eyeq5_msi-v9-0-d93f214662d9@bootlin.com>
To: Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Gregory CLEMENT <gregory.clement@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

Add the two EyeQ5 MSI controllers. They use reserved-memory regions as
their doorbell windows.

Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
 arch/mips/boot/dts/mobileye/eyeq5.dtsi | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/mips/boot/dts/mobileye/eyeq5.dtsi b/arch/mips/boot/dts/mobileye/eyeq5.dtsi
index cec5ad8752285..ab63a90ed3e92 100644
--- a/arch/mips/boot/dts/mobileye/eyeq5.dtsi
+++ b/arch/mips/boot/dts/mobileye/eyeq5.dtsi
@@ -309,6 +309,28 @@ gpio1: gpio@1500000 {
 			resets = <&olb 0 26>;
 		};
 
+		msi0: msi-controller@5840000 {
+			compatible = "mobileye,eyeq5-msi";
+			reg = <0x0 0x05840000 0x0 0x10>,
+			      <0x0 0x05840040 0x0 0x20>;
+			interrupt-parent = <&gic>;
+			msi-controller;
+			#msi-cells = <0>;
+			interrupts = <GIC_SHARED 7 IRQ_TYPE_LEVEL_HIGH>;
+			memory-region = <&pci0_msi_reserved>;
+		};
+
+		msi1: msi-controller@5840010 {
+			compatible = "mobileye,eyeq5-msi";
+			reg = <0x0 0x05840010 0x0 0x10>,
+			      <0x0 0x05840060 0x0 0x20>;
+			interrupt-parent = <&gic>;
+			msi-controller;
+			#msi-cells = <0>;
+			interrupts = <GIC_SHARED 48 IRQ_TYPE_LEVEL_HIGH>;
+			memory-region = <&pci1_msi_reserved>;
+		};
+
 		iocu-bus {
 			compatible = "simple-bus";
 			#address-cells = <2>;

-- 
2.53.0

