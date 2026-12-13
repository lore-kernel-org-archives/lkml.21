Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183187;
	b=GlGk58E6nC+dwcQ9TQn2sO/5oLlhSm6GbKFvUhYZ5N/75s65Xb3Vj7L1ToOJU5rKmxGQ
	 WHXE755DGA8XB9mlu2uWXV+9BPCEJvw7zSLVLNEFH6CWSwnJQexGTU6lsPMpf7czRjmbJ
	 z3BEJPuW/9uQv8M2/f21eibel/fZ46zcq0mKAVMg6V2B3bIDDOiFzVuK3s5Ef8/EUbflR
	 b4ve1AD1OmpK3bPzyc+x4x2zZpDzUiLPtDzqQK7joiIFIjcMX5fqYRUkhX6/loKb8cXWf
	 RsbPoXteWPG0/5Up26CgLAVsrv5DygtjgPRotgki2ijo2F89XVwLtlKSyjiYylnIXOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=HzKV0d1gHkv0UzppShz6Bt0L/wmjcGKcPLTpglapfPM=;
	b=niiye2Tt+VC/7ZA79KcM3h5r3AbcHs33IG19rluaLSsnCEDpBC9m3bQyw/DugiEX0wLH
	 S+XnBW6var9lwyMvj058KlmhJ9kqeWlW1jXS0lOWsyhbZLyKQgVqQORSmI85u8L/ZwUDU
	 4LZyXvXSvS67gK7uPt6DVspTNl1eYlnMd0gWAXR+hazFiXj8qpirf+zyb/MNClB2DURW9
	 759eko9qLRJwGvC2WFtjbNfGWBkIETFo6g7wGB5dep3PJLIj6Obfvs9xrgLYcFO1Mm0mw
	 ZNY2MrLROtjBGyuVCywD5jP4n4AGtEte+2dUj1KWwmq9CAk++9WeJ7FgKXXJWSILzmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGNGB8uD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7242E606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 17:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JGNGB8uD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46BB1F00936;
	Sun, 13 Dec 2026 17:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183187;
	bh=HzKV0d1gHkv0UzppShz6Bt0L/wmjcGKcPLTpglapfPM=;
	h=From:To:Cc:Subject:Date;
	b=JGNGB8uDNrR5ItBo76nptgPmwk7vVcVMiViuPp9aCOnlTdysdpe7lS6t//Kp189OM
	 Cbtb+8J1z+C9c2xiHBQQoHqY9MHOssX94XQ5C1lpQ9GM4cp6b29xEAv77R1NrpDboP
	 5zJLYWM8ruhbdrm0k9FFrDAl1xUpWIAFct/fju0zbWmXICtfkp/YSXRDSu9uBkoQKE
	 uWbaeM7ayTuzYQhsN/nSDqoZzNRPnK53Hyz9Aukpv+hE6eQSD0MUkWCyKGWCy5CfyN
	 FYtPqWV2lGzoMGaSsynjcYWUTO+f3K/JDGuifg23UBqP5parZRTi1wtfPUDyGNmuaT
	 5ArlucLbFFCbA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Douglas Anderson <dianders@chromium.org>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: [PATCH v3 0/2] regulator: core: Fix event-forwarding and supply cleanup on error
Date: Sun, 13 Dec 2026 17:32:44 +0000
Message-ID: <20261213173303.3561761-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This 2-patch series fixes event-forwarding teardown and deferred supply
cleanup in regulator core, split out from the earlier batch 2 series
into a per-component submission as requested.

v2 => v3:
 - Rebase onto latest linux-next and split out as a standalone 2-patch
   series per Mark Brown
 - Patch 1: embed supply_fwd_work and an atomic_long_t event mask in
   struct regulator_dev, unregister rdev->bdev first in
   regulator_unregister(), share regulator_teardown_supply() between
   regulator_unregister() and regulator_register()'s wash path (setting
   rdev->unregistered under rdev->mutex and draining/disabling
   supply_fwd_work with disable_work_sync() outside rdev->mutex), and
   serialise link_and_create_debugfs() under regulator_list_mutex
 - Patch 2: also register rdev->bdev on regulator_bus when
   rdev->constraints_pending is set despite rdev->supply having been
   resolved early, so deferred probing retries set_machine_constraints()

Cc: "André Draszik" <andre.draszik@linaro.org>
Cc: Douglas Anderson <dianders@chromium.org>
Cc: Hemanth Selam <hemanth.selam@gmail.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>
Cc: Mark Brown <broonie@kernel.org>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>

Lee Jones (2):
  regulator: core: Drain forwarded event work on unregister and error
  regulator: core: Defer supply cleanup on set_machine_constraints()
    error

 drivers/regulator/core.c         | 139 ++++++++++++++++---------------
 include/linux/regulator/driver.h |   3 +
 2 files changed, 77 insertions(+), 65 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

