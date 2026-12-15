Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343943;
	b=kMfGrhf6iEAl1A3u73fbocV+AdUce9VD9OV2HaT3EX6qWoj+ac/I6FANDb0uyKMkmqVx
	 w0yFrDC28lkrenAfBXkecY+Xz5mEKIpREDH8Mt3Dqi1VSm1sq71l1/Z7401Hm4KWks/+0
	 YA9689qfuQPkMR6Qv7CsPi8E4hs0d5JNrqMqxaaJvw1hiO7VVJuJOjM/FRTdZc1sub9OX
	 3EIjGAVk2gSoIvPnYrqMz6cKYnAkVv6TDafYzp8ej5aHNwfoPKzh/ghqZ4227ulCxiEgm
	 t3fnJlnM24GZiuXNmZ5jEe7DRDZkwwdqe87sRGDLHX6DNMQC0zYCiNjd3Dmb/wz20QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n6TcxnEQhxIoSHhyf5RxM7G4lqOLm44sRJGh6JelG8M=;
	b=kFpW6dI4VSlga/1mBppkGxRZ8Q7moCzgv4ouLNBRwcZg9pL8W6qMohgB2Mx8ytY/N48f
	 T+llWhfF9Omi9rAjStoDuB+d8eft3Bsng5JRgOIdxTuf/9g2cq/16BDd6BpI79HjPyizg
	 e1rpgAiVWC0WIvPESyrvNU9IvPk0qI8YPhQ8WVCUA61y2ITv8ucDx0kHQtOLH+6Kp/d8A
	 RT6WYqc4ImJsKO6BLiO60djQD/jC1KDe4fuyuMtf9Zcv2WPA7F+2sWSlp46a6qLs6Pek0
	 bfz0LUnEwtuUjDtVZXoIFWYp9BYigXyWBykl//q9HAffYw076bJQ6gukYTZUDY6JCfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHALDFFc;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B9C606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nHALDFFc
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso419099a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343943; x=1797948743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n6TcxnEQhxIoSHhyf5RxM7G4lqOLm44sRJGh6JelG8M=;
        b=nHALDFFcRIb4YGewJVydz2+MWsM/IJeyqrPjjouTyCPBTqsDaNTQtj+vqFYlF+GxAK
         AF01vtbW0fjC3WC+TVBKYz1Ea+Yl8HKPk2S3S61QvAXmK0qkTnuXsS0xSZVaVjZwypGz
         4X/wfFV4+p7pIa7hpzBIsAmaC/e42Z3trsUETD1UtprQyIEjWUAY+vrgDJ9/qkNR5xph
         cVANdnKDlZsLoaF34PWWakEA7Qz+c6uXdgrYvFrYeW8w64K1srL5k9WthJVI5J+NFg41
         Im4Dj8UZQtM0pwCkfWQHsQj+32dVY3kkQ0OicRY4JI0n7Zum1DNep1g5/JH0oGqNnzSA
         HqxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343943; x=1797948743;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6TcxnEQhxIoSHhyf5RxM7G4lqOLm44sRJGh6JelG8M=;
        b=c3QZEReAtN6EkwOJfc3Z/+FTzXxWFOD2FbUMLO1e0Kv3sPhYRREaMrcH3kXYW3ObM3
         PtKkttkCHwKZOYHpD+ak6myGLw2+0Vi9poYcGOCzU/GBO94RoCX4MApX/YkdGDtXZy1U
         42rME6Q+bPBcA/tzLCjS3sdXA+EFE4FeEsWAFT3P1ionILUa4ZSmxXJgG09NS+tpIQyb
         KU6gYlezLQ9mO6RGMyx+bANuDIrFTcdB/QlctTm/wYplTmMgRms2HfVAxzIemxcehLyV
         ZIuMI6KKmHDfD3fwPNSzz10Bvk8B/dl/K3UadvLAdLf7yeaD2b59omHmkR7i3z2mcI+C
         uDqQ==
X-Forwarded-Encrypted: i=1; AL+hErHtnMHBLmvEr2BI45ihnwMgJIRHDGvDS3WiWC0O4r1QrQlCd8YhUvf8ZSPn4ma9PKo3/nTeFhCMD1Ev8Pk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqhZTAqTdRFjahYf+OB3w3/3uIMxl+XpdrctJP/nCi9G1we+J5
	D6DNEl6j+ohukd956AXS2SUBcp0W1igckgBd3kUXVGq7FfS6Fj0Bd/S98S1pkSzx3E+iUQ==
X-Gm-Gg: AZFdTZcSNmZ43HwT70wy3dZqRtPBixWp8GS2BMBHeiv/H9H4UvL5oSfFgc+9xQXA9wS
	uUeDPXzVKSh3YRxmL4q3yr8vKhQtCxJNW2F1ouVJqKVexxdF+aRIlGa+ztnUfxHaFgLXWSat5Q1
	luu5EFqA4mpqGqzPyKHINqKEVTOXjwbodrJE04jk0C2aXT81Crk4QPg1YB8hqf+dKjBa4HArttx
	ktJGcH6Na3iElBTDeQudpZVxh8XDk0NzCojypu5K0qHsvMkNcg/Wkt4nUrZ0R70o2N4QUg9Azsn
	OfVvutxYik6jmu3zwBdyCOkqgPzlUblBaG4RO6BWqH5eG18vv8kk7lT1o96ZKw6pVC7gZ0CSYvg
	pKtjJEJ7Fkjc29wbSsJf4stUkZEABO+YbvPf3i+scOPMviUdAcblh25VpjkhKZHxqeOVEHROyhE
	gpdLsmqNe0pj3Ru4qhTukFDsrlFt6X9io5WcFl89YKMRDRmmnYke8TKXOCXEM43qXLLPy4sr9Sd
	0VDm9JQnPmr8Uu9hfn82y3+Ip9W4SCKMdWYooRcmbm1ix+HJQZiddDadK3YjjQub25IdFiRp3BO
	Xb2YLbzOmBLH93hmcwWhjBe/XqiTHoACjZSMKhrqEhaO1hjSZAqkxzf8GYNT6dxrgXftFO67PZZ
	plQ==
X-Received: by 2002:a17:90b:390b:b0:3b0:9941:8d42 with SMTP id 98e67ed59e1d1-3b8ea024c93mr7496822a91.33.1797343942643;
        Tue, 15 Dec 2026 06:12:22 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e35153sm4522258a91.1.2026.12.15.06.12.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:12:22 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH v3 0/8] mfd: bq257xx: Add support for the Southchip SC8886/SC8886S
Date: Tue, 15 Dec 2026 22:12:01 +0800
Message-ID: <20261215141210.617139-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The SC8886 and SC8886S are register-compatible with the TI BQ25703A
battery charger, though some registers differ. Their charge voltage DAC
is 12 bits at 8 mV per LSB instead of 11 bits at 16 mV, and their OTG
voltage DAC has a wider range with an extra range-select bit. The two
parts differ in the manufacturer ID (0x01 for the SC8886, 0x03 for the
SC8886S) and OTG voltage range (3.00-20.80 V and 3.00-24.00 V).

The first two patches add the Southchip vendor prefix and the DT binding.
Patch 3 adds the register and type definitions shared by the sub-drivers.
Patches 4 and 5 add the part-specific charger and regulator support.
Patch 6 adds the MFD support, including a manufacturer/device ID check so
the SC8886 family can be told apart from the BQ25703A. The last two
patches add platform device ID tables so the sub-devices are auto-loaded.

Changes in v3:
- Add support for the SC8886 alongside the SC8886S: same charger and DAC
  layout, manufacturer ID 0x01, OTG ranges 3.00-19.52 V (low) and
  4.28-20.80 V (high).
- Name the shared definitions and functions after the SC8886 family.
- Drop the Acked-by from the binding patch, which changed, and request
  review again.
- Link to v2: https://lore.kernel.org/all/20261210150003.853955-1-jerrysteve1101@gmail.com/

Changes in v2:
- Report the OTG output voltage through .get_voltage instead of mapping
  it to a regulator selector.
- Keep the current OTG voltage range where possible, and order the range
  and DAC writes so changing it cannot overshoot VBUS.
- Document that raising the shared maximum voltage does not affect the
  other devices, as each supported compatible defines its own range.
- Add the Acked-by tags from Conor Dooley to the dt-bindings patches.
- Add Fixes and Cc: stable tags to the platform device ID table patches.
- Link to v1: https://lore.kernel.org/all/20261208150146.591931-1-jerrysteve1101@gmail.com/

Link: https://www.southchip.com/next/tool-file/0b4d6e2e-4867-4dde-bba7-4eb980a4929f?filename=SC8886S_datasheet_v1.2.0_en.pdf
Link: https://archive.org/details/sc-8886-s-datasheet-v-1.2.0-en/SC8886/

Jun Yan (8):
  dt-bindings: vendor-prefixes: Add Southchip prefix
  dt-bindings: mfd: bq25703a: Add Southchip SC8886/SC8886S
  mfd: bq257xx: Add SC8886/SC8886S register and type definitions
  power: supply: bq257xx: Add SC8886/SC8886S support
  regulator: bq257xx: Add SC8886/SC8886S OTG voltage range support
  mfd: bq257xx: Add support for Southchip SC8886/SC8886S
  power: supply: bq257xx: Add platform device ID table
  regulator: bq257xx: Add platform device ID table

 .../devicetree/bindings/mfd/ti,bq25703a.yaml  |  58 ++++-
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 drivers/mfd/bq257xx.c                         |  52 +++++
 drivers/power/supply/bq257xx_charger.c        |  75 ++++++-
 drivers/regulator/bq257xx-regulator.c         | 210 +++++++++++++++++-
 include/linux/mfd/bq257xx.h                   |  33 +++
 6 files changed, 426 insertions(+), 4 deletions(-)

