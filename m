Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797781151;
	b=FMLtblB7j3tlSjuhAtv9ncgK36URl9cImBFIcNoJ+oD12RwNoCHkdKVMViIDMMHR/rmp
	 3u3BPLlCMc86FHNcmFrqG81+QuYaAOigdKuQDT6pOGzwvEFKfb9AVjrdcqM5Nr/XKzm2M
	 FX1/BrnG18ZOAnWVt0CsDYOaDDoL3bVNdPpy09DbVirig3ZoJeAVh4CUuYSS1xooQ6vdr
	 HHiztMu3+5mzFY1NwuZDYo1jhMHdQQLYNItRIWSZAxy9tW12ZH0nCDzEI1d7WvaF1JEkz
	 D1YACM9BTdedJD+NiDtknYHOr0NxDbqtveGY9OYB7/z5iJTWjKdOxHEEDb3EK72POJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797781151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6InIbmVXusfaqpURccLznwhva09wOEGNNWrtW1Fi9gY=;
	b=G7o3B6JvNZQw/bqHKgIrkyQRwIRwJs0N24njE+kRTat2nCivJAMXrc4Ycn1GcH0KGRcV
	 sy3L1g+/Sn+f56u6dYVFFXiMYVYt4Bt1fgWAE0VaDZ294WOjqonpISJ5wg/FG0An9DKFF
	 J8ujr4B5D+h8iSLAJxe6tzeoS2T2gSBDJhqwLw4fcd6Rug02Js9UWm7oDtSceTzFsznQ7
	 yAYYKh/rsdM18BCLWqA/4z8hL3mSrzeRkYCuvzeF9bMQHvnGv/1rvUzQmEpOWOjAm5uuZ
	 4SpGdjfXa+mIVXVHvxGh5J6K9p3ezdq6KqE11AVb7bXkLPIwcGQrNysmXmaPMKhsEZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHjPc3aR;
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030C0606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 030C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NHjPc3aR
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5f1cbd04987so629572e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797781150; x=1798385950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6InIbmVXusfaqpURccLznwhva09wOEGNNWrtW1Fi9gY=;
        b=NHjPc3aR+HSp6cGeAjvupYwtdN10TGTI9OmTzYd+/ugGnY6tBQXYzrWR3thYAF6e3/
         5DXWYAeW07N030ueBkAQtMBlLmQDjSj+XHLKRC0bWxmArBMi9XexidTG44wjOOvCUkpn
         yYrq5n8jfO8HSYRBJ7xf9mM834sfqG48GGqjgMCC4NmUMy7Ap4/VKPKlelK9SsIfrj5f
         073F7tsTW68wzt1IYVjRlw70uAIB8wkcVabg791HNcyUcLbFdHYD4wOIMkVWDvk/j68u
         gmU+Q8fGmf7A8P/Lm4I5grJTwyKM88k/71weWsKJj+nsZszzFYRHIw6qkcMdmGlfeVx5
         0hrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797781150; x=1798385950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6InIbmVXusfaqpURccLznwhva09wOEGNNWrtW1Fi9gY=;
        b=V4/jTvnyDxJgbxi6QjWecdMM+tSpVJ8HjZvLf5tMBQUjtUq8c+QI/u36vf5iIzRbbH
         es1o/zjsBM53E4CAe0z9GxEysP+9V9+yzPm2JryB4nGjudu4crutW17CkSZiaT/q6sJ9
         VIDHfvDD15UJEy3N0qMzBuUAMgTruINXAmkeVYTtFGkcCw+NVHBLkt/u0yc7EFSP0Ndy
         EYD7RHOiQ0R6Tgnye87v2/MFvn5rpJiv2V0PbZoUopi9JpSi/1Pm+OffaFCXfJf8Hxgj
         jTFJcKw7g2W29JWtYzxHdwUv9xeC52Dz4uYAAKuAXFRMWo34xubiXL7TKGIez7pmkKyL
         QduQ==
X-Gm-Message-State: AB4q+uE2fbTtR0RrHf1Ff3TUkDVIgrqPRGrhm6z0skoEnTWCQ71+DuRr
	nfRBmJp/T0LHIBvaGIT5/GaP6XNkY0Gcx3BZppnAiECzCCJOSBDjUjXCGLFaDkK+FRg=
X-Gm-Gg: AZFdTZcC1Cvh/PfEnbKndMudm6pkaVOWGm54MkbS7MNfuP2+C0bf3e6BA1iI4HfZJy9
	xosjAlsMv3Ryw+f0BteeKfl5OwKAi3Kf83NdIkgjRBKsgWD7hKcdvMHj2kGRGE72y/6JaSji8Ql
	VtzNR4ZAvp4LN5VxN9DjCKq0Ax8aF6OfM+1/xX5613glD522IiSWmAlaKayZ7VPzenxHqOdjsYx
	fAo+hDZM1gf5ZqoNgvBLS7JwOdUk4cysAUOgIqZu5Sw8CWtR/zpv1L9OGz77IvoIwwfBnot/DlS
	+wTt1LSp7Np3xJ6G170kCtPqBWDSrn/Bl/leIudy+vbgsU9ST7iT/qlYIvTkafAyDA7VU3mIIRe
	/BerrVBSMtu7xoCUN6NV/od8XthGtCXolwFNXmzhEQ4mULt4AjFasPgaL1KK18qU+R6xZ757v1B
	LkKcy33EaT37rB4UjsFYb7yMUBFlDndKUqs+Ch/HmDHnE+YENHk+CNV1p3g3yUidAzq2aa4joBc
	g3PhnLN0VS80LiqlVQBTjs5KDdzm0uTGTWWXziEvFADq4FbVEX8E9iIeyTzP6xeaCCHo5rKswnD
	PL4NatIB8CquiecH6Y/pTUQL6mK6UU4a56JO6wgC4bdDyYgNdFT0zMkP+16KAP5XXPq8KyZBhQw
	BI2OszGDkg/e1q4PS/zraudsKmhiJwY9IjJkg3VTY3Eu8zKi+b8cOaSM4zH1GwwiH31j0OvFYRC
	Uii0SjKGC5QSGzNH2UaXUlVFnlykG8wULKv7OR11EraKE=
X-Received: by 2002:a05:6122:3127:b0:5f1:ba8b:f4ec with SMTP id 71dfb90a1353d-5f1d89592e0mr1203614e0c.5.1797781149950;
        Sun, 20 Dec 2026 07:39:09 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9014eb3sm1179612e0c.6.2026.12.20.07.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:39:09 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Russell King <linux@armlinux.org.uk>
Cc: linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-renesas-soc@vger.kernel.org
Subject: [PATCH 2/2] ARM: shmobile: sh73a0: check ioremap() return values in smp_prepare_cpus
Date: Sun, 20 Dec 2026 15:38:54 +0000
Message-ID: <20261220153856.26124-2-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220153856.26124-1-davemadmaxxx@gmail.com>
References: <20261220153856.26124-1-davemadmaxxx@gmail.com>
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

In sh73a0_smp_prepare_cpus(), neither ioremap(AP_BASE, ...) nor
ioremap(SYSC_BASE, ...) is checked for NULL before writel() accesses
both mappings.

Check both return values, unmap ap if the second mapping fails, release
the requested boot memory region, and return early on failure.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-shmobile/smp-sh73a0.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/mach-shmobile/smp-sh73a0.c b/arch/arm/mach-shmobile/smp-sh73a0.c
index 9196b37ea..ee479f1a2 100644
--- a/arch/arm/mach-shmobile/smp-sh73a0.c
+++ b/arch/arm/mach-shmobile/smp-sh73a0.c
@@ -53,7 +53,16 @@ static void __init sh73a0_smp_prepare_cpus(unsigned int max_cpus)
 
 	/* Map the reset vector (in headsmp.S) */
 	ap = ioremap(AP_BASE, PAGE_SIZE);
+	if (WARN_ON(!ap)) {
+		release_mem_region(0, SZ_4K);
+		return;
+	}
 	sysc = ioremap(SYSC_BASE, PAGE_SIZE);
+	if (WARN_ON(!sysc)) {
+		iounmap(ap);
+		release_mem_region(0, SZ_4K);
+		return;
+	}
 	writel(0, ap + APARMBAREA);      /* 4k */
 	writel(__pa(shmobile_boot_vector), sysc + SBAR);
 	iounmap(sysc);
-- 
2.43.0

