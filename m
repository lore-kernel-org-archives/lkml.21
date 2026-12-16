Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400127;
	b=4/BkqkWIjA3w+weRP3dYJk+Sbcd2CaBmZDZeIvT7YfVen3SrAJ4tSGv6R5LpVSglQZmD
	 3JZDGPvefska90Cd+6E4vzN2rgbvjD1DGqOgsfSlQYbp+zEtjRm4red0XJuTp/Fl/sSu3
	 jiELTFfFWN+2UC+MZLPZKzqmWajMAp9B3Cr7K6fENH+KJU5IYCwpk3wKj8uk88mTMvtP1
	 qRPN6g9fzRhTCHVWxMDcNn5Xd0u+2rNOAOjFnWQuVLCneZQ9oCekRlf7en2ddq35Jsw39
	 EwF+EwFF3TIxufNi30fkzEMisYKEbo3zFSEKhiQQwMu+yZUS/WV8+7/zTdKbBaLBpZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400127;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XRP0tXUsLieepAy/p0LD1b2jN6fL8b3BH8nzQz5c+Co=;
	b=wtAD6nQ42SHec7/r+YL0NlvRGUamNjHBN3sbaK8iQXBVvl6LIMsQcYUCUyVtvyQOKTf0
	 AMzffpG+ln5U6NgDxstpd4bYAhmuxwaqJa4OUpMPZjWYFT2Rtc4NLdZ7XvUGSkO3RdZNX
	 4x/XV9MgOSZyAISmFdbylziqSxVKr2Z+8FY6gZw9WyBfCYg92E4HFvZR8VKCti6xNBLDU
	 XYqMcIMb6s+PqNm6GPYz/vvAnW7NQjEgu5WBPIT9mYFNyj7msA0FP8bchZDkOH44nb6ST
	 cpHXthHTVDXnbZV7UD1sn+KEd4V7OVgEI5WyTCde4KMy/Q83MJmoV7rPA2H+p0/wwvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=D96fM4d8;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68485606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68485606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=D96fM4d8
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id C5B353FCD6
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797400124;
	bh=XRP0tXUsLieepAy/p0LD1b2jN6fL8b3BH8nzQz5c+Co=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=D96fM4d8uqE1iSHv+8txQm26JiXKDrKxOype0Nz4yuwTpvMKGbEuBi5pu+20w7pCK
	 wuDGOlV65tHRFgSB+4IlCuekj9rjCAr0+A/InCHhAHSg6+FvcjEhf+BGcvY4+84ZlZ
	 NIp2HHAkinkdQCngpIqp3nhiR7mkpPGcLWJpkvC1PDJ/jPKs8lcAwKBSnk3Sh6hFDb
	 Vb3cJKnQAVZPlo0sqf2aJFeaVjjNCuPBihI39aGQouZFdxsueQXC/dUVojlnp7Di+l
	 MtqbIjBXOZJtPRJ/o2K7wBz5ftl08FbituqGI3hgumIz7D9mBsh5WxMiosXyfLQBNO
	 q2cgzxUBWQ7h3gYZgIzYJI7y3gCgdaG81npuzwV6qiaK7c0cwpjgMH9vKwngZ5hmk/
	 xlAogl9VdqSxCPanYsx6XtBSZosJLrfrlE4rXbcAKbmHsMibj6nT1oJOH8FYeXCrGv
	 o/osZ4v+LObHMKJ0thBnNlMrRvTPsNDlBPRqTaY1NMxfqSikszKGVrN9i6C2gnOf16
	 AznbejdU36hg/AOAkHHlqk+RA4BHKqFP+ZUeA+Cfz8RpHuqC/2IcPg3cZfgNWIsm2c
	 +RBnkV0qIWRCSFZCul+SLBgGrC+Y8OwES1tRiNNpBTtRGQq+9RNCDLCn+Kdtm/yczc
	 sX6tlnui1rrlpzmEyu/w5q0U=
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b55745994eso1597264a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:48:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400123; x=1798004923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRP0tXUsLieepAy/p0LD1b2jN6fL8b3BH8nzQz5c+Co=;
        b=0dyai4JADkdTlB1teDfA8Ywu623o2THvigdRHV6QQIXtoYgHOGUi2HxFE7WUJVg006
         CK6wD2Xcl9pI/4FDTLdEqNePmLSKn9V/eZtvqk4pL9W6+9rqOoR+ZlN27umDkCTblY7S
         oy9zE20DOIwjHogrLdeYvR+XRzNsyX0LJs29IM+3YD5BZ6up+gC3Emt2n5eWWiPTuvbJ
         rNCWffIyLyMT8A7R3N0utMkBYHblD6xcxQV39v+8Gumi+d+ZHR8CJIbPv8RZZHzfyNXZ
         +kVa0WekhKbpSfc5/l2ldH2Kk7kUSvSh7hoFjHXNP3XgBq/kTbwZODSjzloSG2WL8YHG
         oCpQ==
X-Gm-Message-State: AB4q+uGH11e3eLqya8UzihkYuJ9yTJzR0iBcsC53tnfkbNqoIH5nQ95U
	94nrRbN/zNXVh7ML94ZF2zVH0WUcw7rG3U588cFTNx06fQHNRtb2vefx2ptaoWuh9R0c/Sr4qab
	e/QBvv9cYtAjHruB/uiBTLB3rSuDUpVGNeYkl2smRaN9/yws8pTPzMYj7qQWnDj2bdcg6UyhF/5
	J6rxv+Eg==
X-Gm-Gg: AZFdTZenrs0nyB6mMNZFNOiMOTwCU4nqSw7ohRClX7MKilzssDZxmjX0Ubc/TTHoHW9
	oVx3i9qPiioZg68cP4fyPUD3E2f5lkNWCs9DMC8ak+P3PHj4KgPH9v5Z75hpSZitpu9kCveodFp
	0/Az5CUbW44lbWpkpcz7KDf49YNtc661JnKg6IHlX+y7oTUUaiWqRZFm+Wz59sa7qN1K/8iDOdv
	+ywJa87vdLk7zrn19qS0Ngm2pAbQTrhNrBxRmjoD/gaysqpoJcxOmtkv8BeSVjS8xne9EMhtWIv
	Rlo6jdjPPFxIBUN75BJULGsenMNF8J71ieSpAYQWPPUIJJ99E5rMkO3/WfQFItZrd+lzM72eMTN
	gsFYSSOmK+Tvs+NgB2madpLe/6dOdBEtR4dNO5GUQmps/KJGd5EUv7oWsPCfhZ0R8pZMXhrxz3r
	SmsrdvEy7GPYH+3WZX4g1CCl/vVAd0
X-Received: by 2002:a17:90a:e70b:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b94d20408fmr575936a91.39.1797400122718;
        Tue, 15 Dec 2026 21:48:42 -0800 (PST)
X-Received: by 2002:a17:90a:e70b:b0:3ac:9ad9:6afe with SMTP id 98e67ed59e1d1-3b94d20408fmr575927a91.39.1797400122313;
        Tue, 15 Dec 2026 21:48:42 -0800 (PST)
Received: from localhost.localdomain ([2001:67c:1560:8007::aac:c1a2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm13409145ad.76.2026.12.15.21.48.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:48:41 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v4 0/3] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Wed, 16 Dec 2026 13:47:09 +0800
Message-ID: <20261216054712.178992-1-chris.chiu@canonical.com>
X-Mailer: git-send-email 2.43.0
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

Some laptops wire the mute and mic mute LEDs to GPIO3 and GPIO4 of the
RT712. This series registers LED class devices for them in the codec
driver, using board specific properties in the SDCA function expansion
node. Patches 1 and 2 fix problems in the existing GPIO callbacks that
the LED code would otherwise trigger.

Changes in v4:
 - Patch 1: reword the comment and commit message, gc_lock must not be
   held across a runtime PM transition; there is no deadlock today
 - Patch 2: add the Fixes tag; drop request() and enable the pin in
   direction_output() instead; add get_direction() so gpiolib knows
   that the pins are inputs after a reset
 - Patch 3: claim the LED GPIOs when the LEDs are registered instead of
   when they are first used
 - Patch 3: resume the codec before taking led_lock, and take led_lock
   in rt712_sdca_io_init() and when hw_init is cleared on unattach, so
   the LED callbacks cannot race with the codec (re-)initialization or
   access an unattached slave
 - Patch 3: drop LED_CORE_SUSPENDRESUME, which woke a runtime suspended
   codec on system suspend; cancel the restore work on system suspend and
   restore LEDs that could not be updated during the sleep on resume
 - Patch 3: only restore the LEDs that need it, and only schedule the
   work when LEDs are registered
 - Patch 3: use dev_name() of the LED instead of the unset cdev.name
 - Patch 3: make the file-local LED helpers static and keep only the
   functions used by rt712-sdca-sdw.c in the header
 - Not changed: regcache_sync() on resume still writes the GPIO
   registers in address order, so an active-low LED may flash until the
   restore work runs; the existing regmap cache cannot order the writes
   and the platform this is for (Y90) uses active-high LEDs

Changes in v3:
 - Split the output level/direction ordering out of the LED patch
   (new patch 2)
 - Claim the LED GPIO lines through gpiolib with
   gpiochip_request_own_desc() and drive them with gpiod_*()
 - Register the LED class devices without devm at the end of init and
   unregister them from the SoundWire remove callback before runtime PM
   is disabled
 - Keep the requested brightness in the driver under a mutex and
   restore it from a work item after (re-)initialization
 - Read realtek,mute-led-active-low as an integer when it has a value
 - Use READ_ONCE()/WRITE_ONCE() for hw_init
 - Select LEDS_CLASS and SND_CTL_LED only if GPIOLIB is enabled

Changes in v2:
 - Check the LED properties with fwnode_property_present()
 - select LEDS_CLASS instead of implying it
 - Resume runtime PM outside gc_lock in the gpiochip callbacks and
   only put the runtime PM reference when the get succeeded
 - Program the GPIO output level before enabling the pin as an output
 - Reject both LEDs being assigned to the same GPIO
 - Split the gpiochip fixes into their own patch

v1 was a separate leds-rt712 driver:
https://lore.kernel.org/linux-leds/20261119055755.1714527-1-chris.chiu@canonical.com/

Chris Chiu (3):
  ASoC: rt712-sdca: fix runtime PM and locking in the GPIO callbacks
  ASoC: rt712-sdca: set the GPIO output level before the direction
  ASoC: rt712-sdca: register mute and mic mute LEDs

 sound/soc/codecs/Kconfig          |   2 +
 sound/soc/codecs/rt712-sdca-sdw.c |  15 +-
 sound/soc/codecs/rt712-sdca.c     | 453 +++++++++++++++++++++++++-----
 sound/soc/codecs/rt712-sdca.h     |  21 ++
 4 files changed, 424 insertions(+), 67 deletions(-)

-- 
2.43.0

