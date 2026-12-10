Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943906;
	b=bn8mJDodwtcwtNRrB6Jd/wKXPOWxhlky0qggamW1PYiP99t//QxnXBGF2dIor4Vnoz3b
	 DF167evPmo9JkWGT08n1po1vbkIjo97eeqF3w1lBRIqsxDeJPDHxwIhYEX4Ls+PTAouzt
	 xjXwRjBraAruxbsf8PeJmz2keBWmYkt7laKXnEwYzp+6EHma+EzdCE9nwZfwQm956HsfK
	 TqFd6+q+CpP8CZHtyVzLy72xbS+5d8JpqM1TJHAe0qxcEoKA+97ON6N6tYhOB6g+IICmU
	 TEeuugCarKGBW/ryr+ZIa+pkJhuFcFpdmGlRh8g2PK3bnKWYEg4H/QAO5+T/RjJWptA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943906;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=Ynpw89hxsqFoRNKYGznpMNXcYGgwFmHqjyGtShKbjbI=;
	b=sEvTEuVLxd6Td4pueBVyG+4vtKCiMH+htizJZxixsZ2LtK7v2E3vHMk7wiQCbANQmZja
	 jBmls1sGJVZyItIyKh6nkiDZ14dXXZnOeruy0CTqtwQ4m119gslJuGk62fFX+AOaqb7uN
	 RLhIHd1iC7Dd7yPbbH6CB5qljnk1F23SnNW7lhHAhkYzWwh+8Z+D5G4CAdSrs7XD0KkRI
	 4Vfg80sdjqr/iEz/Ykx3U2eu8OxWcZnVsx4ZS8gW/j/0p4KZnz5e6buwRzhaE2u0T90kt
	 DmKFtJYoJUs9hrMY1KhWFJLYEFalRaLdODEuJ5BrXDLqvPIdJqhcQLG88jojS3sgyxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YL6NNqfK;
	arc=none smtp.remote-ip=209.85.222.99
Received: from mail-ua1-f99.google.com (mail-ua1-f99.google.com [209.85.222.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B51606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B51606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YL6NNqfK
Received: by mail-ua1-f99.google.com with SMTP id a1e0cc1a2514c-99edbaa94b1so93577241.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:05:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796943904; x=1797548704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ynpw89hxsqFoRNKYGznpMNXcYGgwFmHqjyGtShKbjbI=;
        b=rcXVjPzwwYiY3ZdZw97HFm59mYCs3aT8sIiCX+68dXDrT9vDSN9NkUSM4C4IjKLOnl
         ggeDi/Yq/E5D8FIp6eKbxOMdsrP0FHuyjH43mLjaXHLFvUUGnm+P9cCCM8BAj6IofrVj
         497a26Zh0E0Fj4feZ46PxoSEMbnJNJ4VKoYiIX0zXz0fNr87ONKCe2Q7CmOW0/24Upvm
         qRplN6i3sDmimNwwAv41uyLYw8x42HP6JjNYBUZEZhSrRn8PJrkdymSjdkCJf1cSLMFG
         5UNAhso04y9amKCUAYyhGvtL8eCmca9/jeS1GB2YBhg5LSWfc7H3VUQXmD9CQbDKnpO+
         /r8A==
X-Forwarded-Encrypted: i=1; AL+hErGoXYPgcM/MQG4OvJdddRzkSgb2dFc8lvy6Xq9gCN+wI/Xx1gB6Sz5sBQmHuw6US/rkokYOhmjw6YBLlnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8B7lVzBFyzHk78CrJsQhykqvWch0e2cTgdnwdtq9CQjKQI7H7
	YeILCZtt5P3GxUXCEV5aURdMolLe3B7E13iys6BDYu4QrQ0/zAOAEDjngOAeB0jeYiCI6MtA9Pc
	/hbfbYRyKg1PyI1E5tF3Ucfq0AiJF+lXWP3Y/5+km+mr822Rk0Coipim6GMV7w0k+mmfnLEG+63
	cL1aTn47RHdFWCAODX3qIgurSlmQqE4p3226ELKM1zLK5LYyCA7nUh9CDD9PVxkgJjSDyOSRf7e
	tFFCs7TJEEuQwf+
X-Gm-Gg: AZFdTZcWA8Vn9jibJ5y/gmOQHJXl7bU9cL+HmBOM5H66MvSQ8Bn7mV1XOLPu1/fjp2I
	IkKANLYYNZUIoiwcOoh/XeGRtHnEuwwndmmywsamrEeRqTB6Oyf2Of8xWQetBJTO9eMDbQmWuFz
	v3HtR7Lm7BiWWSsgu0FzB9BQRw7sUPcdHSFCXPgPjRoKcFUp2ATQoN7I1YnsZR3grH7zc+UWHMw
	fckcVQZlzW7zLoeyhgCcBfoD+lQcxBIn/2LDUmawhxv+/0ibiYW/8ON2XvdK7uEmxkAJtmESKUn
	hirvnQLvxcJOU7xsHvkkfquK5GAwy+R3vm+HP9S0ktsqys/WYTINfrJNSWH4o8FoXeWOFyKTBnY
	KkerKA66bhcYL5kYKBV9aM+IojNHUxU+cLhthORSzZo0jwkq7Zki3TH9W4EJR//TXAXw40BOTra
	6EKfmO6dSMa8Va1SP8XyfbPhy4UKuPBWk6T/g=
X-Received: by 2002:a05:6122:e16f:b0:5f0:3c86:b786 with SMTP id 71dfb90a1353d-5f0676ac914mr820214e0c.20.1796943904345;
        Thu, 10 Dec 2026 15:05:04 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-125.dlp.protect.broadcom.com. [144.49.247.125])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a12d2cba0asm31616241.9.2026.12.10.15.05.04
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:05:04 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38531c1a566so613775eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796943903; x=1797548703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ynpw89hxsqFoRNKYGznpMNXcYGgwFmHqjyGtShKbjbI=;
        b=YL6NNqfKZevrk1fBkb2Ex3KWr1+9noj+AtOgS3DThezO88ZL5JWbZJSdj1kY63uYXQ
         N7J8p+pdwXZmA1dpFuWJlv4Zaso6RpSSjpyi4e9Fc3azhx5kjF6vY3NKxRwtFsTD2TrJ
         i4zhCDo/p0wlHaht+k+GTgJAUeo+FBSHEWyjc=
X-Forwarded-Encrypted: i=1; AL+hErHxJY+4tKTgGOMm2pe24Y+oVZPB2/KL2mlP8sUBfs/zEkJggF8kmRkakwxlSIWmXxbgx3rV3U3Ti103xi8=@vger.kernel.org
X-Received: by 2002:a05:7301:410c:b0:386:9b72:274 with SMTP id 5a478bee46e88-389e3666941mr652066eec.39.1796943903021;
        Thu, 10 Dec 2026 15:05:03 -0800 (PST)
X-Received: by 2002:a05:7301:410c:b0:386:9b72:274 with SMTP id 5a478bee46e88-389e3666941mr652027eec.39.1796943902319;
        Thu, 10 Dec 2026 15:05:02 -0800 (PST)
Received: from mail.broadcom.net ([192.19.144.250])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e434677fsm895462eec.0.2026.12.10.15.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:05:01 -0800 (PST)
From: Kamal Dasu <kamal.dasu@broadcom.com>
To: linux-mmc@vger.kernel.org,
	Ulf Hansson <ulfh@kernel.org>
Cc: Kamal Dasu <kamal.dasu@broadcom.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/4] mmc: Add pstore backend for crash dump storage on eMMC
Date: Thu, 10 Dec 2026 18:04:53 -0500
Message-Id: <cover.1796941054.git.kamal.dasu@broadcom.com>
X-Mailer: git-send-email 2.34.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This series adds mmcpstore, a pstore/zone backend that stores kernel
crash logs, console and pmsg data on a partition of a non-removable
eMMC, and that can write from panic().

Problem and why a dedicated backend (Adrian's questions on v5)

pstore_blk can attach to an mmc block device, but it has no panic_write
and its write path returns -EBUSY once interrupts are disabled, so
nothing is saved when the system panics. A panic write cannot go
through the block layer either: it sleeps, and a stopped CPU may hold
the locks it needs. A backend therefore has to build its own requests
and complete them by polling, with the other CPUs stopped, which needs
help from the host driver. That is why this is split into core panic
host ops, an SDHCI implementation, and the backend.

How the obstacles Adrian listed are handled:
- Device in use: normal-context I/O uses mmc_get_card() and
  mmc_wait_for_req(). The panic path force-claims the host with
  mmc_panic_claim_host() without taking host->lock, which a stopped CPU
  may hold, and ->panic_prepare() gives an in-flight request a bounded
  time to finish before the controller is reset.
- Device and controller runtime suspended: neither can be resumed from
  panic context, so the driver holds a runtime PM reference on the card
  and on the host controller while it is registered, and a panic write
  is skipped if either is suspended anyway. mmc_panic_claim_host()
  refuses a runtime suspended host.
- System power management transition: writes are blocked between
  PM_*_PREPARE and PM_POST_*, after waiting for I/O that was already
  admitted.
- Switching partitions: the user area is selected through the block
  driver, so that its record of the current partition stays correct. The
  driver keeps the partition open, so it cannot be deleted or claimed
  by a filesystem underneath it.
- Command queue: normal requests disable the command queue engine for
  the access and enable it again afterwards. The panic path leaves the
  card's command queue mode before it writes.
- Tuning and retune: mmc_panic_claim_host() clears the retune state, so
  that mmc_start_request() cannot start a retune. The LED is detached
  as well, as triggering it may take locks.
- Reset, recovery, or a panic that originates in the mmc subsystem: this
  is best effort only. ->panic_prepare() reinitialises host->lock if it
  is held and resets the CMD and DATA lines, but a controller that is
  wedged may still fail the write.
- Operational state afterwards: normal-context requests restore the
  command queue. After a panic write the card is left with the
  command queue off and the user area selected, as the system is about
  to reboot.

Only non-removable cards on hosts that implement the panic ops are
supported, which currently means SDHCI controllers using ADMA and
auto-CMD23.

Changes in v6:
- Patch 1: mmc_panic_claim_host() refuses a host that is runtime
  suspended, as the runtime PM status is checked instead of
  pm_runtime_active(), which is true when runtime PM is disabled. It
  detaches the LED, clears the retune state and does not claim the host
  if ->panic_prepare() fails.
- Patch 2: ->panic_prepare() masks the interrupt signal so that
  sdhci_irq() cannot run while the request is polled, and goes through
  ->reset to reset the CMD and DATA lines. The poll resets the lines
  after an error or timeout, and does not wait for DATA_END on a
  command with a busy response but no data when
  SDHCI_QUIRK_NO_BUSY_IRQ is set. The DMA mapping is released on
  completion.
- Patch 3: replaces the mmc_blk_get_card_by_name() lookup helper with a
  card event notifier, which reports MMC_BLK_CARD_ADDED and
  MMC_BLK_CARD_REMOVED, so that a backend cannot miss a removal or use a
  card whose probe failed. The lifetime of the notifier data is
  documented.
- Patch 4: reworked on top of the notifier instead of the builtin
  probe/remove hooks and the lookup by name. It can be built in or as a
  module, takes runtime PM references on the card and the host
  controller, keeps the partition open, checks the card status after
  switches and writes, drains admitted I/O around system PM
  transitions, and unregisters at reboot.
- Several of the changes above address issues found by Sashiko AI
  review.

Previous submissions and related work:
  RFC v1: https://lore.kernel.org/linux-mmc/20221216212738.7928-1-kdasu.kdev@gmail.com/
  RFC v2: https://lore.kernel.org/linux-mmc/20221222185948.12717-1-kdasu.kdev@gmail.com/
  v3: https://lore.kernel.org/linux-mmc/20260319185705.1516950-1-kamal.dasu@broadcom.com/
  v4: https://lore.kernel.org/linux-mmc/20260320203249.1965044-1-kamal.dasu@broadcom.com/
  v5: https://lore.kernel.org/linux-mmc/20260422205053.3392395-1-kamal.dasu@broadcom.com/
  Marvell MMC pstore attempt (2020):
    https://lore.kernel.org/linux-mmc/20201207115753.21728-1-bbudiredla@marvell.com/
  pstore/blk documentation:
    https://www.kernel.org/doc/html/latest/admin-guide/pstore-blk.html

Kamal Dasu (4):
  mmc: core: Add panic-context host operations for pstore backends
  mmc: sdhci: Implement panic-context write support
  mmc: block: Add a card event notifier
  mmc: core: Add MMC pstore backend driver

 MAINTAINERS                  |   6 +
 drivers/mmc/core/Kconfig     |  17 +
 drivers/mmc/core/Makefile    |   1 +
 drivers/mmc/core/block.c     |  98 +++++
 drivers/mmc/core/block.h     |  27 ++
 drivers/mmc/core/core.c      |  47 ++
 drivers/mmc/core/mmcpstore.c | 818 +++++++++++++++++++++++++++++++++++
 drivers/mmc/host/sdhci.c     | 163 ++++++-
 drivers/mmc/host/sdhci.h     |   6 +
 include/linux/mmc/host.h     |  29 ++
 10 files changed, 1211 insertions(+), 1 deletion(-)
 create mode 100644 drivers/mmc/core/mmcpstore.c

-- 
2.34.1

