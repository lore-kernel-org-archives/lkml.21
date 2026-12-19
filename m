Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700220;
	b=m8lE1uuc2D9CwHKLicEyvubMgu9dTBfLkGvlY2reELA5bklPQNmQQK0DgN2WH2cpCrSk
	 ydrOZXzS/ehahtXpuJCG4zAinpEOQM/HOUuWPrl4Y6FhXqvEmSj0PnDZhq1yIxoP4gL+B
	 SLZtnwWaPgfX6+rk33V6LQDIAPfC0P5TNxFTCrpSlCygyHYD5BvFXGLztqcVxVcUPZU8a
	 Pinp8XoZQiPPuRDv5xgAwpg8kFJE4a6GAnwfcYhU/lwiv0o9P9DAVWm1Mt7zubVcvCjVE
	 MkmMwYcnb6cP1z0R1lmS8xA6qk4u8DA6VFHm656A1VLT/EGjhMbFGpULVSG9Vw0XcmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
	b=F+yor+JdzfFOp8Vukz+/SrZ5TvQDYnpsPSrMW4VE5qnmqGeaMlHmb+jmWB+RZlVgEdNb
	 nWNNsWIFy7o3bfF65sDjpGYP6oqrwpPUdptvCARpG3b7DiU3MkpCrGdIuLC2Ab6+KBtOc
	 RDkXcEy2tCi4jpq7+eE3WDZx19wPAzY11B89x3oVMqLUulJbwB6wjL4dm5kLV6kl+VagW
	 Wwks1+pVs0Cq/yjXWVv7C/9weBhnd1aII59a8xCteSD+mphlv1z4GjX/AyTk4sU1Q/P+1
	 j6dYENBGa52kAst11fyA2NxKj/T6xU6OKSz+u/29qg1smbhSUSUkMI9MM0lS636ML0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+Pmh9VQ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D15A606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 17:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D15A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n+Pmh9VQ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eeb3dfef6fso506323f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 09:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700219; x=1798305019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
        b=n+Pmh9VQ8d26Ts2nubyxcBa52BmLpcwXAERhUvzVnmncMHr/3vay+PKePI8Tjn58BH
         98eoz6OTQgQFVUnGLOVuQPGAKoM2m0Pd2l353GTYZqY/LyMUYCq7yYUxkPJNZaOX/XzV
         zpR4PWLyjUNLiOdRh9AuU+MKzGGtrJLghSlkX/ZDOTZoCuFkhME/r6GJUB3V4J4K83rh
         ZODBFJESxGWj7YHk/NvCOkzuvJ98fFI3fs1TCt2NZ9St/QKbKA/qoaGf8jE8s/+St+ti
         vrEfBbOA/R0XWeSxfpWseYvgpnYnnbydoR6Ig31iCLJiDOUzIuAZ3Wzsh55hZJQl0OKe
         tE9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700219; x=1798305019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4jb9XaUbxIKp3wzzVRVoTqfLe5I61a60bJBtzenjfDE=;
        b=kwzVecVZ+NVknyd0JnSVgTTL9ArTzgyrgr7qkcOqfLz1nr9cGK0LajMaeC1mMGsC6N
         sv3g/nzJKzUspPeLeARKryEGJYeEz4ovcHLLwwlEKHYxN0AgHpsa57fgDnGP3G8n7IJB
         GwOsoNWf6/h25S1X/zW92GIjfbYx2S04jTQO5JvO9TftW3HJlh+aUk/z8u/AhBytn3Hr
         tIC4X25l/tuYopeQ0XJDoUJTH9bX+YuVLjaMHNSe4UvdLa3JtaQDeV2yVwalBDX8T/ud
         s64K9q2kJjR7lkrAoiYFPXLnU7bnsNXO5OGAjwuhzfVxoO8FOiXq0Mf8i0kwv1lQcf9o
         iJzg==
X-Forwarded-Encrypted: i=1; AL+hErHfYCGCUi4+sessYZ7mgPTcdMrghgQu1PPN4LfnUCkME/0EiLereKHFk6KUTtfmIxM1olm8CKEg1h72E6Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrGjAz6D7AJvP7Wzx+Ilughl263TVFjYK5XSFqwJ9uEe38xiRB
	0shA0MmmqWFVlI/mmkc92js8mmiuQjgyWGO3migZ7BDXKicQTKNhqkoP
X-Gm-Gg: AZFdTZeJvuOsvlKI2j+NWlqQYtLLziwaMEd2UoZp4CwPwJsnoNxMff5JVL4R9oZhh7+
	Xhq0UP4DymtfAt3Xz04z/hcvwpmkEwtAOEgSsNlpPGoiCUCWMHX8LAYD0Ip9SzoqV/CRuDV+HPV
	raah4xXiDnnplMvRYIxCrt5lnVumeUAgexKmM72WeR6rPYWWHoJXSdR0yKh3HX7x3/epyTCjhiJ
	MkYvMUEcyqe/ih1y8uhDjsuWvjvSU6lpIVuCzusut/AjMBzpgg/DABFilz5APH/C7JRrB88uQzZ
	MYAVZah7HjiZz8VZoFVGfkmYeHNpZ+18OCMejf4Mg9EGnARcg3aiaClhMutwWfbZs8dBsXl+nq1
	P/Qe7rdZarOwfyIhW5pwO7HUFz9O3/ImpgW85yD9TocgpFrAyLOE1Y9luWzzijUrdMU4EeGZ7sa
	akJscqbD78yi0Qwg4ud5hFbcoWklPf9WBNKEyXZQwP1wNDQ3/agW2B+4hEMAm+3QD5mJPF2uQlo
	qa0urMAhUyJja3WN1qCui1bvqVinC0UyDiVIjs1A9LyoTZqPAmqRYha5ScW+pohy3euEc7PmtNL
	tPafIWeX7hhN2VJvaE+1muKyHYglPSenIIC+io0kLUWCWv8mSobzHGhEj08vgndra+nhZ5V7Uik
	ofNUJyYGXWiJR2PbLMg==
X-Received: by 2002:a05:6000:604:b0:4ec:a2b6:1211 with SMTP id ffacd0b85a97d-4eee32f1c1bmr3782166f8f.18.1797700218817;
        Sat, 19 Dec 2026 09:10:18 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:18 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/2] ARM: allwinner: t113s: Add CPU frequency scaling
Date: Sat, 19 Dec 2026 18:10:13 +0100
Message-ID: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The T113-S3 dtsi has CPU cooling maps but no OPP table, so cpufreq
does not run. This series adds the OPP table.

The first patch is new in v2. The D1 CCU driver has no notifiers for
the Cortex-A7 cpux clock: cpufreq would change PLL_CPUX while the
CPUs run from it. The patch moves cpux to PLL_PERI(1X) during the
change and waits for the PLL to lock again, as the T113 user manual
asks. The OPP table must not be applied without it.

Changes in v2:
- New patch "clk: sunxi-ng: d1: reparent CPUX during PLL changes".
  The Sashiko review of v1 found the missing notifiers.
- "ARM: dts: allwinner: t113s: Add CPU OPP table" is unchanged.

Both patches were tested together on a T113-S3 board at a fixed
0.9 V: 1 hour with the maximum frequency changed at random every
5 to 55 ms between the five OPPs (30020 changes), with md5sum and
gzip checksum loops on both cores. No errors.

Link to v1: https://lore.kernel.org/all/20261218194924.2943690-1-angelo.compagnucci@gmail.com/

Angelo Compagnucci (2):
  clk: sunxi-ng: d1: reparent CPUX during PLL changes
  ARM: dts: allwinner: t113s: Add CPU OPP table

 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 drivers/clk/sunxi-ng/ccu-sun20i-d1.c         | 23 +++++++++++-
 2 files changed, 59 insertions(+), 1 deletion(-)


base-commit: c9700803be8261f3f0bb59c6032936a4c54ac95e
-- 
2.53.0

