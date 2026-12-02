Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200254;
	b=deA00qpWZ5vBEWZrrhF6oS76PTDvAV8LD/lXNNuNi50uxFz+x7JPiiwmfjgSow7xGVq3
	 SHKPKXK+mZNVC16OSZFXztUSYdl2AvGvB/ZrgwBNAk17zwtt+2On+s/WommfR4Fr9fejg
	 +xnd0tBalrYPwYjhKzzuEStHL3OggUxo0YcHmmosO8aUqTEmL3G9fPy6m6hRgliwDTJCJ
	 hrLO05cS+FtFNxJjIJN3hyIF7DGhWEVA2Zdk/hSb5+3DwC5DCZlrP0GQHebaMfnLHb5of
	 BjX8FJxK1RQMZU9u4LjGsUpwu2979L7S/9LGXK6RBq/gaIl1orONXz3T21HpHQomLRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sLQPdo0iq6FSHAmXfBl4VsMLwxnjqBI0BZBbWtuIu28=;
	b=uPmUmyD8OEuemL1tIa/020iFFckcZyyfcRHewnDUAHHKKa/tvCM87D1JquxeSHpoKPkl
	 AWTaYF1kppDLrYuYnS2PcmTKgO/b6NWronCagnx89nlCOn8WEEYGzaDoo9oiykgIdEZQ9
	 o041KggYeda51onB88bmuJHOU/HEl2lypzj34uiVoBHDj1BagE83Q6XRXsZcuI3g7V/Kb
	 AuFeUXuYw3RYNxI6q421Z2UTKDLM2SkqnvBx0NRPBCUUSRjIM2rBuH0DIelP9czLEONqC
	 zXaIdqXbCJ0282LzfoYJ3klJVbfmSSr5mssaXCkdBiQGBgNBQLXZCZJEV1jFLP6eyrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAIJSkkp;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71917606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71917606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yAIJSkkp
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdab938dc83so5022650a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796200254; x=1796805054; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sLQPdo0iq6FSHAmXfBl4VsMLwxnjqBI0BZBbWtuIu28=;
        b=yAIJSkkpx+AD3/9Ya7BoA7nziuT9xMHBy0OTxYDGSwbfqLSLYwzYKe6mEyFUi5nClO
         LJfgC/+lQm543iQAw4CBNwR0ciy5TgFJkUnvzuvE9dcEYo/UrfbdDOfGKr1pNlh2HBJS
         U5nvkW3qvDd29l5NuHnuIZbbTwas/t/mgqtvve24Wit/UHAfs+hVynzIVdRpyEjsjTe0
         bxpS3hILE4zVlu4Ljmijy2VGULqZiLcMb+aaTwbTS3pkMzy0b8AGa6hBKcX6F4VRlI59
         lfthWtfKrUZgmQjOAVXmiXixZiIH7Mtz9vD/Eb8bfd+GATmBUYOjWM3urb2hGW6miMTg
         beww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200254; x=1796805054;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sLQPdo0iq6FSHAmXfBl4VsMLwxnjqBI0BZBbWtuIu28=;
        b=lWpFXt4RY55bWdaJGKF4uMV9OM8vENieaqZMLh4V+9g4P/g1UqUWhsLjOcUwzBGwG8
         Xmysfi9PjwprWpag995vrzvQ2o9SCAd6UiefHQRW+4EfuooRzfSKhhSP/AN11wlkfmn5
         JA8azu7CSCmNlK+NDvHG8mZ7HF32VIe0j5hgMoek0Dyj1KyDg3FLeUvLfO0rEG497gAJ
         YUtV5W+OvOcsxYxANQMrc4Vc+5QgD2Gwnb3NT/vSl3C+RxDipjl4vUGx4Xi1V+azNc0z
         Kp0oElP5no3VrX6YBoYKfq/M0nOd/aPRV7/AaXd7AHdlALe5eUGbZlzllagXXGQtbrbp
         jJug==
X-Forwarded-Encrypted: i=1; AL+hErFJ6nNiUuuyVkZYQZeHajWm9NjyIT8G5ysSyKQ9dk8reZ5uDZKQliEWTAGwGUUF4IaJfl6VLhoPZ/XSb1c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VVW0zYuAAv6um9fTj36ohDNQorjmuQsMd17fSDayah2vH59fW
	YCr0U4ZRDYxRxwAWj+lHNzMpfMKf9GVeiG78uZaejr66MAW+hRUgJRXR
X-Gm-Gg: AZFdTZelNRrtH/ciBINmXV8S7xuiik7N3KzkiKSlfw5KI3nBs6bLnePDx0ZQwvaLCO2
	MNmfsfFHOckfrtBCZve/kMpvRIa1HJIBn8hZcgZmdPgoFr0u2FqwljP2GmQT+y2zJfikly41iKv
	99KmGIbEYwQw66HOHLinevd+dWeqysYdDIFGlQyKf9aOIrMyVHMV2Nxn7QtKIv4erUb9ObtyxFN
	4/v/xdj3gbhSFjvefg0Rw09UsE5NgDDMDzqvCcwBpFU6iG5NhFTJuCv8fepvzffoyw61da0eu4k
	KiutvJVVhoptbqsPbskI7jAr/MyicnGChIW/lV9EZ/2hSzq1UKfuafJTxa3jjqlNgUYeqpIakEb
	vkjll+CWXLO/UwTWSmjykKn5GtBQFZvBGpGXUQsDtBeaueBrACuwe/EoL+N7l9x4BI+mu+Hhyi7
	C95aQxCJmiivuqhDZ42tcWdh2XczjBENqCXvmwwgHIzQFQcyttMY3rN7QLklPyJ3PkTtqyuuTRh
	UrGB3qbt4bL65+/b0z9+K6I61UnxaAeyUxdnUiv2+PVs2UGTXtxjPE91r4hCPS5w9e/B7Pf/uiN
	g0X/f0cxLOdQKgYyGwlxaP09HRbUcOs5KC077A==
X-Received: by 2002:a17:90b:4ec4:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3b41c8fe148mr34965482a91.20.1796200253607;
        Wed, 02 Dec 2026 00:30:53 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5b59f520bsm2296822a91.15.2026.12.02.00.30.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:30:53 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v2 0/3] Add Phytium vendor prefix and FTC310/FTC664 CPU/PMU support
Date: Wed,  2 Dec 2026 16:30:43 +0800
Message-ID: <20261202083046.13304-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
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

This series adds the Device Tree vendor prefix for Phytium Technology
Co., Ltd., documents the FTC310 (MIDR 0x700f3034) and FTC664 (MIDR
0x701f6643) ARMv8 CPU and PMU compatible strings used in Phytium PE220x
SoCs, and enables ARM PMUv3 driver matching for both cores.

Patch 1 adds the "phytium" vendor prefix.
Patch 2 documents the phytium,ftc310 and phytium,ftc664 CPU and PMU
compatible strings.
Patch 3 registers the FTC310 and FTC664 PMUv3 entries in arm_pmuv3.

Tested on Phytium Pi V2.1 (PE2204, 2x FTC664 + 2x FTC310), where both
armv8_phytium_ftc310 and armv8_phytium_ftc664 PMUs probe and count
standard PMUv3 events with perf stat.

This series is the first step in upstreaming Phytium PE2204 (E2000Q)
SoC and Phytium Pi board support. Follow-up series will introduce:
1. Core platform support (ARCH_PHYTIUM, cputype/errata, reset, pinctrl,
   mailbox, GPIO, and base PE2204 / Phytium Pi Device Trees).
2. Peripheral drivers per subsystem (I2C/SPI/QSPI, DW-MSHC MMC, Cadence
   GEM Ethernet, USB, CAN-FD, audio, and display).

Changes in v2:
- Add this cover letter.
- Fix DCO attribution: use submitter From/Signed-off-by only and credit
  the vendor reference in commit descriptions.
- Link to v1: https://lore.kernel.org/r/20261128035504.760778-1-idleassetsd@gmail.com

Harry Bit (3):
  dt-bindings: vendor-prefixes: add phytium
  dt-bindings: arm: cpus: add Phytium FTC310 and FTC664
  perf: arm_pmuv3: add Phytium FTC310 and FTC664 PMU support

 Documentation/devicetree/bindings/arm/cpus.yaml        | 2 ++
 Documentation/devicetree/bindings/arm/pmu.yaml         | 2 ++
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 drivers/perf/arm_pmuv3.c                               | 5 +++++
 4 files changed, 11 insertions(+)
-- 
2.54.0
