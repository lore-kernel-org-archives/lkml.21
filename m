Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797176659;
	b=NstMJ2ESjNkLRvIfmOPHOoEzDrMW1tfYUg3qQrBUseJDecAHG6/QGqAQ9KvYyhsKE4ij
	 xFdrZDc3ACsnQCr8k4fvySuDzkfMArOiM0u1WvC15LkY6UBMgPEnRU8D1dNsqNh/p7qQy
	 PyII+O/ufWbxlQ6pqbj9pkgMWXiptycS7YxNmDp9llVKsSWc739sIPNVHav5KT4BSy5Av
	 PG5OdpgidmTUVHV9Ez2Wl3LMQlllMxbvyFv3gsMcDaidH+a5qu913RiLsyEb8tzr063G6
	 YTPBvjSODGcrc3+B28bnlEwUPbhvyF5e2iJPtJjA12D1pQVLM64KcQsLWvhrdp5IcWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797176659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SneuVcp+s9MOJ6RATfH7LN9e5jHlwjubCQe3c9VDTtY=;
	b=cy1HjEoR/jafJhPI0HKgWiqxhSS/NQm9rwdrVtUsfyYhgBic1gRfvnwdXeThh4tGZkiY
	 vWyNBdrbwkFmf49Opkrt9NSBPPkxvO6wOjslHFIuAtsnEyEYRQLf93pAgnescqL9DMdXL
	 HNyyFSLlrpaGCoL35i+mTN1TAkkEHWllpC5V8iDqVUNitRJVAuICnm3uu6j0ZA+jXuzSj
	 PeWdsGttP+QbYmzR76KIV6S9iglaTkEICjAxldNhJfseI3KWu2Bm+j/WYmgeeNKibMK0M
	 TmsAcXMf9FuOHywBxxCqIk7yegqJ48vihLDXVHOn8200lDNRlVpC7TmlzU8aayDjTIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtl0Tzju;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E937606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:44:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E937606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtl0Tzju
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so356855b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:44:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797176658; x=1797781458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SneuVcp+s9MOJ6RATfH7LN9e5jHlwjubCQe3c9VDTtY=;
        b=jtl0Tzjuskcz1NPP54dbOt9nmZakxRNEy5bH3IMTkJwv6hWHa7TbBxLu439iNiVVNr
         a5ABASgIeICBzbMUGSryxbaVbbtLzN32iHoZKy2vKM/ByCIaHEwhhAynGukjlGB/q7WU
         xTlqU3gYTJfOv3EGvozPb89g699Og+askQ7uCGNeuDGiBQ9LreTg1rwruwT+ITtN5bjh
         PODa7ctFu+wcXcV1IkGV8KePILuYKT51rfKcLJJi4274xg+AsloQcYbHx+fyuRx0qNse
         OwkUz9WDZ44a/ykYeyJuHLcDCro8RNeJBiA9H0ANU/leyjKYMnRzDL3WVYv747bQSUrR
         7b/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797176658; x=1797781458;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SneuVcp+s9MOJ6RATfH7LN9e5jHlwjubCQe3c9VDTtY=;
        b=eySupEWOxUomNsgZ+3N1wiaLuFyOK3S9cWPNavnWwlMTxAVvsjIt7GrFmxATNVpoXf
         Qif2xGr+kFAkpQ6FCOCaZ7KT9Q5Woc/ZhbmV3yKLC9vg1pmWiy1+U3Y5TH3xAWyXKUKM
         pbMyYLeuCmy4hfpJzlnuop60CEWhDrE6KW7rEhfTTyn4hSWNM4J6ILS1z9/M5pi4+5qk
         M94SgfYDP3RRLSGpOCnbiXJ2JGH5lYSoJKYmivFFQxerqRIDAoqTE1QtEgCc2YP9p7PX
         e/uUoCLcTvHc9hTUM7FzFhislQcLwZFabkTX6ooMpW+TysRgMUCcPrQE57k3zed5ohLF
         JaEA==
X-Forwarded-Encrypted: i=1; AL+hErGbzN9CAD/hd2556Iag00JT3ZWQK5ZdNhFj9mcsNCb7W9iw04HKJ//MnhayAC48u8WNjVMvThbnH2emn64=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOQOG4FXdaf47s4J/s5uq1jX1P8R9EylD76L2LGnkoWzNE6RI4
	D6MQ0htR4ejByQTVq0cadYpUN1TvFR1yyQcnz/4GpZNcyS/2HpSLdlCU
X-Gm-Gg: AZFdTZflhb0V7P6gGC2+vp9h8pWZ1rmjjZrYfBxXt8REgIbUpUMn5KqENq2HKuE2yjL
	BOsk8BVP3CNLwBFH2WErCBqjSjicg+wTaUOLKCVsZTr0AJlGa/+15s5frbmXd4csj0IHuN6SGJD
	pgMdVTKkpdhJPLDuOu1YzEhjoj50SmUpkDpBPm4gyqwTe9/+9TY9I45V0i4KTTclXGf9yAHERyn
	HKPEDBiMdRTgeAes+VzLiIoCpuFAOOxS75vq1AMkDvFSDEqfQb+hi9mcRag7E/gCLCG9LBxTmyj
	BDOS/oAdk+9SUgVej9zJo+WcMGBPvuYjmGQyh/yvD54+VI1Oofww28X43NEwVU6dPlFSFWIjsR9
	D/Eo7EGuQNzME5/i6R7cFru3BmCJpBLuxfmK7S2Ab4GswxN1qke5TyY2fkmxhwJxSi/bSh9sLBZ
	Jho8hjQZuJeIhm2bZ1bbMv0Iu5o/GxPEGsnpjnR+ngfJPK906FcwUh+ILGZKF+g0CxxuGBQ73cH
	gH5nMDa5y1Uweq9k8C6e65p5R/b/ELn4WsGhOBUagroT9WDsldoaYQl5MUP0Kiqv9TmPvAMPWwi
	poTCy3Jr4rKSNSbS7eJFC65WADrxeby4M/pzElzHAE6ivMO2u496mTqoVbKa5l/zR2UN5rKtfiu
	UswQ0vlw3B9lNiz9AXY3QMtop8zSrZO4h7IyrxhVYyywEasnXFp1LXeU3Y00eksj/cMQsM9VrAg
	UIKrvxHANkDFRLOBQ5U93ETH8+hE32yijRbNz8GgJb52SBPu61MYa5OgnjM8fdqYTWgAM=
X-Received: by 2002:a05:6a00:278d:b0:8c0:7517:b9de with SMTP id d2e1a72fcca58-8e9ea7c256fmr2265943b3a.32.1797176657628;
        Sun, 13 Dec 2026 07:44:17 -0800 (PST)
Received: from localhost.localdomain ([2601:600:9200:2059:95c2:7243:fa9d:4cfd])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff604sm1603126b3a.6.2026.12.13.07.44.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:44:16 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Prashant Gaikwad <pgaikwad@nvidia.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Subject: [PATCH 0/2] clk: tegra114: fix PLL_A initialization for audio
Date: Sun, 13 Dec 2026 07:44:12 -0800
Message-ID: <20261213154414.98684-1-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.50.1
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

This series fixes two issues preventing PLL_A from locking during
Tegra114 clock initialization on systems where firmware does not
pre-configure the audio clock tree (such as the Microsoft Surface 2).

Patch 1 adds the missing 564.48 MHz and 552.96 MHz entries (with 9.6 MHz
reference input) to Tegra114's pll_a_freq_table so clk_set_rate() can
satisfy the 564480000 Hz target already requested by init_table.

Patch 2 programs and enables pll_p_out1 at 9.6 MHz in init_table before
configuring PLL_A so PLL_A does not depend on bootloader state for its
reference clock.

Both patches were tested together on a Microsoft Surface 2 (Tegra114),
where PLL_A now locks at 564.48 MHz and the WM8962 sound card probes.

Siddharth Chintamaneni (2):
  clk: tegra114: add 564.48 MHz and 552.96 MHz PLL_A table entries
  clk: tegra114: set pll_p_out1 to 9.6 MHz before PLL_A

 drivers/clk/tegra/clk-tegra114.c | 3 +++
 1 file changed, 3 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.50.1 (Apple Git-155)
