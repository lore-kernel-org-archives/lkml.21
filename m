Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123787;
	b=bAkvLCV37EiErsOnxzZOyh8+/4Hroug16ZffFs+0rHjFNK3k04ekf9Ipf5Jra7reJPQK
	 DUUf8t0O+WYHBhlLE/ajGf0OJ9N0pdICE3GG/JqbeuhpC9nfJdzCtCmP+BaTcoAmnG8Ue
	 eLydkJAQ6h3iOXoFnsnQidQ0+lWESJZ2kvSaOQWcuMnFYdklEYh2K5JsJWWpsNB2RZ6YH
	 U4T0qrP6V3sJVwXYBzs5rNKA5ldYDNx/71IvNDLGX3DqsUMXFhe8bH1EmGKm4uSb66Snb
	 O05PdiVI9GR/2O8lLwaEyG+J71buWpFk+3noQrZuX8bnMHHZHQ0GGSynfGeaNbbegRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HkfLnPxcSVkk8koBgQLft/YZH9vb/uYMBiK1P1uu7BU=;
	b=rV4LJhdTpQu1/cnPes6zaEhPpFzQPSvsKexhW5Z65pezzniBlqIrhI0yNnYFzFxQqepQ
	 C/9RcAW/7Db2VEkfQbTIU50BBhuQ3LyFfXNnJ4kx6CDdyYMJyyfeP5ca0lxRmjaUwjlPg
	 GF28j1jn/KCMzZ9vd1rUQQAHIphBuaY12cggdC/gv2kCM346j98vAI0zv3AoKICoEokq2
	 1MJ+BP4ns0YCEER5e1d1anzjqKywgfMhcOB8RziV586CScH7uG/VYFPASbGVfxWaeuIGE
	 PcEFBORayKd9Ut4InuUhePGe/LAf8uWvs1eqvn33SdDfrdSB+E9iIovLsHlhDJeogmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=xhPCPP4l;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34594606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34594606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=xhPCPP4l
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0414c1062so11957485ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797123786; x=1797728586; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HkfLnPxcSVkk8koBgQLft/YZH9vb/uYMBiK1P1uu7BU=;
        b=xhPCPP4luGCZIugX0ZMqYtxq1BFQpAa/1qhwRcBCh7kjcWB+VgCqHe6DHtaKWkRlXW
         Zfm3CMa06/gvbahp6tWzxOQqk+I0ZaQlEUP5ytxB+tyGL6QuMGGL24/Bp1A5bWLbHhT2
         pU+OjOLGAowFfyw7+QeJyuK3ayrVPghum5Wp00/3aN9rgXHMZRlNzkY3n+JwFtL5WO7t
         SF7eChYklihAt0e+QqrMIf7+STKzwa04B8vZ6/egUX8qnHD691+9kpsXYvVZaS6RUXoh
         h3AVY73rNLG0v8/vqXMOeKBnrA63FMQmD68D2jmNRjBkjl5Xxd088AkIAQcNGDmYqehF
         P1Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123786; x=1797728586;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HkfLnPxcSVkk8koBgQLft/YZH9vb/uYMBiK1P1uu7BU=;
        b=idQgfTFgezm2kJcj4frPFQRHlRtGHsMlcfv9bx7j12YkzrnhRQEN6MWGHGJtZ3/10W
         1mm7ahiZ6hTdbHZ1AoUIl8ffe1FGPwlFA9h4hLSeHLh87Hs1ldHIboE2/lfO9dHOYSqd
         H4IN3AN69WJ6jpx9QS9H2LHUC3BigYydoCnsgVfeMLyUVhHXmcK3mJ+41+thwPJDo+mY
         ZGkUqHVqt9Aa6T/JUIARq7sYM6u9hqXqA5cdUGLucxA7jzEc4XnaezTHDTR19cEGNs1I
         fnK9GLO92X3HcaiB6ci7vFEkf2iLZZ81o2/fkDELU9wuoUfaRlGbsR4KexDWSxQQpqkj
         rSWA==
X-Forwarded-Encrypted: i=1; AL+hErEzxENpBH91risYKGzMW7F4bJmDvOMP5WU/+9BqNy+giHKIn/WmXWv8WyCsQyj6toC+UhsPEJX+6SUFRgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEiC15bBtLb5AM+A9JHZuk9fg+BSMEft+s58RtrNVpdle+fSxZ
	ksqybDH5uJSn6gnorZzjrE6/1hFMT6TuPKsENIQjNaZzdRNzgDXd9zKm6B6/yXoqspI=
X-Gm-Gg: AZFdTZchhuSduzTZPfu0Uu2Xfwi4mj+/Wg3dVrugTLgfEPAk+hnKGlAKj4UKpS2Y6sm
	YSHb8tmHscl5+IGb3ZleVZdYIuLHas2aGj7ck6xQhR1WyylJadvjjABpGl+aoKxnGqork6buJ8C
	bJ/qZtpyXmIe/MC60fZX3vZyV7Tro3Gtj0gFTpKwFwv1lLPTOqWrZKj4XRFEko7Vig5B1B1fxjF
	M7ReZ2k6/8smBYVxN5HiyRnqH8kCQND+QwGlY+lfybGSitO9za2gxyjlXyU3nUXgvmt2pu/XaLE
	cHXWhSjn/s6oe4J9T0DdSjLSnSEsM8gg5ycF6zEtb0JiKEBxNm9EWDxdAN5Lk7pXn/8P2ity7rI
	pb0MFuo2/QBkbnwby7EIlUPrZGQkWz0hzcgczl/68p/w9UjAO50bH4lDAisjNZqwmHX2cEcfvZ3
	9E7pKWJ6+TLD60NPYbWBCwz8kvqpZsiMJzn0VYkIcEisq1OBHONOFYXOeCrcRrNMzrwj73ZQtos
	zFRgoFX7iNXRNdvK9CscMcKzewNSpiv3BeoxgzvbQGyIeL8HVz5h8DZDAmwTrF4weN5p9WhpI7q
	1Tx4axrMuh/B5HfLbf9JHM0e9Ukkjgp/RJ9Cqfa8htjy/FtLNQvQ7Zib9ZTh0E95nrGZ4gU8Chm
	+uugCaZ/p1NleWQ==
X-Received: by 2002:a17:903:285:b0:2ef:cf88:25e1 with SMTP id d9443c01a7336-2f49f38b217mr20128505ad.5.1797123786359;
        Sat, 12 Dec 2026 17:03:06 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f63sm9830005ad.12.2026.12.12.17.03.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:03:05 -0800 (PST)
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
Subject: [PATCH v2 0/5] ipmi: kcs_bmc: Fix probe, remove, and unbind handling
Date: Sun, 13 Dec 2026 01:02:59 +0000
Message-ID: <cover.1796936388.git.william@wkennington.com>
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

Patch 3 fixes the Aspeed probe ordering, adds the missing unwind when
kcs_bmc_add_device() fails, and keeps the OBE polling timer from being
re-armed after teardown.

Patch 4 makes the NPCM driver quiesce the whole channel (KCSnCTL, KCSnIE,
KCSnIC, KCSnST, and a pending KCSnDI byte) before requesting the IRQ and
on teardown.

Patch 5 fixes a use-after-free in kcs_bmc_cdev_ipmi. remove_device()
frees the client state right after misc_deregister(), which does not
wait for open file descriptors, so a process holding /dev/ipmi-kcsN open
across an unbind keeps operating on freed memory. The state is now
refcounted, and file operations return -ENODEV once the device is gone.

Changes in v2:
- Patch 2: move the unwind out of the loop to an error label after the
  success return, and add the missing newline to the error message.
- Patch 3: drop the explicit devm_free_irq() from the teardown helper
  and let devres free the IRQ. Check obe.remove under obe.lock before
  arming the OBE timer in aspeed_kcs_irq_mask_update(), so a caller that
  arrives after teardown cannot restart it. Reword the commit message,
  which made the IRQ free read like a leak fix.
- Patch 4: drop both explicit devm_free_irq() calls (Corey). Say in the
  KCSnIC comment why SMIPOL is written as 1 instead of preserved.
- Patch 5: mask the device's IBF and OBE events under priv->lock before
  clearing priv->active in release() and remove_device(). In v1 a host
  byte that arrived between dropping priv->lock and
  kcs_bmc_disable_device() left the level-triggered IBF interrupt
  enabled while the event handler no longer read IDR. With the host
  writing the data port continuously and close()/unbind running on the
  CPU that takes the interrupt, the kernel reported "nobody cared" and
  disabled the shared IRQ line.
- Patch 5: rate-limit the oversized read message (Corey), note in
  open() that misc_mtx serializes it against misc_deregister(), and
  reword the dev_mutex comment.
- Patch 1 is unchanged.
- v1: https://lore.kernel.org/r/cover.1796754196.git.william@wkennington.com

Testing: v2 was booted on an arm32 NPCM730G BMC on v7.4-rc6 (base
36727e33dc6a), where KCS channel 1 shares its IRQ with npcm7xx-lpc-bpc:
- Host IPMI traffic over /dev/ipmi-kcs1 works before and after
  unbind/rebind.
- Sysfs unbind clears KCS1CTL IBFIE/OBEIE and KCS1IE, leaves KCS1IC at
  SMIPOL with inactive outputs, puts KCS1ST in ERROR_STATE with SMS_ATN
  cleared, and detaches the shared IRQ handler while npcm7xx-lpc-bpc
  stays registered. A host request while unbound times out with no BMC
  interrupts.
- With the host writing the data port in a loop and the BMC side pinned
  to the CPU that takes the interrupt, 5000 open/close cycles and 50
  open/unbind/close/bind cycles complete with the IRQ line still
  enabled, and host IPMI works afterwards.
- kcs_bmc_cdev_ipmi with the host powered off: -EBUSY on second open,
  -EINTR on a signal-interrupted read(), ioctls, unbind while the device
  is open (blocked read() wakes with -ENODEV, blocked poll() wakes with
  POLLHUP|POLLERR, later read/write/ioctl return -ENODEV, close() and
  rebind work), and 20 concurrent close()/unbind + rebind cycles.
- With a test-only hook that fails the first or the second client
  add_device() call (kcs_bmc_cdev_ipmi and kcs_bmc_serio built in),
  binding the device fails with -ENOMEM, the client that was already
  added is removed again, no chardev or IRQ handler is left behind, the
  KCS registers match their state after an unbind, and the device is no
  longer on kcs_bmc_devices. 50 failed binds in a row report nothing
  with CONFIG_DEBUG_LIST=y, and a normal bind works afterwards.

The v1 failure that the patch 5 change fixes was reproduced on a 5.15
backport of v1 on NPCM730G (arm32) and NPCM845 (arm64) boards. A 5.15
backport of v2 passes the same tests on both.

Patch 3 (kcs_bmc_aspeed) is build-tested only, so testing on Aspeed
hardware would be appreciated.

The lpc_kcs devicetree region problem mentioned in v1 (KCS3IE one byte
past the syscon regmap range on NPCM7xx) was posted separately:
https://lore.kernel.org/r/20261213005230.3679794-1-william@wkennington.com

William A. Kennington III (5):
  ipmi: kcs_bmc: Initialize device state before requesting shared IRQ
  ipmi: kcs_bmc: Roll back registration on kcs_bmc_add_device() failure
  ipmi: kcs_bmc_aspeed: Mask IRQs before request and unwind probe
    failure
  ipmi: kcs_bmc_npcm7xx: Quiesce hardware fully on probe and remove
  ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove

 drivers/char/ipmi/kcs_bmc.c           |  31 +++--
 drivers/char/ipmi/kcs_bmc_aspeed.c    |  49 ++++---
 drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 180 ++++++++++++++++++++++----
 drivers/char/ipmi/kcs_bmc_device.h    |   1 +
 drivers/char/ipmi/kcs_bmc_npcm7xx.c   |  70 ++++++++--
 5 files changed, 267 insertions(+), 64 deletions(-)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog

