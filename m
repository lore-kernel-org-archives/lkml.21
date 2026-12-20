Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777590;
	b=NyDawHWeXfZ+Pvm1USM05ZFV1ol1hiZDonsvqAIroCdIlQetsoKrg6mNyZCg0XqvEy1W
	 xjTrkfsqK7REOkmagIzsokx5m1fYJH/5l7MRl5NDjzjGZBOiz12wkRemvahMyESmn6dk6
	 l00AZALl69v29NvKcn0IUtxn/ANhXsNUxnfpFRpP2KfapsAKsbFWO4nDZBSk/fr4Ay7Uz
	 jxdiPBm+iJ8PZyzJNcB9fWpNVdJ16Br35ZMLjK2SSlpiXJ5IJS3v15+U9e4htQtSVy4Eu
	 Kcgrt68oXluarRJ8mX9NPcGcIVAhr4ca5XhP+xUTqAL5w9qwJ6MCKL8bpN4/fMAnfCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i3YbjqpOi5mL7VzKiouQvy/0YrXNuOMN1wZii/buccQ=;
	b=XszGiPFgMZbezGlPBmBZ7yEyt3iPr5JX+AG/RFgo1OA6Rjt/4aAEvrW3iugGzsDRFzZm
	 Zi7isF1ZaWjxH2UwYvhSPVaCE9Z774FlfmVYSAhh72Gs8MkeXDNCaMU/AYdQytPa0XGG2
	 +wvnU1hpMs3fqHj7Q35cxkt3sySPUZdZ3Dh0cs/wr+Y7inqjkiZB6CYevsATNJ0SeHMHb
	 HFfVFjuVPUOC1zO4omPZ57b1iUeRNWQYC/erEQzYCxLfjZNRWY0IqicePYCPejCfcBaY4
	 OvB86OcmtaZVLdLJ1JN2Qq55aI1izosR8YnRRWf2iuoigUPndZVMb2cPSp3/1ci9YPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftGL9JLQ;
	arc=none smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DE38606A335
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DE38606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftGL9JLQ
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f1c5dd24fcso978527e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777589; x=1798382389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3YbjqpOi5mL7VzKiouQvy/0YrXNuOMN1wZii/buccQ=;
        b=ftGL9JLQOROy70txw9Ep4B5CwnsbUEoOTErl6LvERKaF2X9oCll4S9X9OcPeeb8aCE
         DttPvicYUcvie9ZUbmxA9HrqMaio2cZFk/ThgsGgMtb00Pd6eJtc/uxDXCBaPXFmsxZ1
         jU8ZbVSTNEvY362NW93m1+6gnRf6ctNdemWsdJoPQptw5/UQgOtdcSFSmR70EaoWP2Cg
         xtWdgrj45pj074GAAvzw4vR+BLX/0PujJ2ihhorFwDdWSMQvjxnYgOj2O67cNGD39kh6
         WRRpG+kOshHoyt1exTAywARXd9fLLc5nSrhPhI2guZha+4H76kt/0tndIhW1xsVy1XlB
         QWHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777589; x=1798382389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3YbjqpOi5mL7VzKiouQvy/0YrXNuOMN1wZii/buccQ=;
        b=VXKXi5dflCK2J+F+kLTYLrS9ko5F9pbnM/8q+2LsZflulnzF7eziOevZgBPQH52ok8
         I4fF/UO2E4zl4Y4T6vnRJakRhhc+ZaASSt7u3JNAlaOOmbLkQNHcr2AS4jl0srOLYgKz
         NGFEY9o9LH0X3MeW8NBgPP+RWdsjeH61cZeh+dishg+7dQY+bn76Z1ikC/i57k6wEERS
         he9QXIAUXgLzcd4IjXFV9SXgkRHG4+ctAWM+HcjaxlFbidSjQ67M8BY5TGOgq8FJefbY
         TvNcgV287ise8ucYp/ubDEdUZ/+Y9gH+XH5xDNxe6IZHIF+ezYYrk9UIdl8/EHD0YTwm
         Aupw==
X-Forwarded-Encrypted: i=1; AL+hErHdHbOcCk2PYgVnYb9psQngjHzEMQA6sA2iYEQgNTSbxIz4jOEX0z1PxIXcGbVF9JZEbkf2iCDafyhyxjE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZeMQcO9udiCwIkuGKNxQ27sZIrTriV71VxvyPbxKF5sIFJHQY
	GkDLRWWDd7pGF4yKFG+A38dwDmOgRlJfl5+1D1FncReyKKhPsv7pKuq5
X-Gm-Gg: AZFdTZdl3Bz2Uu0f3aag0QrKJVqPDVQCaY3ujniWX02eMXtUtwkGT3Z4tpBeLR9V3Vf
	LtOvCxeDV/5kSeNWeNi3mUyd2iPX7gLHQU2SRgDvt1gjHKIhpPloKNXsUOSnr1knuD22KwGgyAy
	Xl1BwQi6AT/JPb5qQnNY6DsntyIrJGszKm7wM+rl38CkCC81p+MfsAevrzYcalfxqHaAX5iWsrh
	xYYRzUDXXvGyw3ueGHX07jS31+Ftzc/e7liq+FqcDDWQRq7+OivI4Y86TTqF0YhnUchfopVMBcV
	0LePQ5xxKRNxh3Y7NrSTy3ewYQ+QhuXHpEYn00uOVfM7PgFIcSdsMZncUB/nCzPAuSmghk0bqDm
	fvVN0aa5HAizKkBea9ku0Jeep83UXvpKeDfrtJfT1xQrVTt8wLd82E0nh6+Ss2hqkncBmPS74lZ
	ft6DsOzEFXTYPQivH81outeziSd3x0W93s2I7Xk0aSHGGBX5neklGAVxCRSUYVCJdZPj9hr1//5
	an47O8xB+D1ISC5ECCPbG1WtUJi9g60rKdQmhR2FOYQvwPRhkkvqSWtgZ8h5OXDRIJIN9ChHl9R
	q6XND46IgQnPap792ooewOmfuzjSFg4Lbrez3+VdKXVdDRotl3yLtbEUy9WUAqltmjuGcsPetaL
	iKnPMUhtzC5AehMxWco1ZRoBEy/rFhfGMj0mECubYpUPP9P79LpeDDJfExr6/F3fJ0YaJ8GNvxB
	ugGtxLP7yYfYyeDm7a6roZ/w==
X-Received: by 2002:a05:6122:614a:b0:5f1:c7c3:2081 with SMTP id 71dfb90a1353d-5f1d879920emr1171121e0c.0.1797777588849;
        Sun, 20 Dec 2026 06:39:48 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:48 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 1/6] ARM: imx: pm-imx6: check __arm_ioremap_exec() return value
Date: Sun, 20 Dec 2026 14:39:21 +0000
Message-ID: <20261220143926.15706-2-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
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

In imx6q_suspend_init(), __arm_ioremap_exec() can fail and return NULL,
but its return value is not checked before memset(suspend_ocram_base, ...)
is called, leading to a NULL pointer dereference.

Check for a NULL return value, free the allocated OCRAM pool buffer,
set ret to -ENOMEM, and jump to put_device to release the device and
device-tree node references.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/pm-imx6.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm/mach-imx/pm-imx6.c b/arch/arm/mach-imx/pm-imx6.c
index 3c73e2cdb..affb8469a 100644
--- a/arch/arm/mach-imx/pm-imx6.c
+++ b/arch/arm/mach-imx/pm-imx6.c
@@ -523,6 +523,12 @@ static int __init imx6q_suspend_init(const struct imx6_pm_socdata *socdata)
 
 	suspend_ocram_base = __arm_ioremap_exec(ocram_pbase,
 		MX6Q_SUSPEND_OCRAM_SIZE, false);
+	if (!suspend_ocram_base) {
+		pr_warn("%s: __arm_ioremap_exec failed!\n", __func__);
+		gen_pool_free(ocram_pool, ocram_base, MX6Q_SUSPEND_OCRAM_SIZE);
+		ret = -ENOMEM;
+		goto put_device;
+	}
 
 	memset(suspend_ocram_base, 0, sizeof(*pm_info));
 	pm_info = suspend_ocram_base;
-- 
2.43.0

