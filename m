Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436165;
	b=z5zO2pR6/UOoweM05Zl8kHEgiOpgWbinL7Kzjjh7qDL5B4T+tmQopNuiaCqKS1t/ZfPd
	 wLc+vmh/gX360XRYpcZNUMLMlR2bHRvad2ip1qOxjkFYKpaz8kdYfYAYLE1eiRjrfJ/rD
	 23pcR26Lte0GH9CbWiRAFEMXsVKvZ/UxMxu2pFp62OlfStZjtRo5EWlDF/SFF0q+Pnme9
	 A5IRGk8Ty2Sa+m+5D1SnRHfeS297HCWX6LAOII7sqEPSa0k8srBilS61vk6l8pBWN8qWR
	 yOFjjm5jiLxWsYe5Pu9hMGvzvpvqdnobpwB6Ots4JR/Ozx7yb8WkY5seoN/n1i9kwkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436165;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=+c+7QLIr/6xnjzeRbgVMydkl5tX7ycl5LcLTqkY0J/0=;
	b=JlaAiXZIFFXiscFWZ18GR20I/3dzXFkRhwt0rhswXlEcNeUuUiscQVzmmv8XcBwyTV1I
	 5/3cls8nOBrxx6pYef1ctXaPEfdm72WzExH309Fs+IcZEdAMWLfsM4ZimbQnSZfJR7Xb8
	 tKGgYtNKSfc2I5yoBoD3Jf4WdS8mhkdfP5e70DZvD/gG599MgNAc6sIvdfL4KwlUiYW1e
	 prcUT00rYvjzi9W+iD9qYh3UbpEzOhT+Bbr/kfNFP6RMLN7qLggGUiqiDBf+NJAq564M7
	 bWTfo9pg74by1Wg7VzXwcifQnpaD/LtAo4WOYdeJ2TrGty8HQr2fKh8ke+LqVJuQT5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="TEzgQ/tT";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AC09606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AC09606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TEzgQ/tT
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 101644E419E2;
	Wed, 16 Dec 2026 15:49:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D15FB60887;
	Wed, 16 Dec 2026 15:49:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3739D103C1F8B;
	Wed, 16 Dec 2026 16:49:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797436158; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+c+7QLIr/6xnjzeRbgVMydkl5tX7ycl5LcLTqkY0J/0=;
	b=TEzgQ/tToXYz0tZDpogTtpT0EW15BofMNSMt+ZqglpPG86x1wHGIAx4o/0pRneXjDjGdSJ
	WNaNvBVtdk6LJM88LUjQrazMsweiwYkKdbdTf5HImPUgFtRfJqmq9z89hCGt7Us9zQxdoH
	Y9lGJ77DD/AnIEf/8tmjnqH2h6BvvqPbmGq5a74rrkVy+DYQ2ouTqnaPbzalzzknREq9Uz
	8it6oXoOJfzh2jdjSNaeh5Vn/Y+km194q6F9fRrDwkXGEZD0/jq7hxsFGzxjyjnPpbxzI0
	HXTHRgcpYz+Rp7NOMNn+ZUCMSclkCfR3XLXu48cHYr26ujXk5t8USBW8Mjp61g==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Wed, 16 Dec 2026 16:46:26 +0100
Subject: [PATCH v8 3/5] MIPS: eyeq: select the EyeQ5 MSI controller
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
Message-Id: <20261216-eyeq5_msi-v8-3-16d09bfd72e9@bootlin.com>
References: <20261216-eyeq5_msi-v8-0-16d09bfd72e9@bootlin.com>
In-Reply-To: <20261216-eyeq5_msi-v8-0-16d09bfd72e9@bootlin.com>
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

The MSI controller is part of the EyeQ SoC. This change selects it by
default.

Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
---
 arch/mips/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index ed17c9b1624ca..19dbf24684b23 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -632,6 +632,7 @@ config EYEQ
 	select CPU_MIPSR2_IRQ_VI
 	select CSRC_R4K
 	select DMA_NONCOHERENT
+	select EYEQ5_MSI
 	select HAVE_PCI
 	select IRQ_MIPS_CPU
 	select MIPS_AUTO_PFN_OFFSET

-- 
2.53.0

