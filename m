Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754248;
	b=hRTDh8DSl4WYI3UThGRZE3y5Hxt425TI4OfR1DuHl9WtbMYtVku9BLGo0Dly+/lq6OjG
	 UezdWUIvpOZl9SrVtBYbMioX7dWQtvZyyv/J0qOuGKSLy1/CrTFWt6X7FynFdjQx2qjNx
	 N9iJ6icdv+7YVvA0DOAtomzfsFz2KbaFwfHlEZ1+8Y433802bZl1pk83PY2YfIVKEWaaj
	 /Wbmtlzw4g042YOadmMwjvg7QTKawOafIA531p2sEiVfsiGLltx4HPJNbF0SryWrrbxHf
	 sQat8GlaWPIMpRHGEubuvHU3EoxFXEjRB7suBbiqLbl/EnVdZYpv+jIGCFX71KBvZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X2kVNyMjXDEQRqNPNaaBVhgCWoxwclcqUNkFbfyXl0I=;
	b=sb8RUSDunTS7mye7duZ7ly4aDv7EdzM19EmcRDn52E2dc94PFsFxR1caKmM3fbCG0xBV
	 lf46nRUahIRW2JrsJAuNU6bh3dk6w2xcn/aTLPVAcX3rt/cWLf8nwnOCIe+nvJKD3tCF5
	 hmLSY0SFDreSyh/LV4hRFmEMwfda2a7rVDg18iY8s003tTzZ3aFbh6P3SzfK1g0kyhuiu
	 u7BH4mm5v3qwY7BbksLGswJTbh/ufIWSsUA5VGfYUyT7ZLxKHcKF9/HernwwDo4n3n6xP
	 asA25EALqp+c1mewiVG2bsUD9sktR8vzzAIcew1Hz6FX2URlUjHbpHdLhJdT8wcTmZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wkennington.com;
	spf=none smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qXqhpmUS;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8FE606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qXqhpmUS
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e07f81c279so99784b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754247; x=1797359047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2kVNyMjXDEQRqNPNaaBVhgCWoxwclcqUNkFbfyXl0I=;
        b=qXqhpmUSsDxyPHsmd+mXBsFiQ1wE/VgKWPbY6vPKd4dAqgdrN9cty39V7YE/1uQTUP
         zLZlH3jDcN5uCQpQBJTGSmb+i6YDUwIL6bFaiDvyQwfnlYH3i8m/Hc0dDvoQkuC+7Rey
         OoHtW1vqFwT4exZ4RB2733IiYlH60c5RWa/9FTYcDgWUHvmpTpV09pm6uRuS4IZk4upF
         +HrvqnbSi9m9E0JTTUdgNFvc4HB/iWn3a4GDq+juUvZ0b0OhAIZsimMNXIRw/5JfqMq3
         Ki/BDBJvCNZaUZ6fo07+YbGpIqMKo5zEND2huK5y6KXTVe0yVnsi4ilp7Hhc4dGA+VpK
         rnfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754247; x=1797359047;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2kVNyMjXDEQRqNPNaaBVhgCWoxwclcqUNkFbfyXl0I=;
        b=iUdUmGcrDvikLnsYYL9MiMDgAchHuUnnu2d/bW13hHyGjbOcT0fkBlC8nCz1U5vKmD
         D8Q/N4dCWetias3UAFe++2kwRuIU8eIN1JB1lD8E0tjaPoCq2XqP3205aP65qhN/pd1M
         Syv6aysZLijOLGMVRiahKPneRb+a7OT4pXqJpV8iRpQYfptZlq8o5YeCB7ar3DEPdBnF
         YSJ5eDjVvtv5GqaRvFpJHQIdBIj6n69pX8S2iBbiO4OHG318nquchDwAKnWCMV6aLTLs
         SSZOuH+aCswXqJ5ZWDy1XipmDk97J7a56xsrJv4fgBDfANq3E59DzHpAWEzLpxCG8G76
         ptHg==
X-Forwarded-Encrypted: i=1; AL+hErFSTyO56YawQN29X7kROI0hBTE3I93D9PqH7dycCRtd4KIxsCrfsSm6enPJ1qTYKbvJtrUVzaNeHhJOsCA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsoGxIJ51qRnhyKk5dFaECMIdExCox4tcYLquyB74SlpB46aWz
	mJP28fdDiO5MabJGAUfS3x1q0xK1+hhoFPTNU0mF4gHNo9wbyoXkDlLCmwMXHVByN3U=
X-Gm-Gg: AZFdTZeFS3K4x3BNPG00jXTNgYzV0k/5ktxq/0CFt+zCQKmFldxLjs8/lateOyiSJfT
	iDGtMAKEm4nt9dWpUwlUY9ei+RABbrWMzD6RsWR1rjN6G/e3ZOk0A64HO+dAlIeut8SRmkWWaFQ
	rU9HvOO/kGyEmYPHdpNs4RTYH0qUdvQm4zoSEKH20Jmr0X2bceGQB/iAfCFo5aaXklWa0CTGnyV
	XMLW/OXFm73Weo5lMZ75YCkk+l3c4A/9vUM9/b+LjeUjSyQ+XUfva8hGViXO9uolaQJINx2WyJe
	a6ceDkR8iFeGXovQ7Bc1miKbafzWtCR67Q9xdzWSRQsKsIUZJITh6tyrGiAw/3kf7S/lz6OfDp7
	7HGQebYIuHHFAyh4DCbFBRAKnzoRRWMEB1yFvjTUzrQg0/pusOmzKiATNoMP0KZMpcRbb4STJX/
	fBLm41FCSC9txxrBNlTFzGGVRPomVQTGYLFyyO+gwbrmwtEsGVY3PBq3Xk7FI/EYlrXE13uqoF8
	rr9hatlfUl40/OaujtAx5aY4ZOupBlDgMJrbooUi5zhSAxfEHLqTw/PLzaptKFMU8U553RmImAR
	VV3g4pvJgKViGUhz6T5M9cP4HYpDHNsXc8m3W1gDubFYptAYlYmU43koxLKtCaJ7TJtv23aecId
	jK9jRhjq6A4j6+Q==
X-Received: by 2002:a05:6a00:8012:b0:89f:7ac5:9d4f with SMTP id d2e1a72fcca58-8e4fb5bc1e5mr410753b3a.2.1796754247010;
        Tue, 08 Dec 2026 10:24:07 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:06 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Date: Tue,  8 Dec 2026 18:23:59 +0000
Message-ID: <cover.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

This series fixes probe, remove, and unbind handling in the BMC-side KCS
drivers. The problems were found while making it possible to unbind the
NPCM KCS device at runtime and have the hardware stay quiet afterwards.

Patches 1 and 2 fix the kcs_bmc core. Both device drivers request their
shared IRQ before kcs_bmc_add_device() initializes kcs_bmc->lock, and a
failed client add_device() leaves the device on kcs_bmc_devices with
earlier clients still registered against memory that devres then frees.

Patch 3 fixes the Aspeed probe ordering and adds the missing unwind when
kcs_bmc_add_device() fails, including the OBE polling timer.

Patch 4 makes the NPCM driver quiesce the whole channel (KCSnCTL, KCSnIE,
KCSnIC, KCSnST, and a pending KCSnDI byte) before requesting the IRQ and
on teardown, and frees the shared IRQ in remove() instead of leaving it
to devres.

Patch 5 fixes a use-after-free in kcs_bmc_cdev_ipmi. remove_device()
frees the client state right after misc_deregister(), which does not
wait for open file descriptors, so a process holding /dev/ipmi-kcsN open
across an unbind keeps operating on freed memory. The state is now
refcounted, and file operations return -ENODEV once the device is gone.

Testing: the series builds with W=1 on arm64 with both device drivers
and both client drivers enabled, and was booted on an arm32 NPCM730G BMC
(v7.4-rc6, base 36727e33dc6a) where KCS channel 1 shares its IRQ with
npcm7xx-lpc-bpc. On that board we verified:
- Normal host-to-BMC IPMI traffic over /dev/ipmi-kcs1 before and after
  unbind/rebind.
- Sysfs unbind of npcm-kcs-bmc clears KCS1CTL IBF/OBE IRQ enables and
  KCS1IE (to 0x00), preserves SMIPOL with inactive output levels in
  KCS1IC, sets KCS1ST to ERROR_STATE with SMS_ATN cleared (tested with
  SMS_ATN set before unbind), detaches the shared IRQ handler cleanly
  while npcm7xx-lpc-bpc remains registered, and causes zero BMC IRQ
  activity when the host attempts KCS transfers while unbound.
- kcs_bmc_cdev_ipmi (patch 5): -EBUSY on second open, -EINTR on a
  signal-interrupted blocking read(), ioctls and close/reopen, unbind
  while /dev/ipmi-kcs1 is held open (blocked read() wakes with -ENODEV,
  blocked poll() wakes with POLLHUP|POLLERR, post-unbind read/write/ioctl
  return -ENODEV, close() frees cleanly, rebind restores /dev/ipmi-kcs1),
  and 20 concurrent close()/unbind + rebind race cycles (run both under
  live host KCS traffic and while quiescent) with zero kernel warnings.

An earlier 5.15 prototype of patch 4 was also tested on an NPCM845
board. Patch 3 (kcs_bmc_aspeed) is build-tested only, so testing on
Aspeed hardware would be appreciated.

Not addressed here: nuvoton-common-npcm7xx.dtsi maps lpc_kcs with a
0x40 byte region, which puts KCS3IE at offset 0x40 one byte past the
syscon regmap range. That predates this series and needs a separate
devicetree fix.

William A. Kennington III (5):
  ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
  ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
  ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe
    failure
  ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
  ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove

 drivers/char/ipmi/kcs_bmc.c           |  14 ++-
 drivers/char/ipmi/kcs_bmc_aspeed.c    |  43 ++++---
 drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
 drivers/char/ipmi/kcs_bmc_device.h    |   1 +
 drivers/char/ipmi/kcs_bmc_npcm7xx.c   |  73 ++++++++++--
 5 files changed, 234 insertions(+), 54 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog

