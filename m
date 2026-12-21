Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839115;
	b=0RmQmkFssgc4dwd7/7A9hMLKJAfh05oaJRLErlzrj2mSrptS18KOQle1HdGxGTq3KuUP
	 hJjjfOf1OwKWOhlxm9uOYVxhg2lToM5vFJsBDuOLSfrSTD7IiEAINZWBapQNRKD9LjAlT
	 mEbuElsjNO9DYlU3wd/tKMBpRB/CExLyCMjhKewsx7SiOmdHqNZNr9NlD6gEsD7PS77Su
	 c4DyEqQbNkqvwyb9ZOG4oTHZ/w9uzMZ4cx5XGTwLWPyrudEHC2tklA15W0HVZfUFnmJTc
	 z5QLVHeJZlCeubV3qw6JdmZ6m4o4veBikY5piSHqpiVzLJ6Ie7mGSFNO9HYi11OGu+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f5+2SKcqcufCiG3aB7J3RSmzycdC2gcS3GbS9WT++Z4=;
	b=L3xo2/vrnhVonFoUBQ7FV0UyPACdX1ImX7e0ueFYkBh2X/++AhbahhwxlaETedAqqRya
	 e9XQJWDT2XWHHmGibSqA+hl92c9OtNBqYMMG2o71DhOVeSVEu2hyh+ypqDcFZbNIhDvYb
	 8QNFf5kdPQ3rf489RGubyYEbGzSwVHwI7RZOjGwVqyd9iqo2qks1FtFVEqmpJiCJfnW2U
	 8LEJQeL9LsgUfWDTCnbtA2propYnGBlClSuZ3yFu67B5Q/Dw4IAJtcrGEUIYFSE7iTvdg
	 vZYV8EzxeDWDSQUUiEpDIYytZFWJxpbGvEb8yD/c5Q2kb6/wdu74dvNk8K4sQwXlQWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wub64vmt;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B103E606A337
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B103E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wub64vmt
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eade3d8aeaso469576f8f.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:45:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839113; x=1798443913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f5+2SKcqcufCiG3aB7J3RSmzycdC2gcS3GbS9WT++Z4=;
        b=Wub64vmt8il4jw1S2yEYYtPa5QSTY6WFWXpX5mLLY8+otBzPevzxVGrqkPHD7bJWso
         fd7cg75Gz4PAWOWQAI4zmUI0gTccMiIB30qPMcmYJKVL052rzJy8leTUL7Vhu0QXNihk
         b4i4wZBM27C54KFakGmbmUlErN6lL3P07FEMd9aa5lixr/VDUJhzhJmi6aXwwk9WNiA6
         QOXJS0prVzIByw6fxHEDYQgxW4/LFB8UEvdKuky/TvSp06uf8JEZ8Mi9DItExHTkM9XT
         wwqpqegLYTnigAyBuMGmGR0X4HwJ8TZgdt4Dwby/6xoW3Ko0ITawMVbwlRWxhIjga8Zy
         VX4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839113; x=1798443913;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f5+2SKcqcufCiG3aB7J3RSmzycdC2gcS3GbS9WT++Z4=;
        b=rDiasl+piYLp/63Cac0ohO4M2oxZ7M0G54OJoPdzELfCEsDQVSEm4C2Vguy6WloVhR
         ep8JLqXSjBEHW1f7vmnRFXxUhrcO6qRXR5yf1yRvajfyd7X8mIIeqfhWASJh3cMGYPmO
         FwWOWUAJWwOUzBEeZv8TkqSgHY0gJV0p/Hc9UNLUUN4i67rUXvBP8U19SlDvZPPbHHBo
         iSG5YNW1PLbZ52vER6c3ZzWat6nA0yiYf6XMWmcbbOpa4fTUb/G4vQHjenAlQz7zEi3E
         U7D2kAsI3TLA1J/eo76yrn3dFQ2KbFBSNJ4eeutGaV2ErO3/bLP1CyPqlBximIBWJpe9
         ElZw==
X-Forwarded-Encrypted: i=1; AL+hErHjmNq42KNfuwd5KfAbPqEIT2qPfIgPwdjOjaKno/GXQsxY8IklFFY9WSTKYgoEVxPjOi+xrAJO48Pj7EU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj2KT4ljyvvkCINQl3UL8I9o2zBhlnxXObAhSiWP5w3h0mOgvw
	sb+sLVTWSzT57sG1QZIlyGltZydRvwXtq1scZlkXkpJu9KAvl+Rse59X
X-Gm-Gg: AZFdTZf8IkGQAck9TpE3aoNocT66bFK54zyLT1FUP6ZAH2Nbcm6A3vN3Dg6V4nz8Sak
	li3CMhx1Qir9RKjQ8hx+jooHC2z2zmhciJQuLWAQEmPBoCwpDuabGhOYfMFp0z9Kxxe/nD9dDbN
	NOJO6r/vrzYQsSXXO2CzafRsucvTxMVBMUOyYzd3TQeDh8+s5v9h/X5mHAU4hAC8tK2Gbsk5TGh
	kNmNsSufng4Ke2r6OFoH/WGYjC6Y7SsQozBHTPg8rU2JPLBfjwHDRZwcpk4JbqKbuYgIyF+UICm
	9G2g8hESFcDU7WuxYuZrPSRwpg+3KK2tegzU24eXPbrTIFen0cQeOgxBvqCucmaE2mo9vPGhOWp
	qxOiSx83jU8te+0tNtqHNv/Va3EbB7sS+Nd0fyzdpbtUVE7mkh7BDbW3IlAzxmfbkYmCVtXsFAz
	4wVWN6ciNYpwWqZa8zN9JhI3J395/6oQv6IYMLljjm5i5WCcMnBrhTRMoA+IoGx9WRgoxyPRtLa
	KpeUHX35r+rn+c4jShdndGZjY+XPNK/Mc9vf5jlwhfVF3vbGBdLiJVSWGCRkbUDp0tS7RMTy+DQ
	BqesSq7i/uEySKr+HPVoHWy1LBrJpWyApLynTizlyOpexf9HLBfpJHUXTq4JDKY5clFxx40bfj0
	5pgLfkrzlexaFDGLLBLt0aWkUwhJkFmtvk5ziVf7M2lW078A4F5xkXaIIPeNDleBsOMJfICweA1
	fedeoC004UbwDUtLeIE7s1o+hl/FFbGsM6KlZy0nO8fx5RBsbpVnetcqY5Od13CC5fZOVAnQw0K
	TG9SAlHg8o+d1LCkVTpy7yDv7ogof0Y0Km9K11aeQ==
X-Received: by 2002:a05:600c:2e49:b0:4bd:8d8c:26c3 with SMTP id 5b1f17b1804b1-4bdb2535cb0mr68160305e9.1.1797839112947;
        Sun, 20 Dec 2026 23:45:12 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:12 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 0/6] wifi: mwifiex: WPA3 on 88W8897, host MLME roaming and reset fixes
Date: Mon, 21 Dec 2026 16:45:03 +0900
Message-ID: <20261221074510.27297-1-antoine.pichot@gmail.com>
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

This series brings two things to laptops with the Marvell 88W8897 wifi
chip, such as several Microsoft Surface models:

1. WPA3 (patches 1 and 6): the laptop can join WPA3 networks and offer a
   WPA3 hotspot. The firmware of this chip cannot do the WPA3 login
   (SAE) itself, so patch 6 enables host MLME on the 88W8897, letting
   wpa_supplicant do it. Patch 1 fixes hotspots that offer WPA3 next to
   WPA2, which devices could not join, in code that every host MLME chip
   uses.

2. More reliable host MLME (patches 2 to 5): switching to another access
   point sometimes failed or left the laptop offline for several
   seconds, with WPA2 as with WPA3 (patches 2 to 4), and the kernel
   printed a warning when the driver reset a chip that had stopped
   answering (patch 5). These fixes also apply to the IW416 and SD8997,
   which already use host MLME, and to the SD8887 with [1].

Patches 1 to 5 come first, so that enabling host MLME on the 88W8897
does not make WPA2 worse on it.

The series applies on top of Sebastian Lucas's series [1]. Patch 6 needs
patch 6 of that series, without which this chip stalled for up to a
minute when the AP disconnected it.

Tested on a Surface Book 2 (firmware 15.68.19.p21) with wpa_supplicant
2.12.1 and NetworkManager:

- Without patch 5, on v7.3.6 with the linux-surface patches and patch 6
  of [1]: WPA2, WPA2/WPA3 and WPA3 networks and hotspots, roaming,
  suspend and resume, and about 11 hours of normal use. Each patch gives
  its own results.
- On wireless-next with [1], built with lockdep, KASAN and gcov: about
  290 switches between access points (60 with a test-only module
  parameter that fakes the firmware error of patch 4), suspend and
  resume, hotspot starts, a driver reload, and 6 chip resets after
  forced firmware dumps. No lockdep or KASAN report, no kernel warning,
  and every line the series adds or changes was executed.

The series builds on wireless-next without new warnings (W=1 on x86_64,
i386, arm64 and big-endian ppc64, and sparse on x86_64). I have none of
the other host MLME chips to test.

Problems that remain. The first two come from the firmware or the access
point: the stock driver, where the firmware does the login, shows them
as well.

- During a download, the firmware sometimes refuses every association
  for about 2 seconds (1 to 2.5 switches in 100). Patch 4 reports each
  refusal at once.
- Some switches take several seconds because an answer or a key message
  from the access point does not arrive, or the access point refuses for
  a while.
- Three times on early builds, one with patch 6 alone, the wifi stopped
  passing data until a reboot; not seen in the 20 hours since. It may be
  the firmware hang that [1] avoids on the SD8887.

I made this series with an AI coding assistant, Claude Code with
Anthropic's Claude Opus 5.5 and Claude Fable 5.2 models. Over several
sessions I asked it to find why the laptop could not join WPA3 networks
and why roaming and the hotspot then failed, check whether fixes already
existed upstream, then write and test them. It wrote the patches, the
test scripts and these messages, and ran the tests on the laptop; the
devices that joined the hotspot were operated by hand. I reviewed the
patches and the test results.

[1] https://lore.kernel.org/linux-wireless/20261208-mwifiex-host-mlme-fixes-v1-0-ed6d16639549@gmail.com/

Antoine Pichot (6):
  wifi: mwifiex: configure RSN in the firmware for WPA3 in AP mode
  wifi: mwifiex: leave the current AP before authenticating with a new
    one
  wifi: mwifiex: retry and time out an unanswered authentication
  wifi: mwifiex: do not take a firmware error for an association
  wifi: mwifiex: finish the disconnect when the firmware does not answer
  wifi: mwifiex: pcie: enable host MLME on 88W8897

 .../net/wireless/marvell/mwifiex/cfg80211.c   | 75 +++++++++++++++++++
 drivers/net/wireless/marvell/mwifiex/decl.h   |  7 ++
 drivers/net/wireless/marvell/mwifiex/join.c   | 21 ++++--
 drivers/net/wireless/marvell/mwifiex/main.h   |  5 ++
 drivers/net/wireless/marvell/mwifiex/pcie.c   |  3 +
 drivers/net/wireless/marvell/mwifiex/pcie.h   |  1 +
 .../net/wireless/marvell/mwifiex/sta_event.c  |  5 ++
 .../net/wireless/marvell/mwifiex/uap_cmd.c    |  9 ++-
 drivers/net/wireless/marvell/mwifiex/util.c   |  2 +
 9 files changed, 120 insertions(+), 8 deletions(-)


base-commit: f5a117028015ec3f135673e3c2584df4a1c9a238
prerequisite-patch-id: fa67109480a3b51b5a73c2de7436d5d890ce628a
prerequisite-patch-id: e3ca0c0fdcf466b0d81aabf1ce5d52054f17cd0a
prerequisite-patch-id: a3d671934f1aa0268e8ab2c610818e87e86a639e
prerequisite-patch-id: 6041140b07c11939cb1a90846d379ad597b468b4
prerequisite-patch-id: 477fb737443a7fff72190990209202789ddbf8a9
prerequisite-patch-id: 554cbcffab93edbd538a186398bb5fc6bde8b7c1
prerequisite-patch-id: e789ccda079cbceb28009f3f260e5e2ea73798d0
-- 
2.56.1

