Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310619;
	b=wyF8pcTOlNLoGTZZmX8p4po8bzuFdi8ZLlPDRh+3BAkl5xAh+dK3HvE7lAyl21s63AU3
	 og9MM2ws1G+mjsudtW9aXT+tgoLbUZosfomE51ir71+YCoZgGTx4ENGNLEOy27Y6m6nzT
	 HRfHq83QDUH0mTKMt6lGTq8NTNTTqW+qtsEAEQAXFthsQ5gBJpCXqJTVWLDxnSlnxzO9c
	 2K/goRgTKIGYIq+sBtH7Bg86/Kq+OgXTqgrl+9q+GJP7Uy0r+ZU0zt/6WV4n980/iRoe7
	 jVYYvi/2mNdMtqC8grmbTyW7ACAqE5Lk3Sk9eCSTA9/ADftPv9Any00mKe4U8gnADbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310619;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=+c+7QLIr/6xnjzeRbgVMydkl5tX7ycl5LcLTqkY0J/0=;
	b=U3VIDKts7+gUAmKrsiCl5UWDLD8f7ZK8I3HtxoZAIXQW1X1MNwLl4BU4LUEser4FUnGB
	 B14hlPNor4sgw25vO1iBEQiwf9uaQvVqykDpSIH2rif2tlurHzsiLKwQ25WrCClGrnTH8
	 58YdP3o6m85gj/p+r3cwTc94j1R4aVK8yUj9oiVhFCqhNwBIZIa1qCuU/1QVvAsfM5lHm
	 fT0oNLJD7T0s0LWkdRsi6tkTm7TQg0abZYy7bzSKiAp+V5XvSpgb9IqJsJJy/jooWpa8s
	 /SHxDyecP/X3cByyUIinC6+XZUXurmNB3kqHeGBVKZ4Pbc5Hy3iqYPPVenZkpN81tSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ge1EKT0y;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1BD606A333;
	Thu,  3 Dec 2026 15:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1BD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ge1EKT0y
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 9EBD6C0133F;
	Thu,  3 Dec 2026 15:10:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 31355604ED;
	Thu,  3 Dec 2026 15:10:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A08F311EA18BB;
	Thu, 03 Dec 2026 16:10:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796310612; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+c+7QLIr/6xnjzeRbgVMydkl5tX7ycl5LcLTqkY0J/0=;
	b=Ge1EKT0yQCzl6yEnBEQFx1yiQmhXt9lSQN8fWl8cvkVXxxOYRB6pX7ayTFKQ1QD/PQhQbh
	3bkLTgh9JJ+E0gr1e0c4QPH6cfoREJ6u128ffLp27IzREBWa1FnCu+PgaBDtDWIuX5Ippy
	Xr1cTFREoEsSRgiI41GW8BzxrVQVjRJ67h63Nr2r3VbYhraqn/jWQvVygQ5cA79jWjuBZu
	WNs6aP+SMcyFLW8WDPRikaFoGSsMy43umXh2Ues5gyBvp81gDVpwgsDLsK83ppQ7IdubNh
	D0qAa/OGipcBKrEO3J4wRR050tF2axSZPlxpIiZ1YVgnYi/lRaYVD4f/Qep03A==
From: Gregory CLEMENT <gregory.clement@bootlin.com>
Date: Thu, 03 Dec 2026 16:09:47 +0100
Subject: [PATCH v6 3/5] MIPS: eyeq: select the EyeQ5 MSI controller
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
Message-Id: <20261203-eyeq5_msi-v6-3-8ffe74494bd2@bootlin.com>
References: <20261203-eyeq5_msi-v6-0-8ffe74494bd2@bootlin.com>
In-Reply-To: <20261203-eyeq5_msi-v6-0-8ffe74494bd2@bootlin.com>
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

