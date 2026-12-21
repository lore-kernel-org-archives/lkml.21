Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878320;
	b=1Xk4pyuun1UXh8tC3CEhr34CyqYrhGRS19NNVa8Ie6wwP/7TykqsjA7tc9rPBtfrA8Su
	 YphBYJvXLgdlb12bqI35xdHb3eWRoC5iP9tUdztffbIofQm6HNFEMQLH/xTrAERpBh0d/
	 R60XJgGjjid7+ZT9mJ/3m/aiaG/Q+Qinob2cwwKGFwOczo+lKk/76YJh9PaiKX8Icqznk
	 cprjs2eSxCeBDKfqi8pJQMcwLuLjIx8TUyyW8Zv005Vp12K8nnLI3C2vF7+5+Y0ZGG/G8
	 HA4Ar7XQjpEe8YK/L+yGeQP0YxrnWNelQTDx71SW3VapBZAVMkKjlS/JHugkhydU1xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878320;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1M6ECug9YO239+XFUnEJy7BZo0ePcskwkuSwX3XBqb4=;
	b=e1iDCtHQl/VP31+/CZiFeB9eCpc5eNBvCpdb2xCzUIv7BOtqAGo3jIBC3n4vh/y2+IeQ
	 gb75syWP1XJkkvTQ9V7aiJLJqYk+vTrniYQjxNuWEOIUkilVNG7FzvtmJd3GvKANYTuL5
	 A+l09K05FvWxbn+erqUWCzkU8YfsMv2D52E/HDP4tkahae+pFpmNqMqtK/WDIcn0dfdOa
	 V8/aCsX28utF3UUrrxHhQb4kITD7Mgp255QjSIuSdvSFNF022oc/5/UxQrW64DRPpbfFH
	 nQVeu4zpHXdg8jrtPaCgdkq6fXAi5TGlL8jgoUgcXN4Wfakhq7MFoUzP9ttbOKDSeLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFlkjvVa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC8260726D8
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFlkjvVa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16B461F000D9;
	Mon, 21 Dec 2026 18:38:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878320;
	bh=1M6ECug9YO239+XFUnEJy7BZo0ePcskwkuSwX3XBqb4=;
	h=From:To:Cc:Subject:Date;
	b=AFlkjvVa1wI2vCtOZmIkXcRJIJbwNLzDmWbTtGtOeQLFQLmZTdqiecdxgXNBI7DkO
	 6PrFkpFAB2qHz8KGscj7rFXKtZDgTCxrUXou11JAZboEJUH+eBZ2B2WiUWvjVdA71M
	 eSLVen20KNh/8tXoYljK6bOTwW26EMbKetsUGYnDyqDOxIp+Gr7uhoZXsyZov7dqlg
	 U7l8qXedctceumBWpqRooCY+ePhJXNgWfL6Ie3H0TddMgCdLKuvP3ZnMmvyeiueJHt
	 IP81GTw9PM3ZydVa5FLlXkXlnYZHzYJkKCIaszuD9J5d+GfRBBk8OTWuc3/scldz5u
	 qB7kxdrYhgHFg==
From: Mark Brown <broonie@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org
Subject: [GIT PULL] regmap: Updates for v7.5
Message-Id: <179787762766.823803.16920833390627176564.b4-pr@b4>
Date: Mon, 21 Dec 2026 18:27:07 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4300; i=broonie@kernel.org;
 h=from:subject:message-id; bh=InAqSAewqf9iMXh2JSuGEDSMUdWjiYhBOwVIEi+PlqM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLI1i/TWbTsgvf7Gi9Z0m7nem/cV2hbLXFinrPuuQ9iv+
 GHuxHNlHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZgIPw8jw46wroc3dm2e9rb+
 Wm3Cw7yLH916ju2bb34tL9yzzufWk22MDNP/LTyvvWFl1L5Kv8aTjA9emcs+2JfmF9Ogm1y+3Mz
 tGTsA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

The following changes since commit aebb7274476403040d582c61478df8f4a7bf9cd3:

  Linux 7.4-rc3 (2026-11-15 14:30:11 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regmap.git tags/regmap-v7.5

for you to fetch changes up to 91c93871bc4f958ad8b2d930d70d08c2fcc5c920:

  Merge regmap/for-7.5 into regmap-next (2026-12-09 11:53:23 +0000)

----------------------------------------------------------------
regmap: Updates for v7.5

This has been a busy release for regmap, as it has been for many
subsystems.  The bulk of this is random cleanups and minor fixes but we
do also add support for skipping locking during shutdown operations to
enable the use of I2C and SPI regmap devices for powering systems off
and some regmap_field APIs that are more ergonomic for some applications.

There is one ASoC patch in here, we needed to fix up some missing
configuration in the nau8360 driver to enable better checking of
val_bits settings.

----------------------------------------------------------------
Andrew Davis (2):
      regmap: Users of REGMAP should imply the needed support
      regmap: Remove no longer needed help text

Andy Shevchenko (4):
      regmap: Add REG_FIELD_GENMASK() helper macro
      regmap: Switch to use kmemdup_array()
      regmap: Defer assignments to the later in some cases
      regmap: Drop duplicate ret assignment

Arun Iyengar (3):
      regmap: mmio: Don't attach the clock if clk_prepare() fails
      regmap: Don't free the bus context when devm init fails
      regmap: mmio: Free the context if regmap init fails

Elkin Cruz (1):
      regmap: guard DEFINE_FREE(regmap_field) against ERR_PTR values

Mark Brown (11):
      regcache: Validate bounds of regcache drop requests
      regcache: Add test for bounds checking of regcache drop requests
      regcache: Validate bounds of regcache drop requests
      regcache: rbtree: Restore async flag when exiting on error
      regcache: maple: Don't overflow the register number when inserting
      regmap: add APIs to bypass regmap_field and work with reg_field directly
      regmap: 2nd clean up and improve __regmap_init()
      regmap: Fix bus context frees on init failure
      regmap: handle values wider than val_bits consistently
      Merge regmap-linus into regmap-next
      Merge regmap/for-7.5 into regmap-next

Nathan Chancellor (1):
      regmap: Make reg_field's definition always visible

Peng Fan (10):
      regmap: fix reinit cache failure handling
      regmap-i2c: keep bus raw write limit when applying read quirk
      regmap-i2c: fix write limit clamping for adapter quirks
      regmap: deduplicate fast_io checks
      regmap: factor out regmap_set_lock()
      regmap: factor out regmap_init_ranges()
      regmap: factor out format initialisation into helpers
      regmap: drop regmap_bus::free_on_exit
      regmap: use cleanup API in __regmap_init()
      regmap: kunit: add test for regmap_bus::init_limits

Raffaele Tranfaglia (3):
      ASoC: codecs: nau8360: set val_bits to the widest register size
      regmap: mask values to val_bits on write
      regmap: kunit: add tests for values wider than val_bits

Sebastian Reichel (1):
      regmap: Support mutex-locked maps during atomic shutdown

Thorsten Blum (1):
      regmap: Annotate regmap_access_table members with __counted_by_ptr()

Victor Chernyakin (1):
      regmap: add regmap_reg_field_* APIs

 drivers/base/regmap/Kconfig           |  24 +-
 drivers/base/regmap/internal.h        |   1 +
 drivers/base/regmap/regcache-maple.c  |  25 +-
 drivers/base/regmap/regcache-rbtree.c |   4 +-
 drivers/base/regmap/regcache.c        |  13 +-
 drivers/base/regmap/regmap-i2c.c      |  70 +--
 drivers/base/regmap/regmap-kunit.c    | 172 ++++++++
 drivers/base/regmap/regmap-mmio.c     |  25 +-
 drivers/base/regmap/regmap-spi.c      |  66 ++-
 drivers/base/regmap/regmap.c          | 786 +++++++++++++++++++---------------
 include/linux/regmap.h                | 115 +++--
 sound/soc/codecs/nau8360.c            |   3 +-
 sound/soc/codecs/nau8360.h            |   3 +-
 13 files changed, 828 insertions(+), 479 deletions(-)

-- 
Mark Brown <broonie@kernel.org>

