Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895194;
	b=bBBxtfoqFh7WRT8OFqDA8vuqrpqs1/NGdU7AiZrE2tG8bqr6SrKJsElNlHMRqmSegCoY
	 E0Md66S/oYZDE5dI0YsSTImNgJTGYMtWaoWRQCcBjPL8Zzys3BZdWcKtIaB2zxQZSpcXE
	 TysvNc0lkF71sTw2Y4VEz6hNGxjHhaher+YAkyuZH5EzA9KK3fwf1JsLlBMzFbgnTYsgK
	 Im3VpQYgerVdx/CnRZEzs1aX3Mpn58OKVYhIW1cC3ixGUXfU+cMttN+uHWymfRrk8mqIq
	 Q2IXfKxiA5Ph1EXU5GBYDtUcTkIconxGSsQzeQINGonCcJPhRzckYDFSiH72hV0/YAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Sp7o7ItP90YaViAgeCxaP+4WW/I3k5gTqhT57KrL8PU=;
	b=Qwt0y6/vWHQshN5EKAiRTnZ4N9n/6b5DlnGu3fRyu8yQhO3MPcGKGX8FfGuxeAePYW6g
	 oV6enXpHL4EC2zHbzabDUPS35SACG7WddvvDyAw76MGh6EnStKKCR3D3lbNYjmVCEidfx
	 5mgNX2+CXj0CtAVugOpctR+JwcoUyMjPFNPNxPwmqsqEkEfqXpIwaamr9Fi7h3ECwF7Vi
	 K6/cFNqQTh7RP6S22ClWRGfIo0ihaC3naj+WCmeHy0etv4lxw9okRIyrgVF74yp1ruzhz
	 guWBEqceIvh15QIzYFUFrdY3EARwqKgFb0+NWUQ5dT8m9y2WIyMQ100ZlLci2geqloQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcxER4fV;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30540606A6A0
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30540606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcxER4fV
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0464dd6b6so2792975ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796895193; x=1797499993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sp7o7ItP90YaViAgeCxaP+4WW/I3k5gTqhT57KrL8PU=;
        b=PcxER4fV7AQDpt9nwNuQQ8ZJtxAr5cZoJ0VdjklCNHQ7VgnAZenyaxqbmJadtfRZNW
         jK20gJMQRT1hZBPLWca4BU3dPQSykUV5qFkUnJcnpaZI/Aq1ghWN5TczioQH9eBgvBXx
         fYnHRgvhpc2OmCB2GuEVzPZukGSIVuJI/CQhmmkXgHhscDHSQ4SHcpePGaHxgmtYYTDD
         guhudYnz63UN8+EC7fWn0b220jE/4AkTEr6nXqjqfXzuw77Pz/4Jmd+B/uCFT3pJ9Uj0
         4xzufmwlmh1Ol4i+fMBWm0/C4MIT0DVue7wQYC+hNb0ajuHIaHeA++CvlwZFmbVGiHRG
         Z1Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895193; x=1797499993;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sp7o7ItP90YaViAgeCxaP+4WW/I3k5gTqhT57KrL8PU=;
        b=YsLyBMQwMewIVOGBigc0uZiDQuIKirdPH8BX/aOV80dEUIZ90cvtVCKXlGhoeKOj5G
         OvonDdESl3hZJkDKH76ku5H3AQJOAYnePRfcG1KifHxiwMwGAyUUd8Dhi9Wtxr6MAvcE
         OHB47uzgTGtNa+6bRgPU28RiA38ksLx4yYFj6GnpVfION1dOUn2fEcdCW85+Qw2kUhBJ
         KbvdRy/fobwd/z5sjY7zV75asv6NMUqRlM/sjxZWNlwHeA+0jUE+TSBT5yhTtBlEG+8P
         I1nDeMjRvWGEq+b/KaaxzQ/vOBZvx7P+ddk8OI1Nq+CptYpe8TCMZCX+1cTIO26e3uOg
         tpTA==
X-Gm-Message-State: AB4q+uGT/oryW+BoLi6P9gPF8jiFqXio6ABXpDxu3t6bYQZC80p/Rfr+
	bzFnpJhKDnxcakVr6skVljUgEBW6fd6xHvSMtDnOZQ7btOm8oo087YzzGtYbiQ==
X-Gm-Gg: AZFdTZcy2dDfJSq681NPXtCKPgyH7WGK2vXN0ahXBHSL2p+ic6MsAs+xqJDXQi7dNeE
	7cowP4F4BiqWs9MFSDT+7qazrKcogJRYIHlxL4o2V0K8u+haxOEuiM1HcJZxfG9+LXcxkdBkDx+
	Mb+dyKKkMOjdCjBSpyZXkTYRPCkJKORrxTnVBQSj9P0S4RrWx63VLnrOSKSq6h6q/XDrwKm24Qn
	6IwN3f4aJT6UnjRedAd3e4D8B8n4qndJxQF3OHxFi58krek8SfU//ayarN+Sm7ToFD1jreJf8c5
	TqPm7iXjAetv3SQ2dTTm0ODIB0aBSoHJREw6nvFFjGD2n1bfaF18Pcjqj4rozgO7i1n/oh0xy9d
	mfwwJ5A3OV4A63t6U/v9BVADdeo2Y2JU8LTC/RkPRPDHZLjdCnzRzbwR1WGN8z8+u/BdjXKIWgJ
	zJXMbNvIr9y0talHyHPTzBXM/WLjmCVSTiwLXqu/mNfi20vEbp53LYLfTLRaH279U+4e7ga9vFJ
	ONOSdeN5HoD5EvqL8MS4IpjoaQ05bS6BYpUppbEIN+1e7aRIN9CEgkHXurT8GreZXEhmnwL8ogz
	MwLnSIfE8Av23h97hw1mhbQwquG93CEXHziIR+Fgv0H+043JvifWb5+XfrjemRFa25l/Wd4=
X-Received: by 2002:a17:902:ccd0:b0:2e9:3f41:4212 with SMTP id d9443c01a7336-2f42c559557mr47968045ad.13.1796895193422;
        Thu, 10 Dec 2026 01:33:13 -0800 (PST)
Received: from hcdev-d520mt2.. (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm36124815ad.12.2026.12.10.01.33.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:33:13 -0800 (PST)
From: a0282524688@gmail.com
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	Ming Yu <a0282524688@gmail.com>
Subject: [PATCH v11 00/13] mfd: nct6694: Refactor transport layer and add HIF (eSPI) support
Date: Thu, 10 Dec 2026 17:33:02 +0800
Message-Id: <20261210091813.2572606-1-a0282524688@gmail.com>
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

From: Ming Yu <a0282524688@gmail.com>

The Nuvoton NCT6694 is a peripheral expander that provides GPIO, I2C,
CAN-FD, Watchdog, HWMON, PWM, and RTC sub-devices. Currently, the
driver only supports USB as the host transport interface.

This series refactors the NCT6694 MFD driver to support multiple
transport backends and adds a Host Interface (HIF) transport driver
that communicates over eSPI using Super-I/O shared memory.

Patches 1-5 fix pre-existing bugs in the current driver. They carry a
Fixes tag and can be picked up independently of the rest of the series.

Patches 6-12 isolate the USB transport, extract the transport-agnostic
core into nct6694-core.c and wrap the firmware command interface behind
regmap, so that the sub-device drivers no longer depend on the
transport. Patch 13 adds the HIF transport on top.

Changes since version 10:
- Switched the child interrupts to dummy_irq_chip, as suggested by
  Sebastian, and rebased "Refactor USB-specific data into
  nct6694_usb_data" and "Extract core device management into a
  separate module" on top of it.
- HIF: addressed Lee's review: used the driver name in place, fixed the
  comment style, removed the chip name table and the debug print, and
  moved the Super-I/O address loop into nct6694_sio_find().
- Collected Acked-by from Guenter.
- Rebased on 07aa4b02beee (after v7.4-rc6).

Changes since version 9:
- Added "mfd: nct6694: Drop the unused IRQ enable mask", which removes
  the .irq_enable/.irq_disable callbacks that took a spinlock_t under
  the raw desc->lock (reported by Sashiko on v9 06/12 and 09/12), and
  rebased "Refactor USB-specific data into nct6694_usb_data" and
  "Extract core device management into a separate module" on top of it.
- HIF: commented that a read of a SET register passes val_buf as the
  write-then-read request.
- Used devm_kzalloc_obj() for the new allocations.
- Rebased on 20eef29b7c84 (after v7.4-rc3), which converts the driver
  to devm_kzalloc_obj().

Changes since version 8:
- Dropped "gpio: nct6694: Mark the GPIO controller as sleeping", which
  has been applied by Bartosz to the GPIO tree:
  https://git.kernel.org/brgl/c/fcbc48dc650d2f58bfe19c4486830de0e9cad62e
- Rejected transfers larger than NCT6694_MAX_DATA_LEN in the regmap bus
  callbacks of both transports.
- Reworded the commit message of "Rename USB transport functions with
  _usb_ prefix".
- Collected tags from Andi.
- Rebased on v7.3-rc7.

Changes since version 7:
- Marked the GPIO controller as sleeping.
- Validated the USB endpoints with usb_check_{bulk,int}_endpoints().
- Checked the length of received USB packets.
- Ignored interrupts without a mapping.
- Moved all fixes to the start of the series.
- Embedded struct nct6694 in the transport data and dropped the priv
  pointer.
- Renamed variables and buffers consistently.
- Retrieved struct nct6694 from the driver data in the core, and let the
  transports register their own MFD cells.
- Returned -ENOMEM when the IRQ domain cannot be created.
- Kept MFD_NCT6694 as the core symbol and added MFD_NCT6694_USB.
- Folded the interrupt URB submission fix into the core extraction.
- HIF: requested the interrupt after the core is set up, so that it is
  freed before the IRQ domain is removed.

Changes since version 6:
- Transfer command payloads through a buffer owned by the transport.
- Locate the interrupt IN endpoint with usb_find_int_in_endpoint().
- Submit the interrupt URB after the core has created the IRQ domain.
- HIF: several robustness fixes in the interrupt and shared memory
  setup.

Changes since version 5:
- Replaced the read_msg/write_msg function pointers with a regmap-based
  transport abstraction, and added nct6694_write_read_msg().

Changes since version 4:
- Split the monolithic patch into a series of logical commits.

Changes since version 3:
- Removed redundant module type macro definitions from the sub-device
  drivers.

Changes since version 2:
- Restored per-device IDA and PLATFORM_DEVID_AUTO.
- Validated the irq_find_mapping() return value.
- Checked the superio_enter() return value.

Changes since version 1:
- Reworked the Super-I/O access helpers.

Ming Yu (13):
  mfd: nct6694: Validate the USB endpoints
  mfd: nct6694: Check the length of received USB packets
  mfd: nct6694: Ignore interrupts without a mapping
  mfd: nct6694: Transfer data packets via a dedicated buffer
  mfd: nct6694: Drop the unused IRQ enable mask
  mfd: nct6694: Move module type macros to shared header
  mfd: nct6694: Refactor USB-specific data into nct6694_usb_data
  mfd: nct6694: Rename USB transport functions with _usb_ prefix
  mfd: nct6694: Rename driver to nct6694-usb
  mfd: nct6694: Extract core device management into a separate module
  mfd: nct6694: Introduce regmap-based transport abstraction
  mfd: nct6694: Add a Kconfig symbol for the USB transport
  mfd: nct6694: Add Host Interface (HIF) eSPI transport driver

 MAINTAINERS                         |   2 +-
 drivers/gpio/gpio-nct6694.c         |   7 -
 drivers/hwmon/nct6694-hwmon.c       |  21 --
 drivers/i2c/busses/i2c-nct6694.c    |   9 +-
 drivers/mfd/Kconfig                 |  34 +-
 drivers/mfd/Makefile                |   4 +-
 drivers/mfd/nct6694-core.c          |  76 ++++
 drivers/mfd/nct6694-hif.c           | 543 ++++++++++++++++++++++++++++
 drivers/mfd/nct6694-usb.c           | 420 +++++++++++++++++++++
 drivers/mfd/nct6694.c               | 388 --------------------
 drivers/net/can/usb/nct6694_canfd.c |   6 -
 drivers/rtc/rtc-nct6694.c           |   7 -
 drivers/watchdog/nct6694_wdt.c      |   7 -
 include/linux/mfd/nct6694.h         |  93 +++--
 14 files changed, 1146 insertions(+), 471 deletions(-)
 create mode 100644 drivers/mfd/nct6694-core.c
 create mode 100644 drivers/mfd/nct6694-hif.c
 create mode 100644 drivers/mfd/nct6694-usb.c
 delete mode 100644 drivers/mfd/nct6694.c


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.34.1

