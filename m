Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779002;
	b=Ak02k/rpd8TN4qpY6UXqIqqy/NYa5+DddZc4oHf7yKwG2hbThuvrSEnyCqV31mjUb4So
	 tr4xM2/cTzi7Bxbd/O8PZDSqBVgkm3VUBX7AtehNETlZimm207dROf/OxkdZ3sfubDP39
	 hvtjiaqflKdVQPlyerLFNgVISEDEYdZvvVrOXFLkNLSpi1WUX7wf/j20VxXCGcUSSe27y
	 xW8ddFHEReehWaMR/apXsW+WVNSGLLxHzeuFA6MN9awD01DlO0RT6d4TDfDVSDvVp5Jjc
	 e/kQH5drTYuJ+efnoeDcQaLbp/OYGfzLA5s7PsQyp9vfoMrPvMh2UvAipnIEPmDpT1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JFVvYqglRMFaP/6WSl+H1fL/wvBfiTwArMpuZQRsL9w=;
	b=SB2UVfIaBDLa55L0Ax1aVNO27GEGax6q7p1EAPhRLM1wXKIGWIQ+7ikc6hixDR+9sylP
	 VCZthwhSkSSvcQYbgnwIfE5OnBaBU4QdMuGDJYCXfgyWvo1msXEyHK8NhCU7CHqm7kVOR
	 wJtuEzOeDKDGiqusJiHIp1x170cjxhRiFrTyrGkpBfLuV8Xp0Tyr4n2fEj2MIyzsOSyiO
	 98AkGiaGWyhuR44KzD2tKtagFwilJutb/mPeDgF2eONRoIIzT1x7ld+uha2dRUen01E62
	 ECXlPrJ+4f9qpauThXj5gmbcAj3zuFNKvG0pNoGqGKbX2YAsQeZyU8Jpc4bxupvnCbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4nCee7k;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FC6606A332
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49FC6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4nCee7k
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f17ac6b797so2444657e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797779000; x=1798383800; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFVvYqglRMFaP/6WSl+H1fL/wvBfiTwArMpuZQRsL9w=;
        b=J4nCee7kmVhkH1+ZoLCHUiHwnJC96KRWoS47ds+tjQBOIxSM8vsmbZjnK68AZuxgt3
         jfWv/ORUAQOpkzyj8nv8LswmpRT965QtLv/QQXWu64Ne7a0mK3vRNw0+YQx+2XIZotPc
         T9m9bZKdna9leJbrGMDPeeLgYbMYjufBdVkdsBw6Obdq7Epka8CprmMNBzkeJ7Xox6bu
         J4p3EqjHISUAjigdsJaerwGI4ntkc+LlMeBXaXKb8/mI0pQGq1boYuTB8P36jZi/D8FL
         XZsCBTDcmo7n0/t074W60foZcibNh0nzcsZrHlEEDN6/fDCM4uf21O1hDR7FLyvAjsVA
         KpsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797779000; x=1798383800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFVvYqglRMFaP/6WSl+H1fL/wvBfiTwArMpuZQRsL9w=;
        b=akM+ljH4VidTk+kKn5o4BZu+ug/tGHLuGj2DFGVdFb+sCsJoaZka8ivzsRFza0iknU
         Vto+cV8Nl645ZY884OFqjJTo2em0Z245Qz2f3xp7XGt5RjBtfIAgsBgv+m+fswRVe6A6
         pSLrtOoTwaxNZFWdLaB+ghahlZmbycLWRdMeK6W6Tx4wi9wwDin3suvIWMpMbpEcrTVP
         pYR7y6bP+MRwJDHSRkiugeVAoX/4qUexIJqnVA53R+t2SB/Q+aiKtTp0y3bCrOHTXcDF
         58fYyQl9HQkaETkPouCVy707OVNfUvo6XdTiKqhyzcWa2zBL1/+yIQ0bux0wd3hIJMRu
         AtoQ==
X-Forwarded-Encrypted: i=1; AL+hErEomp3MLYet8wHRKax3Ohpa8HrNIAPn3Ie72wZvFntmt2UawsBHRyRYUQ16ccM+U6oLBA3NPuqN8Q/fhFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE90q/wqwom2wR9QHuBtgbB+mr3k1nvqKdMwVD9muo69eysmO9O
	D1EZXfaLCmpJlIJ+X9UrL1Z8A9aejsmtY6p9ZdHSiv6uudAcv5TT0dBV
X-Gm-Gg: AZFdTZdek3vsX4YQ/nYgxJ9Y9vmfWNz0qF+6Yn7Duf2aF/fXJlSIvtTRvgh7PlOLat2
	JuR1oNlMUokh1HBANN/Z0lz/AzUYlKo3JaGH2EQ/fwSvuwpevDltW0VYKhPe2WQDHey387khA/J
	uHVyHqVf3M6/RIZVAvnB2mxA+nSQkmrDV0Q9GBw0VfqF5/3ESteiSjwAGpkAcARdDywJqL/wtQm
	dCWhPE/Mr04y/lprGUiNAVdKQmwAQonJQ/ykJ474KlhVtVm9d90rsy7abpoWz59QlTsW12JJ7Py
	9vTDPxls05SstYkYZsPdkEX3Gbi9Ld4YGIWoY53qWoRFPLlCU9eUqwbVPWJtOn+Hcb6o2spDnIs
	Vgb9Hl08VhNZ9l0XJDq6dJzvu60++NINGeCphEwPWLTwe5xNRKpmXTwE0iK1edWgRi4NOkDrdiK
	FOSB1+Vpa5EEeWtTSPRVinIcUYTGKQiQIQU8/Sys8gc6EuaD18KUVx7o64dQTL/G5xFAt4jtCL5
	EIZjTZEbJhi4Nl/PtSFBZphNescs7f8YhMWqYUF6LtCftL/jNHCMPbIw370WV5J9aju88vOkaX2
	/rzG/VbHI7jdTcnxXNB0nBc32MZRaHsI9bV1U12Vu8vNHjvBLHnO6r0nZXpXA8P7As0PeAg6bdn
	GZzQMFsJ8mUwL7VR2reSaF6u0jPsCC2ZZARN5XY/W2zds8nDz+rU5eUnJlcGKDbehRXd82ny6wY
	5HXOvnbDmWhqpT8L2wCi2OEw==
X-Received: by 2002:a05:6122:7c7:b0:5f0:433b:6ee4 with SMTP id 71dfb90a1353d-5f1d89bf104mr1422211e0c.12.1797779000183;
        Sun, 20 Dec 2026 07:03:20 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:19 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 6/6] ARM: imx: tzic: return -ENOMEM if of_iomap() fails
Date: Sun, 20 Dec 2026 15:01:10 +0000
Message-ID: <20261220150110.17055-7-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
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

In tzic_init_dt(), if of_iomap() fails and returns NULL,
WARN_ON(!tzic_base) only logs a warning and execution continues directly
into imx_readl(tzic_base + TZIC_INTCNTL), causing a NULL pointer
dereference.

Return -ENOMEM if of_iomap() fails. Because of_irq_init() treats a
non-zero return as non-fatal and imx5_cpu_do_idle() calls
tzic_enable_wake() unconditionally, also return -ENODEV in
tzic_enable_wake() if tzic_base is NULL.

Fixes: fffa051281f7 ("ARM: imx5: tzic_init_irq() can directly be .init_irq hook")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.
- Return -ENODEV in tzic_enable_wake() when tzic_base is NULL (Sashiko review).

 arch/arm/mach-imx/tzic.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/tzic.c b/arch/arm/mach-imx/tzic.c
index 50a5668e6..000000000 100644
--- a/arch/arm/mach-imx/tzic.c
+++ b/arch/arm/mach-imx/tzic.c
@@ -152,7 +152,8 @@ static int __init tzic_init_dt(struct device_node *np, struct device_node *p)
 	int i;
 
 	tzic_base = of_iomap(np, 0);
-	WARN_ON(!tzic_base);
+	if (WARN_ON(!tzic_base))
+		return -ENOMEM;
 
 	/* put the TZIC into the reset value with
 	 * all interrupts disabled
@@ -209,6 +210,9 @@ int tzic_enable_wake(void)
 {
 	unsigned int i;
 
+	if (!tzic_base)
+		return -ENODEV;
+
 	imx_writel(1, tzic_base + TZIC_DSMINT);
 	if (unlikely(imx_readl(tzic_base + TZIC_DSMINT) == 0))
 		return -EAGAIN;
-- 
2.43.0
