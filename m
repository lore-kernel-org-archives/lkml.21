Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138235;
	b=jDNVQXIPPCQB43SNc0N1dD6L+NXBA7Y9XuTTO46oVvHNBgXebU1KsLFCp4IKMxSTb5XD
	 UQaHfGOkrjFnDHiZocNoLXZvbLHkcyjdgEhLII5MRf4U37mwW1dRrgeIsIzEYU1tARC8W
	 bF+uG4HvyYqXV2kIaLjkXY7XehJOrDsXX+mgHKopQrtzapcZrs/yx92XwJmPjNCebvQwP
	 rP6VaAj3/n85pB8GhDHkditDMzSSYupd2+0hWf5rd76kTdEh91PceM0sDZj7RknNSNsl0
	 zqj7/rFmo3VStepbevCjmZNkMl0gmLzXrYNgcRnFJi7YLYpRp5bimbJ2vwwEW/+XJoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zRZwCKEARULniHn0cgLtaKVzAGqKsXKOeoWPoAS24eQ=;
	b=x/WZSoNJL/Qd8E6i0EE4Lnz9BnbvDMtc1APi7JuNzs3Ipjl30V5OmqcfdPbLlqX8HuPa
	 inR7PITCKPshG2bk8YNLT+Ndg05+VvBzZT6Ww2TTthA2THJX9qaY9vUgSQRJ5kMin9di4
	 eqtJ9vt9aIAdgBYFAQtiyN7rZOGOm+axi/Sk7d8jutVqb4IPEkCp4+G6nAPrVPEVRlITn
	 ksTXZv3qj8Q3H8olcFzDGKBDrpjPRn3gwqkj3lAMnix9QQ359/NJJPE4uPU+z9JYA8wYD
	 KlwHX2rDxqowPrmFguyarzbTeUiBDK0y7N/XCCpjeTPYMdbyCeYhVGmcuaf6DAb/7cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Jqt/ynK4";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D731606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D731606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jqt/ynK4
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-864199c81d2so1290943a34.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138234; x=1797743034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zRZwCKEARULniHn0cgLtaKVzAGqKsXKOeoWPoAS24eQ=;
        b=Jqt/ynK4Phz8VRkyC99+CREX0koxsKcAiFuR4dMx69MxZtf/yd5dqrBNtQK5RIf0Rv
         UA6BnqiNUi8z7abInfQNeVWalDiprOUJtvsMpBgiI2d6iF/GdglcDad0t1j9Xym2e4rk
         PjtoLF91Wwbj/iTRLjvzrQWbs5FXcpYhZwPtgt9yO5c+VO0lQ8GwIwrx+Hfz6FUsb0Mm
         xQqddJpHMGIfMF9DYkPhxevM76PictplzFQSC4so0KNJMKv9aAWOcJqvlYenj9n4GKoG
         1FyoWGlDK9Kqwm2qAGCRiPfbcPRuTBm9+9yQO8/kCuqXw9nWJZhac/+M6zK9M/lLIMKG
         3WXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138234; x=1797743034;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zRZwCKEARULniHn0cgLtaKVzAGqKsXKOeoWPoAS24eQ=;
        b=sagx98dEvgrVmnYHduw7e1z72rBe0T6TyJ2TBElATu9+AP7/X8kgH4AKiwBmnt1C5x
         Kd1OEKsw+KJnqYwWKLnKR6QWx7nMZcqs/2vCOwyjcyZ5ptl+4PhDOYmcPTzElwlapsni
         FwEYUa3jVgzNa6da0aPoD6ye2I05VdmYrWg2xrn6Tt2L5tg6kIae3/mTWwcqrjttcBTj
         2y5DMyvkN++QARbYu1g9TH1JTIiCFNIBHAF6bu+kPY6F5dM8T12h/Da+KCb6o/98imUU
         sjD4UOuQTGqEocci3gVGpyaIJG54W0b57dDN5hVERI73h4XQX5/yaNIr7q+oMovVmeug
         DFsg==
X-Forwarded-Encrypted: i=1; AL+hErF7A9RMy6WnsLKnCz9UypKJ7hQFBp6kwIQbwpLDUMQXwZBonZLFWi0nKHat+1yPzLue94r0opgxpD47scY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Ng2S7Ei0gF4k10qNYRRGGoqQ8DTexzRBVI9/cFTNjwLa8NY1U
	X0i2GZ5om8MsOXdq+yP2cdBzLsLuc7wA1u4nuU5rtCV/MyhjVc8y6Bx4
X-Gm-Gg: AZFdTZeD90zxZ5Eq/BFhfZGrZ+AzqN0uUB5+Hm2mfMf9kugjmpazUD5Xxjz53a49+BO
	46JMBNbspUWFQcuECUnvVUrZFe0STZKyGQtjUfoeWzeZk43HGtji6t3R97I3xMFwZ+qWaJAPPhU
	uwDViGmrEGmSrL62vgxWMP7YFGwMsT8mX8MV8ZwJHQnn4BEeyRQbBzLISBT2Rg/mIJJ4cD+fy7r
	uEfDuWEvGK78k6z6OPqe8AaMbu0j78E9Oz/y5FZfrlFuH2v3mYsjCIE4Eeg0nL/T+6Rm0voSWwS
	4wHr7lEbwSRZgyV3FU7gtG9vWAmcqGPTP0fvgW4bR2P8+yaBx1bO58D5859qCkrGqG3imRTxdu1
	vqoN3ANpwAx2AwmLnl6kNuIvxWYD2T4CHSj93M9T4xEhyQlXyZB9Cfk1q4zFOfpWjgaNNsC20Uz
	rAMK6sNCnEEL+hkoNHX53Uva/EOQRcPH5WKHun1HdWZCPL1KvDKVtxiwrkgMELw/IKr+BhnkFGB
	+IdsB3IV1vwGwFv6x9iLlpCsHtVmtAogVJStnk0UJfxuVs7M44z4foU+LV05jdQo63RYpzRzW0E
	ETXb9s4KlKN3Ekll3pwRsj5JZkwN08iL7uJgNLqDKhxdrA==
X-Received: by 2002:a05:6820:c91:b0:71a:fd4d:d61b with SMTP id 006d021491bc7-71c623a45f3mr2420267eaf.46.1797138234011;
        Sat, 12 Dec 2026 21:03:54 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:03:52 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 00/22] ALSA: usb-audio: Audient driver and iD14 MkI support
Date: Sat, 12 Dec 2026 23:03:12 -0600
Message-ID: <20261213050334.4145299-1-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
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

This series makes mixer_evo, the EVO4 driver, the shared driver for
Audient USB devices, and adds the Audient iD14 MkI (2708:0002) to it.

Changes since v3 (sashiko-bot findings, agreed with Christian [1]):
- New patch 22: restore the cached controls on resume. This also
  brings back the FU 12 restore that patch 21 drops.
- Patch 16: correct a comment. This is the only source change in
  patches 1 to 21.
- Patches 3, 8, 14 and 19: clarify the commit messages.
- Patches 3 and 8: add Fixes tags.
- Patches 1 to 21: add Christian's Tested-by and Acked-by, which he
  gave for the whole of v3. Patch 22 is new, so it has neither.
- Rebased on sound for-next 443056e0eb0c.

Overview:
- Patches 1 to 4: Christian's four pending mixer_evo fixes
  (Patchwork series 1193966), with small changes agreed with him.
  They are not in for-next yet, so I carry them here.
- Patches 5 to 15: rename mixer_evo to mixer_audient and extend its
  control types. Patch 5 adds me as a second maintainer.
- Patches 16 to 19: add step sizes, enumerated controls and the
  iD14 MkI tables. The MkII keeps its generic controls.
- Patches 20 and 21: merge the get and put functions, and replace
  the generic FU 12 control of the iD14 MkI.

Tests: Christian tested v3 on an EVO4 with 7.3.8, 7.4-rc5 and
sound/master. I tested this version on an iD14 MkI with Linux 7.3.6.
After a system suspend that keeps the card, the driver sends all 69
cached values and no control value changes. With an injected write
failure it stops after the failed write, as intended (tested before the
last rebase, which did not change mixer_audient.c). Patch 22 is not
tested on an EVO4 yet. Each patch builds on its own with clang, and with
gcc and W=1, without warnings.

To follow later: a fix for the race between the status interrupt and
the value cache (see patch 14). Other USB mixer drivers have the same
pattern, so it gets its own RFC.

Tool use: I wrote the iD14 MkI patches and my changes to Christian's
patches with an LLM coding assistant (Claude). I read and reviewed
all of it, and I tested the series on the iD14 MkI.

v3: https://lore.kernel.org/r/20261206164605.3509988-1-mrwillporter@gmail.com
v2: https://lore.kernel.org/r/20261130164428.2930348-1-mrwillporter@gmail.com
v1: https://lore.kernel.org/r/20261019230159.834954-1-mrwillporter@gmail.com
    (a separate driver for the iD14 MkI only)

[1] https://lore.kernel.org/r/20261208030042.3750404-1-mrwillporter@gmail.com

Christian Ruppert (16):
  ALSA: mixer_evo: Remove double end marker device list
  ALSA: mixer_evo: Fix endianness of boolean inversion
  ALSA: mixer_evo: Add tlv for mixer channels
  ALSA: mixer_evo: Add missing snd_usb_lock calls
  ALSA: rename mixer_evo to mixer_audient
  ALSA: mixer_audient: explicitly define full control names
  ALSA: mixer_audient: clarify USB control message definition
  ALSA: mixer_audient: Add length check to USB transfer
  ALSA: mixer_audient: make USB control transfer size configurable
  ALSA: mixer_audient: Allow arbitrary boolean control values
  ALSA: mixer_audient: Add integer range checks
  ALSA: mixer_audient: Add control initialization at probe
  ALSA: mixer_audient: Add readback-free parameter set
  ALSA: mixer_audient: add control value caching
  ALSA: mixer_audient: Create matrix programmatically
  ALSA: mixer_audient: Unify snd_audient_*_set/get functions for
    different types

Will Porter (6):
  ALSA: mixer_audient: Add a step size to integer controls
  ALSA: mixer_audient: Add enumerated controls
  ALSA: usb-audio: Give the Audient iD14 MkI its own mixer map
  ALSA: mixer_audient: Add Audient iD14 MkI controls
  ALSA: mixer_audient: Replace the Audient iD14 MkI FU 12 control
  ALSA: mixer_audient: Restore cached controls on resume

 MAINTAINERS               |    7 +-
 sound/usb/Makefile        |    2 +-
 sound/usb/mixer_audient.c | 1218 +++++++++++++++++++++++++++++++++++++
 sound/usb/mixer_audient.h |   13 +
 sound/usb/mixer_evo.c     |  505 ---------------
 sound/usb/mixer_evo.h     |   12 -
 sound/usb/mixer_maps.c    |   10 +-
 sound/usb/mixer_quirks.c  |    5 +-
 8 files changed, 1248 insertions(+), 524 deletions(-)
 create mode 100644 sound/usb/mixer_audient.c
 create mode 100644 sound/usb/mixer_audient.h
 delete mode 100644 sound/usb/mixer_evo.c
 delete mode 100644 sound/usb/mixer_evo.h


base-commit: 443056e0eb0c52be46f7a54fc0e436d6cbbde09a
-- 
2.47.3

