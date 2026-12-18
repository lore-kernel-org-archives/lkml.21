Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588253;
	b=FLPSiStLcpys09SeDL1Bqu0Qi7rQna44zir/ap+4UC3dGxPFrKpH1x3oPzLpHz5oBarr
	 2xlfybY1piD/VYhNpjthsjWGk56IKNlgQfBEA6VrSsqFQ+3vqIIISfG4S0mNQjjGswkPK
	 6WOvbBOwn1d8mIhjJAt81CgNr6nux11Vbcu1t3ZtSLXClBmvUv0lOPbdZmT8wzlhN7Cfg
	 YGcwqCaLnfAIzgtAVCjByu3dCSVW6gA1qlPnuFwxG91/xxneDs290CWBtD0FouZNapR6l
	 Hi6RHSkLslsnPGTgW7Y7sNSylwBrvEvXC5G05uvIBFoM5RA0GZU+g56g1/b0ggSCVOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OlRzHD1GlqPG08DgtdypBSBN4+H7ygeoiZPRhNCOgHM=;
	b=SPjknvFhsK/dLfk458NO5UgrDt+fdMghAaXvz7eQYPDw/WfoaHosNBiK8EfyxSjpcD6r
	 Lff4kQouYUQScvi9c3/HykhrzW/FewyYyju0XE9CBwze47V8Pkaz/GaYwFP3J/UL0nFOW
	 rKgFVq7wBoRV5V+bhNgkGmTMrK0Sk25aUhHSGT5K9rcLN/CxUpSnXVVnkjnhSWZfy6Tr1
	 Vkn+o39KjXtNY8Pqhv5BGN+Cf5B4C9MTOFWUG6nNhFJTkGe7eG7dx3i9qIfzS3Tqr9Tk+
	 SaU15XoA1bjV+yxqHkJvNphLpk97BBorl00AkksjenP/qDL5fRgJ1+ZbVq6OBLXul5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUIfUs3E;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAA8606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAAA8606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yUIfUs3E
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so289091f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588251; x=1798193051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OlRzHD1GlqPG08DgtdypBSBN4+H7ygeoiZPRhNCOgHM=;
        b=yUIfUs3EamX0NcslVGwGmZH6fWbwzuq8FtWubQswdydRo6gNqA12ETxIdnaMobNSXm
         3hVG0NPah1rEln4LI3c9z8eJS5q5nBAnpK0NGB77eCzGJrDN7iwEMvsGMAkgg8JXCWsr
         S/M9fPSTzhfz4le65TKUTVO4dxITBa1h4e5KxE32rClH9NebSvhwbly9XNO75t7gCuDQ
         4xmT+dEUhXfmL0UQktdhIPIyTqvR8rPxcxwY8ESRl2YJ7tAHquxk3S8NO0hmeVvEx8XJ
         PqWbjeFcdRSu9kgViiInYb8nOrgDrw+WfSpxoFBRAM85zQt6FFSjx+zwfzC4Q79aVSem
         LxHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588251; x=1798193051;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OlRzHD1GlqPG08DgtdypBSBN4+H7ygeoiZPRhNCOgHM=;
        b=MIsiSdj0zSilWWRHBzHs6+e7MFORkGDbpiWuK1ux3p4yKTB1pIr4PSmivGe+oGu6tt
         j1AYlPsGq483IBpFuJEMk0pl/GS6vi8fqeK5V0u1lHvd/bgzsKSsfcrIkpeHXZc6LA5k
         gbWVCOreaNZIfi3VcMFVhBVgKBKWgB7YXcZR3u117dKCy6an0bgv3GOLbcnQATEWlz8i
         Q5DfgEFSlp2yg+CztN9eGYIx7+mgPKmifzDWV0OSjwEHYVXyAE8TLTq1JBV910YNARiz
         A9ZjBZaNHNWckrcpBaEUF8cnXmiKx9nGWlvWYYRh1sWJRjV5BBfyh2+Kxka4N0Oy9ABG
         6+Zw==
X-Forwarded-Encrypted: i=1; AL+hErHsz2rAR5nl17/4ddsM/POWTUhJQ/hAHiP3YGbTyVWvK2BzL+K8oo1hNsuZVch7sE4KHapzcHlwyn3Zrvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOUcLqba3A+3OB33R9UEijJk1hiGVTqH30yvJqTpH8pCjShY99
	oCsNbn1P6STxpA9cUCak+OQ8BSPtW1BjXmJlP85MEiOAXCn7zj/QdK3W
X-Gm-Gg: AZFdTZePv6ZZK4W6eouJwA1Bml1OufN2W2HyjuiK8nfa2mgjYjlnFhNkmz/RGHGfiiM
	L/hcjP8mhO0dbqe88f8QkAKNKfg6W721roXxR+v1FEZd7hVIit3PH4v2paCETXqEsWgQgBfonOY
	QwciqfnzUZFkqlfp8yJmTe9BIKFIiRSpafnW+/bs4zGPtli+013URG8lnEdXOCo6YoTOlzlgq00
	XndiNO8aNynRgC9Ev/7tXYLKctbcGlq2iI26Imq+7UOwkvyOQBYec+rCBnocLgf9mH7J7qK1zNb
	XQF6waHbL7J7cmCjTASJbqZjlGS1uRkl+kbKzA3oZNFozuRMz1faDwtP42KxPshyAUNYt+z2+Pd
	OFKMM0mS5sTMSp+pjsJ3krLKWNTYjlJz98lNYbdhY64W+oJL6guwRTreF6IhMe+rpL0PaUGdVbg
	pZ1QlRG8H6dQLVeS9GuhYcUCxonwIU+JtEacTbYnKl9sUU0/wdCb2PJXWCbaDZ0TYTk2VxM+lrm
	hce7Xvh0xzTq0rrdaAezd6dhT9jgg0CcWLVOIlfL8PTCOtqYE/20+UecgRJ7/kpxwWLfVcACkKm
	+hHHS4UQKcLef5uC0w0X1fzqQvgiOZab886KsWYLVjyOfX1XT7EFutpT2aXjJPjIffjKilM8lh3
	Mu/efoeUwCIvHKE0yZhe4fOpe/xTdpWqcx8vrkfiBGGA1H1xp5Pdwrh4wUb5BV32Blk/ZmGQrFa
	l5676pTwg59cI=
X-Received: by 2002:a05:6000:3109:b0:498:364d:7509 with SMTP id ffacd0b85a97d-4eb856ac340mr10906194f8f.24.1797588250771;
        Fri, 18 Dec 2026 02:04:10 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm19799427f8f.53.2026.12.18.02.04.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:04:10 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	natasha.k@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH v1 1/1] arm64: dts: imx95-var-dart-sonata: Fix TPM reset GPIO polarity
Date: Fri, 18 Dec 2026 11:03:50 +0100
Message-ID: <20261218100350.1485761-1-stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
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

From: Stefano Radaelli <stefano.r@variscite.com>

The reset input of the ST33KTPM2XI2C TPM on the Sonata carrier
board is active low, but its reset GPIO is described as active high.

Since commit 95ae1ad34565 ("tpm: tis_i2c: Deassert optional reset line
before probing"), the TPM driver deasserts the reset line before
accessing the device. With the incorrect polarity, this drives the
reset line low, keeping the TPM in reset and causing probe to fail.

Mark the reset GPIO as active low to properly release the TPM
from reset.

Fixes: 7122bf640f67 ("arm64: dts: imx95-var-dart-sonata: add TPM reset GPIO")
Co-developed-by: Natalia Kovalenko <natasha.k@variscite.com>
Signed-off-by: Natalia Kovalenko <natasha.k@variscite.com>
Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
 arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts b/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
index ed3e2e1b995c..549f1e9b1c5c 100644
--- a/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
+++ b/arch/arm64/boot/dts/freescale/imx95-var-dart-sonata.dts
@@ -302,7 +302,7 @@ st33ktpm2xi2c: tpm@2e {
 		compatible = "st,st33ktpm2xi2c", "tcg,tpm-tis-i2c";
 		reg = <0x2e>;
 		label = "tpm";
-		reset-gpios = <&pca9534 0 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&pca9534 0 GPIO_ACTIVE_LOW>;
 	};
 };
 
-- 
2.47.3

