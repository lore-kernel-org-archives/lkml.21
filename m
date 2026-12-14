Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221031;
	b=SaZdlJaTubWNf3HtvJimRYaX818Pl6+WAlvONSCB9Js1fB0qN4Sj6gTELyUaK/GTlabO
	 /eTRC3kJlOAuVKm9eTZxUlUdtzN6P7NK4jOFHCti2pXJTBaeSha6yPn7qoMWvY9+4y8k2
	 ZSA7d1IvpJXgYlLlFIQ1YjW98mTZuhJ0HZH9+/7SVACg6MSSuJJmUXg5pA0qSSi24XLAW
	 4KBjfo1IEWRnCgFB0RRRVq72vgVWN0o2hSYfgtcslgmAJTi5e2aMVJZ8X952OHV17KYly
	 tEt4tZWYuTSKrr+bjaB68BCr6zY1v6YYd1wJWfL6ckOYO4VB23W1nfZEuPWOkw2EKpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bKkwlvPFQISXDZXfCPMwlu9FZDUFu6qsNXVW7YanNVg=;
	b=kcj432E6ZUXS4Eyvmf1b3EduARqfAA4uCtt69iuSkw85gAAJ6v1Z+U24Rl3Nk3b0Wequ
	 YzdxxpOys6vJuWTotMuP2RKyZzvEUnxImWg7rsfuzmd8V94oD7c+T44h6K3PekCLziZAh
	 EnHQd0OR+rcjUPp01WzWoOe8/TVo6NClVVtqbYstyVDxF1pw7u0nUDPe8RZwaGsAINHoe
	 UcJL5BGeSpTf/gQNTra725wsf6PeGRokHmwGi2rIgE278mwwmvmwTgD6mmB8LzhYI9PBU
	 FQHyroCDea0O7QN68t/3LYRCSgEbBPjlqTn9BFUkpD2YpilraxINOax8B8e3FKP6t6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=HA44Opgw;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DFC606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DFC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=HA44Opgw
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id DE9CE3F16E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797221028;
	bh=bKkwlvPFQISXDZXfCPMwlu9FZDUFu6qsNXVW7YanNVg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=HA44OpgwREk1gWoD/d14Y7HnwhLudjNotHgMHrA8b3lqL+U+r5ZuzM7Xo2Cewbs+S
	 +j4lKxT7gi9mCX5Cubjzl5PX2Gzi8SgVKO/Py9md0pDDOnaFHaaONF1E50xJDCoKzT
	 bvts2+7BI5AutvqiFmx1W/F2qSIcmrT3PGHu4Rb3/5A4BCTF+R6jgNEqyi3g0YWZEE
	 HjsYLRHw15VxxFNB5E+t5e90fieJDaBaHhHbtc8V+iCQMKEL2zoZUdIcdgz8deshah
	 PCZs3QdjXP5oPZPykOJvRXNaPhvichwr5VS/lHw9jt0bWAIWlrpqvBwUg3mfMrX21t
	 bk+3On0smjZmkpB+IIov0k9SuPUAENJ7GWpw1m+hgbUbL+0FjZ/r2mdPsz6F/VbnBf
	 nrWUPa8AZ3KUwazQ86HpgmfAF0379r+QHLfnQf5V591QxosBgKKTzJOriy6FoCctFp
	 gkXUHuArGHMWflJnC0zPRy28WYwmVpPXAF2zzxZKsww3ZouDZeRu4NYC9vqIdlm8k2
	 iE04AsV4RqovfIDTU1YkBc8Y5jbqUsqrYrgVLqtGi+nEpcE1fUe4PFGJ7jnQbrmAZB
	 pNJREC28s/ZbqiBupoowGRgyQNrs5BE7uU40u+pwAo9coxNNYytPYAp+8T/+tkCsZB
	 5/2GPTlQD6OeJ41MCT/qBBeE=
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so5647819b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:03:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221027; x=1797825827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKkwlvPFQISXDZXfCPMwlu9FZDUFu6qsNXVW7YanNVg=;
        b=aR2F2J3nWjgDS5GTQA5HRgYITko+bWGZdZ6F00g8S8ZpyAhgBlROwLzkJnIgqBydq+
         b6XyEOLcT3Qt98N9cox2dvd2RAC8Ya2FfSoOOqBnTnGirqdPNotnrZ1JGWbfVQbqODIe
         wb1qwshTTqY/jnpUGa1kRNfSos/X4QAiH/ufCwzyca71Q9vBxzcvqC8IqBCE44d171F0
         SmxD6I9frNCsHV8y47vHTcw/4JJj7DV4IoUjUpxTbE3QwDq8rxSDpftOGD2wmVfxcfFB
         LSexj5xqDPSBFtppgGsGzEPWUdpgyd/smWE2OxChC78IHAUprUkF4vJzCmlbJWqnWRlg
         J+WA==
X-Gm-Message-State: AB4q+uGLWe+jzhQKN6vB7k/seeX/rfafBwaqQrFX4+UXcKtCRhJ4lgwA
	FfOG4t5z52HxxcAUaca8RQNKNTvp4t2bTxFKz0BrAk/rBrF2bb888f55rnwQJTXzqEw9fcjzESF
	osZORneVmXaKSUqRdFQEKQ/nKy4taXVxAveZ3XoEolKIVsG121OkCviGbh3+zXaLJM2W7Ng3wb1
	q9FJBZ0g==
X-Gm-Gg: AZFdTZezEmgyWKUk3mkNInETBomBc1BA67shTGOTLXTtLKcb/zXDwdzVyLW5zxtFRWL
	4TMKSv/5sXTs3lDU6GdJXhrXb9D+ATtE7l4srPKkhPM1zJL7hRVliykA6dB/VVn09gYcAqFN0k+
	CmOKETsgniEIQiLpBJjS3NKY87yPflho3Uy1XoMu/guP4FoxQV6woQrdmdPe/r550+05jrebsMc
	qj4XW+WO1wiqlukN+rFjRwyFgwKF254ZMqvNF/lTzY6LnVAjOWRseWEzf8M39uICv9DhRxXo4eX
	TbSJzEUIz0+3PseTdt3tT2ky1TkAAZaIfFdIW5Arfs0uP/hB7fjpK+0/lQmvfuoCaAepJutVXdi
	/PbbjkZqP4PFEO5Mkcv43flA4zCp1I6stmu8TIDECS0NrA6B2ZpznPv4Wf7Tw0TzjEOvTZgaV3a
	EMM/oUTL/df/eyOvRRhvi2lHlH5MVf4AWpjhhwKlZvWXI4zOOWIns=
X-Received: by 2002:a05:6a00:4b0a:b0:8e3:9554:7012 with SMTP id d2e1a72fcca58-8e9e9dec92cmr3770567b3a.39.1797221027305;
        Sun, 13 Dec 2026 20:03:47 -0800 (PST)
X-Received: by 2002:a05:6a00:4b0a:b0:8e3:9554:7012 with SMTP id d2e1a72fcca58-8e9e9dec92cmr3770554b3a.39.1797221026883;
        Sun, 13 Dec 2026 20:03:46 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea451741d2sm2228840b3a.34.2026.12.13.20.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:03:46 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v2 0/2] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Mon, 14 Dec 2026 12:03:38 +0800
Message-ID: <20261214040340.3048851-1-chris.chiu@canonical.com>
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
node. Patch 1 fixes runtime PM and locking problems in the existing
GPIO callbacks that the LED code would otherwise trigger.

Changes in v2:
 - Check the LED properties with fwnode_property_present() so a
   missing property is reported as -ENOENT, as the property read
   returns -EINVAL for absent and invalid values alike
 - select LEDS_CLASS instead of implying it, fixing the unmet
   LEDS_TRIGGERS dependency warning when SND_CTL_LED is selected
 - Resume runtime PM outside gc_lock in the gpiochip callbacks
   and only put the runtime PM reference when the get succeeded,
   avoiding a deadlock with codec initialization and a runtime
   PM usage count underflow
 - Clear hw_init before disabling runtime PM and stop destroying
   gc_lock in the SoundWire remove callback: the devm LED class
   devices are unregistered after remove() has run
 - Re-apply the remembered brightness with led_set_brightness()
   so the LED core serializes it with concurrent brightness
   updates; the driver side brightness field is gone
 - Program the GPIO output level before enabling the pin as an
   output, so active-low LEDs do not light up while the pin is
   being configured
 - Reject both LEDs being assigned to the same GPIO

Chris Chiu (2):
  ASoC: rt712-sdca: fix runtime PM and locking in the GPIO callbacks
  ASoC: rt712-sdca: register mute and mic mute LEDs

 sound/soc/codecs/Kconfig          |   2 +
 sound/soc/codecs/rt712-sdca-sdw.c |   8 +-
 sound/soc/codecs/rt712-sdca.c     | 245 ++++++++++++++++++++++++++----
 sound/soc/codecs/rt712-sdca.h     |  13 ++
 4 files changed, 236 insertions(+), 32 deletions(-)

-- 
2.43.0

