Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496699;
	b=sfo7Ar9bWMHQFTWg0enrDlBe9b3k2nCez0m2H3xdXRgRiv1EiYPCTJ4jd53IprLS3Jwj
	 /EYiREnHqpGR0xmsEUJvq0mOTweT0000gjt1y15JksakUfi9IIpsWAdefD5YAah3b0odH
	 Z8z4SvIlNzAgr8qskTLT8fqEHwxskmaOBu2kDbndBh8lAuCfaTknwWpuYWZBPjVtwGHCE
	 PPhNGnLGo855hYQmz+yOdClBKj/Ob06f4PMO//BxX/aXiC5j5Q/FxVQ1R2aPBYvUpABFS
	 0YdxZTIeVYXBZOEuPO3ezCge2q/n/O3HjdtJKjRywSko9/rbHlsUYeONjkea9bzfb/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0ARmUH1eQ6cCqVIJ74kclxsPi7CQXM2AYE3owpy86xo=;
	b=ccLdLs3ItkIeyLtVOK+2I8A6hyJpO8ABFhyfBb0HlxJEkZannUbalRiFpBw9ZXdtSBow
	 9UoZWWys20RtDLPhlksBd3yNSKzmV9l3mCUe4hFn9gN1aVxYnc4C1+mm7QWVv2OzeaIRM
	 mTQBBGmy0oD1TWI9Mpj8sCt1OPG+JBpwN3SP68fJ9kLHWS3IuYzOLJkJo1IvsBD3BMPJt
	 f4Hd3FMy0UmoRKgE8gey+4xJBhBSa5YduRVwuNufbW2VSmpPiTQ/6h4Hxbro4BNGaZFQQ
	 Dzrm5Oj6I/v6o8lQTP3UzL8THILtjac1AQ9h5JrED+s98NsrRidVvqFz/upwBWhD4ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRBT3Pex;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47AF7606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47AF7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lRBT3Pex
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1507310a7so2059470f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496697; x=1799101497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ARmUH1eQ6cCqVIJ74kclxsPi7CQXM2AYE3owpy86xo=;
        b=lRBT3Pex631OZwwr4NBLN+d1+x4YU5KRtoLurujkfU/bs2jdFhoyVR+Pmlz9zkrp6B
         vuPAAKccm44mRuc1P894erLQ4wGV1nYLFwn5Ch4wmQ6Ie11PV8bH0BEVna2e7Jq3eQYX
         UPxoKBXbSlIBQwePWk/n6ZBTkCXYfG6YZi7KbaFRVR1yAwsdrXiPpDow20CvVx2AvbUE
         0qGoLnJKLmUSl3rpRnSQMQgUwNbD35RttHw+Pc/YO7CLNdTOft1EQiGJGz/FCV2sea0K
         LsTognJVs+xM1r3C2WOtf5AQ/338lSaTsSu7kcFNMAn/zwyfluSBhw7HD9MA/JFXd0VJ
         tCpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496697; x=1799101497;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ARmUH1eQ6cCqVIJ74kclxsPi7CQXM2AYE3owpy86xo=;
        b=vbrBTZehssiS1g9xuHR7drPsK09h/0hQ+Tav8gik/jsuiif2vnLC6vXkdo8fIoTGs0
         I4+O8TEOfnG0VYlqYSgb2SvsogJGPFFscesyog6ZAXZDZdihI0vMvsKWwXVOgLqAQv+9
         +icUJH1RYZ4jY2Uva87DaAe6T0evRxgkoCC+7rUjUh2oY0vzEesERjkQfUvgTKypJvuu
         pC+RjMOWVV8+aUghUvNcFAU8B7S402OAyduxhg2BNVOm8EWhvinMNMAXQNBAoLHcNeOL
         s9WZh6cLdDAZL+eJxFJ/66zB8B6HeTMZZAPYNHO4VpSPuOiv1KOqVW3paXvPaHiw+h60
         lHsw==
X-Forwarded-Encrypted: i=1; AL+hErE5kjaIJdVr+y8INtrZi9hwmOFiLosvUVIltjuj7DHmEjbJGAHG711J38SY5QLjialDZvM3ssmu7Z+BqgA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3EJlxEUVYFhSLvUjFJ1KlHd8zYQ1rvtGaCE81zXfabulDKM0t
	M7m6fkZ5LRov1+QmyIe064hlwaby9dXscN1BHzlKwKDGbjm8b6K+vXks
X-Gm-Gg: AZFdTZfnGzpWsuvCavQ5vRRonfgoNKB0TgbQGq+zGABoLEBHhyAxzfgKdfQ8SNsealU
	BOeJszpwdjmMCqtF1APlXYrGBroey96URbQp52Bb3FMgwlAS+gDne140tPgspEthNygPYe2XBtu
	1N84gKr+QY/QOuZFWGBDD90hwJxUjJgi1CWCbanVPGmWbID1nwd/YZvFLII/rczQusRe6UjwVbF
	BW5uCF9Y2d/U5TfxDNAQf0o/Tk3AoLVWbN73VnkCSd+nJ07ODFDAlwSbVNtSQ684TBf1RygHvqp
	FP1PsuY0bGVpxJ5O6qYzlM1Bc2qJA1qXw7KOEHuKL58ncK2a2cY7UhmUgs+yaj55jv2Z87rNBTc
	CVsllLcwoVMGgXGw3TK0ArjvCrBTKLfWWXFnFJlAihLTuPERj6u8IZ2shD9QB1mYgr0sbqYSut4
	K21IAybJ/DKATHlKqnDxxaorsuNxgqHBvf//Ii3/a88WIvkgwAhNa+KVrBOQv0vFB3EGOvKyBvS
	HjrdijnfXRx1EUPyZ3FAFIo3q0sYfE7JYSSw6LJiq/TQtcIhzXFf4p43MNMhtuRu/oIpmvzUxHG
	JsQAelPy2vSafe4Sf/j7WBrNTLF/BL04fhId9kGNazazVnFzd9EQe3+MmlqNcUgffMDqvrbc
X-Received: by 2002:a05:6000:200c:b0:4ef:ecf4:f6d4 with SMTP id ffacd0b85a97d-4effe8b98camr41402024f8f.7.1798496696753;
        Mon, 28 Dec 2026 14:24:56 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm62304755f8f.44.2026.12.28.14.24.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:24:55 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
	David Lechner <david@lechnology.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 0/4] drm/mipi-dbi: Send the damaged areas separately
Date: Mon, 28 Dec 2026 23:24:49 +0100
Message-ID: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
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

The MIPI DBI helpers send one rectangle around all the damage clips. On
a slow SPI bus this is expensive: two small changes at two corners send
the whole screen. Patch 4 sends the clips separately when this is
cheaper.

Patches 1 and 2 fix old bugs:
- patch 1: wrong colors on ili9486 with updates of 16 pixels or less,
  which are more frequent with patch 4;
- patch 2: a buffer overflow on displays without a D/C gpio.

Patch 3 moves the CPU access out of the copy, so that several clips need
only one.

Tested on 7.4-rc7 with an ILI9486 display on an Allwinner T113-S3 board.
Compile-tested on drm-misc-next. The ili9225 change is only
compile-tested. I have no display without a D/C gpio: I tested the loop
of patch 2 in a user space program, with the address sanitizer.

Changes in v3:
- New patch 2, for the buffer overflow [Sashiko]
- Patch 3 (was 2): don't start the CPU access when there is no damage
  [Sashiko]
- Patch 3 (was 2): log when the CPU access fails, as before
- Patch 4 (was 3): calculate the cost of a clip from the bus speed and the
  pixel size. The fixed cost of v2 was too low on a fast bus. Without a
  known bus speed, or not on SPI, send one rectangle

Changes in v2:
- New patch, for the small pixel writes [Sashiko]
- New patch, for one CPU access per update [Sashiko]
- Send one rectangle when the clips cost more. This also limits the work
  for many clips [Sashiko]

Angelo Compagnucci (4):
  drm/ili9486: Don't widen small pixel writes
  drm/mipi-dbi: Fix buffer overflow in 9-bit SPI writes
  drm/mipi-dbi: Move the CPU access out of mipi_dbi_buf_copy()
  drm/mipi-dbi: Send the damaged areas separately

 drivers/gpu/drm/drm_mipi_dbi.c | 79 ++++++++++++++++++++++++++++------
 drivers/gpu/drm/tiny/ili9225.c |  4 ++
 drivers/gpu/drm/tiny/ili9486.c |  2 +-
 3 files changed, 72 insertions(+), 13 deletions(-)


base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
-- 
2.53.0

