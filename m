Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412891;
	b=pXbHHLtUCvx70HHYFKSe/kBt8fWNeF7vSP+NTqMX3Lvxag14DVI/wXqahhWlJiiP6YsP
	 USCo4GwCgN4+0oRHtQvgg5l0t4NvGZoAMI++TgNcyNpoJz5um5xDDQYm5KE4cHms2XM4J
	 3ursKzisUjmd+o2kJrQtB6DlFFLP93glnz51m4/5w3qUmu+K4Jxed3r1Ve/AI0aq7sO/c
	 NRvw9OibsAJZ8kmB1LIfT5hteIOikVHQiFPSrcKjyl851JccUyXJS8m5Si2qYKERBnlcC
	 mTInD+TYnCMNNpmSLcuhVuA5uSwI4DBGdZ3iTD1vn5b2Ub6LtLLNCPNCTVaFtBd3gdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nCJu1cnBIyLfTU/B4a0reIl4igeNKbsStHYQ/bPEQEg=;
	b=hykPKevMzJzXwpswV/SDvpwEafHFKRSdfFQlrGvoO4dBHSOzOerymhtHfCqoMmg1wF8D
	 a2lhGZLAv+FTNuYBzwHMgf5SSkhUZFLca5IWL195jkUn4mGSFgt3lYAhyRtmG7sil+zdz
	 14j2YXr317dD92v4iG+A4GwBiBV+rtdUNViBmfNk4y4fcLcTvr5pYldOHqG4Nitiz6X3y
	 +Ej2fpXXfef7FamaW22op5X8EYuK/qf6V/Ov6OjDzP+M+0VYy3fQU2f9IP1jXSs8ksyVh
	 MadRyLm7iyQt2JGRxOSyWE3NgCUaKvV2kjH8pPXflRPaIAelRH206aN7D8vYCvpgJBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWcIdwFn;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB53606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB53606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZWcIdwFn
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eb32d2d94bso36380f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:21:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412889; x=1798017689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nCJu1cnBIyLfTU/B4a0reIl4igeNKbsStHYQ/bPEQEg=;
        b=ZWcIdwFnT4elqWovrvsnRVrMQ2geMA1tXMQ2+ooCrWpWZcWUgc3e6oC4zH4TksRBVb
         TlgyVJL1UANc+syl99tEC/icwXYcX+id8J/w+T4AHzVxEUgsY+g5q22ROubeaH5OAci1
         Kh4mjsci2GonEQ9h5/jnYM5CWc2DnS9cvwJ05FPWtWfFMgX/5BKCmWomIqtoh+yQ1dKb
         VyQJ8FgO/poDJ8UZgbgcrKi3Km5FTgN/B3LveheXIGVK2jNbpc9gWv9NCR2E2e80jz3X
         IMgO/71ghl/Dyj4o7nOMcneAEvXi2j/4UN5nBi1/KBYgUf/ja+dDoMpOGaF+GJ99TLNI
         OOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412889; x=1798017689;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCJu1cnBIyLfTU/B4a0reIl4igeNKbsStHYQ/bPEQEg=;
        b=gxbBmxcpLEoWIErmgUmpr2Om0XYgUPT5aFRVoEgPoJXAU/D41kpLyV61nrg0/7VO13
         XaT2aWEipyDCknclK6FUzaRcKgJOHedcVk6yeFKA/hHzIFK90i/tFPSvdIB1Uj8KMWXc
         gB+fmgqWRZ4jDxORoZEkQ5g6IKciMrp9yWByptKavhH9H3VjVrah3e/ou/ntnxV8rYuL
         xQ0hWaLoGaH4e5b05Sc9XNF0miUT4r+6JHsQObuDV44cBBlVgwquDO7f/4w1AyYWgMAR
         i1y1r+wZImvnSzaxKl6bMy0E4OxlZdB7v/BWGRtpD8NML0bivHijE4lFFt5Wy8xjvhBY
         0uGA==
X-Forwarded-Encrypted: i=1; AL+hErHQcHfqP2eHzQ0/2v37Agfo1JaayDB6n5mexXQtPUFxlXWBue1tLjy4otvmBHEY30Rf8SHMozNnkZ79fJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoUke0ah0qitfBEQ/CH/DQtuh3DBnNQaSNDaDugKHxL1kB6Oes
	XIfA4cuQpRk6xUBpGGh3kBQ630nUq5yJveFvE4jEBxiURKCGjsmdmWrYyC6q/7To
X-Gm-Gg: AZFdTZd7tT/ntR9bohDTSjlzsP6yDQfksf7udErhnAKwCP+xJ28quZihecTYe9i4E1n
	NDeJrmAl9ezwkY37o44n2SiWGFYd89tnOyaLrwHtqdlI44d7iIb9qiwG1WY4kjT49o4/b4JETtQ
	f8AgxM7sniaQ6RQcfR1zYOxyKjd+muWMbxu5MtYZLQYmfQCqI0jnv6W2LvHXKnAgaYLKwR/BwMc
	wQ4RoFiC+YII6Q/RDtWtH5+RDW9CSw8TFuOALUa+t8udwYhDnonv2RrMGtYHePtMpPeVs3slu1w
	YBlFgVUrKO0dYznaOxMNLYFYjyFYSqJOU/v3gBD7AzEIe/lofBYBSTLRu26L1MWZauqfVqLf4r1
	nV5ktEPrCeFb7nK6EW59YI+jrToY/MXa+3Yr6GEJ12Vs5nLI4VMxXPijf5NB6V3CTwZ0f7CWpfH
	o3H6s+cXIhu4A+HyljqMljewQxDqgIerv9bLVENSAIWcXb/ViU0i6H4rWjs8g+m45pSQ8RTUzEX
	b0y6ZZEKms2CUgNABlzColqfeumonlSnAvfg8h3XDrA8aGuLZNfgejg4XKmRi0VH+1eSNxoXmRE
	ivbySUQpY3zqJLEpl5jdQTym3TjKiRRVIjpsiHV/N4gdcRmjYSpwEUU+PLJsDccD6Qnw+/8rxX8
	XmkXuUMJK2e8AndR3Y+dX
X-Received: by 2002:a05:6000:2405:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4ea5cbc8dbbmr3325373f8f.45.1797412889341;
        Wed, 16 Dec 2026 01:21:29 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327a1dsm4292427f8f.34.2026.12.16.01.21.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:21:28 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 0/2] Add the SigmaStar SSD20xD clock generator
Date: Wed, 16 Dec 2026 10:21:25 +0100
Message-ID: <20261216092127.1096401-1-angelo.compagnucci@gmail.com>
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

This series adds the clock generator (CLKGEN) of the SigmaStar SSD201
and SSD202D: the binding with its clock ID header, then the driver. The
driver includes the new header, so both patches should go through the
clk tree.

v2 addresses Uwe's review of v1 [1]. It also adds the clock of the
memory-mapped window of the SPI flash controller, which the SigmaStar
QSPI driver [2] uses. The compatible still names the SSD20xD family,
like the gpio, timer and qspi bindings of the same SoCs; the commit
message of patch 1 explains why.

I tested v2 on a Purple Pi R1 (SSD202D), with the UARTs and the QSPI
controller taking their clocks from CLKGEN and without
clk_ignore_unused. The console keeps working after the unused clocks are
disabled, the unused gates are turned off, and the window clock is
enabled with bit 5 set even after I clear it from U-Boot. The QSPI
driver reads the SPI NAND through the window, and UBI attaches to the
rootfs partition with no corrupted blocks.

The DTS changes that use the block will be sent separately.

[1] https://lore.kernel.org/r/20261211153336.1657776-2-angelo.compagnucci@gmail.com
[2] https://lore.kernel.org/r/20261211204902.2497797-2-angelo.compagnucci@gmail.com

Angelo Compagnucci (2):
  dt-bindings: clock: Add SigmaStar SSD20xD CLKGEN
  clk: mstar: Add SigmaStar SSD20xD CLKGEN driver

 .../bindings/clock/sstar,ssd20xd-clkgen.yaml  |  80 +++++++
 MAINTAINERS                                   |   2 +
 drivers/clk/mstar/Kconfig                     |  11 +
 drivers/clk/mstar/Makefile                    |   1 +
 drivers/clk/mstar/clk-ssd20xd-clkgen.c        | 222 ++++++++++++++++++
 .../dt-bindings/clock/sstar,ssd20xd-clkgen.h  |  22 ++
 6 files changed, 338 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/sstar,ssd20xd-clkgen.yaml
 create mode 100644 drivers/clk/mstar/clk-ssd20xd-clkgen.c
 create mode 100644 include/dt-bindings/clock/sstar,ssd20xd-clkgen.h


base-commit: b8fd42bc9aa0277d658e13ec485df7eabf04772e
-- 
2.53.0

