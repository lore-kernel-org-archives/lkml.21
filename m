Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798457321;
	b=H0FIcFT0hbccXiI65GaOUVr24gxPq2nrxgUk7LuusONhqqD1QDXW1oi5mQXKsDObKBs+
	 EpX4E5cO47zxtJUXTv4MXYpGyn8od2lAwkP1wVvRS51scq7VquSNt7rxq1Fn1WwtP/Bgl
	 JfQRU01bPz2rO5xMFpGPr4PhWHaIMlMrXnCSxgc+Re85K0Da+Cj+k2AuUFZKMlY//U0YZ
	 4ew2jpUxZ3c5Fzduy0R43KJVvEFHWeYAvBOfaIWFWPOZLIxI06pVtzwabbWmYH+hbKT0m
	 H2ktcYwZ/wwaa0q1m0Ed9+xttedQ8Ix1Hix3SVegJaqVUgqayCTkdIVuu0l/1ESQkgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798457321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NHJdWR3og8FOHF5bxVCC8lgt9MsdDbAyEVCP/Nincq8=;
	b=Cq6g0uMbNx3lhf2AF97Th3WTR8kMKJF+qpLwoYz6DUj21qynk2rDQKSlwZQrYtGH+NCe
	 gmEaQDlZ4NUxXQhqXm07YL7HN6MZkYKvnB1HE+ewk//w08PL3tWZNxFOly7J9WxxxJOzn
	 tW5PJK4ek6RKuXgafUoSH/tKgkCjss31Qx7O7gr7Pq5w7BQqydOiT0vUhHSPqE7Bg80Jg
	 97a4Zm2PKKXBhAlKdN3U72tcJWtVGchLlkh3Ma9GDwRKSXrzG68d4uI67Nr7ITYVp/O/k
	 yZWsLy7FKO06Zh6SAmTqv6VP34OcE5mq9Ko2eJIIIx1ApObhSUCV+ZH073slt8/unjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5ZXXFfX;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E54606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 11:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24E54606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5ZXXFfX
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2934001f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 03:28:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798457319; x=1799062119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHJdWR3og8FOHF5bxVCC8lgt9MsdDbAyEVCP/Nincq8=;
        b=l5ZXXFfX2eBnhTgOS5jEa9U1LJ9iOGC+7kDDQ6xvUIxkhM4+uB5x4oqD5pMtyFmO4J
         pL/HXPm/JTR0FK9EltnRJN4sSDIxj2Al37kPXtDuNHJRhpNw0IgrUiLk2nDJSscHuXZ1
         +s6ZNdX5JKH53Y4dd2SUdr5pTIdCDfpbZVTQdXzLNB/wCec5qYRoUd3STZWS7xTMKQyk
         Pr8kA+R7eMJ46l8mc8USNhcqtnQGMjAA/bJT4IpYALSs4d8lvIZdkQ7i7DRD6u1l3Mk/
         O5imfd6xhKrvLBPgi9T8xiLz6eBAvAP0B8v3R2M1bO/kYpS+XwQJW9YzVCJTKyK+BI2C
         Tikw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798457319; x=1799062119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHJdWR3og8FOHF5bxVCC8lgt9MsdDbAyEVCP/Nincq8=;
        b=owHI7lhMaSrWeMkFOdNWcFqbRhhJThQQDfza60cOOhLZftDdF0JucOVcxCIBsEha9b
         WDdH8fc+Gr1HNNVYWYEfXYJUxZ+JYPlyITCeRTiKrfm93QBhKaExzuq1chB6iyngVsoJ
         W84R2Mv5WMA6EJzQJ7iiey+XkC/fixVuLqiPJtwdy/SkqQQYXpUznw7rDlUNN+KnvDLq
         F+eixKWzg3lbNWT0a/L/F89ok/gOLz1YCGF50I3a5YhctYsavcHyRZHdxH1WsqHQ3YA6
         E7UCmLyM8h667AI9zYZ0CwwEZt/ILlwsDy0IzraZUObVCB/+V6IaD8x0AyrJCg+ykYkH
         hGYg==
X-Forwarded-Encrypted: i=1; AL+hErFbsFG5r0O3txsxjb4IrKaDeX6/31DwLJyodNKRYDfAJX56c2A6mgzEhbxNAaPG+uA+TyrUBQ6dlLenlsg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvpgstY6je7Fb24T31dP9WDKdrfgu40yUZYTmgxcaxvWuTnzt8
	6UGYo2egen1GjZmPMpavuPUmVmWkOLAOp2GkyqprgMtrrvRc3ou/V5gP
X-Gm-Gg: AZFdTZf/Yu1/Bnnk7t3LrIFYbKAERBD0WGYtdiYeCSG/ycwOEny02OQg2tjZ4UcfwYS
	WbxDaHV+uhyAiSanHFZUqE3CylgsHAKZlFruVFSF44ZjaSM87eRlLYoUqdjVI/vYa4baw53L9pw
	0YFWpxw0KRo4mbTf+f5KHV9IiAJmB5gShks7+OfbpBxQcQBXIvWEVssmIeepOgXTLnYB0XAJurM
	C3qL8TsR0lsxns+CNreSEYGJ8kCI5wl8TD/ce5MPTJDWzxpMzE3K4tskejaWYCsvCW6qq8nVkDN
	gkkaSgBr/eVyPCKJVA6qg7HAkDVbffgTxnW6qCbUpHH3KAh9hYwr8QeGObpv664CfABZ8KLlB11
	evvG4ul0NdnZJBxU3VOROsW4Kd43lbIfzyEumbJZOOhe/fH19jbQn2fAKmtazy1Afx4pQ3JpT2u
	9fln+sypfztUaPI9CztqtIIVebOYNzq0PDOR4sBXYFgfFAXEYRkkx9LZG7zXR0dGhY9tEokyBFy
	X1U3cDeHO7PWTNMa0E9KDPUoEIi4JKif+Wz0Fk0iX53RZ05rEbDuEDghauMfGzAQ5YHmbrpLRJ5
	9ZoXvDBV2RxrkzfR1Z+FAiKsB0D45IIgNIFutexjOxxAzryNPoT0OJrXM6PLe31oSitx5V8N8Jq
	lxGsr+G6aDUpvPgxs7Mnktq4NfBw66hWalRa6nZ0qbjsqsAHjPA3r9midJy94Wu/w78z9yWJSwY
	8=
X-Received: by 2002:a05:6000:41de:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4effbcc015cmr34157002f8f.15.1798457319364;
        Mon, 28 Dec 2026 03:28:39 -0800 (PST)
Received: from DESKTOP-C7CH80I.localdomain ([154.121.26.239])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm37685333f8f.32.2026.12.28.03.28.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 03:28:39 -0800 (PST)
From: Mohammed Benachir <hacenbm144@gmail.com>
To: youngmin.nam@samsung.com,
	krzk@kernel.org,
	s.nawrocki@samsung.com,
	alim.akhtar@samsung.com,
	linus.walleij@linaro.org,
	peter.griffin@linaro.org,
	semen.protsenko@linaro.org,
	ivo.ivanov.ivanov1@gmail.com
Cc: linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/5] pinctrl: samsung: fix incorrect pin-bank entries on Exynos2200/7885/8890/8895
Date: Mon, 28 Dec 2026 11:24:58 +0000
Message-ID: <20261228112458.589-1-hacenbm144@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20251202093613.852109-3-youngmin.nam@samsung.com>
References: <20251202093613.852109-3-youngmin.nam@samsung.com>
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

Hi Youngmin,

On Tue, 2 Dec 2025 at 18:36, Youngmin Nam wrote:
> Exynos2200
> - gpq0/1/2 were using EXYNOS_PIN_BANK_EINTN(), which implies a
>   'bank_type_off' layout (.fld_width = {4,1,2,2,2,2}).
> - Per the SoC TRM these banks must use the 'alive' layout
>   (.fld_width = {4,1,4,4}).

I tested the Exynos2200 part of this patch on a Galaxy S22 Ultra
(SM-S908B, b0s): patches 1/5 and 2/5 on a 6.17 kernel with my
own drivers and two SELinux fixes. The Exynos8890 hunks do not apply there
because 6.17 does not have that SoC, I left them out.

The patch is right, gpq0/1/2 have 4-bit pull and drive fields. Registers
of the alive controller (0x15850000):

         PUD      DRV
  gpq0   0x3330   0x00
  gpq1   0x0011   0x44
  gpq2   0x0011   0x00

gpq0 was set by my Bluetooth driver (pull-up on pins 1 to 3). gpq1 and
gpq2 have two pins each and I know of nothing in my kernel that sets them,
so these should be the values left by the bootloader.

"pins" in debugfs, the lines that differ:

            before            after
  gpq0-1    PUD 0  DRV 0      PUD 3  DRV 0
  gpq0-3    PUD 0  DRV 0      PUD 3  DRV 0
  gpq1-0    PUD 1  DRV 0      PUD 1  DRV 4
  gpq1-1    PUD 0  DRV 1      PUD 1  DRV 4
  gpq2-1    PUD 0  DRV 0      PUD 1  DRV 0

With the patch I also let the driver write the same pull values again
through pin_config_set() for all 8 pins, and the registers did not change.
gpq0 is the UART of the Bluetooth chip (uart1_bus in
exynos2200-pinctrl.dtsi, all four pins with pull-up). From the code, the
old table would write 0xff there instead of 0x3333.

The phone boots Android with this kernel. Music and a phone call over
Bluetooth work. They also worked before, because my Bluetooth driver sets
these pins itself.

Not tested: patch 3/5 (FLTCON) and system suspend.

Tested-by: Mohammed Benachir <hacenbm144@gmail.com> # Exynos2200

I used an AI assistant (Claude) for the test modules and this mail.

Regards,
Mohammed
