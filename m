Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230913;
	b=Zhllm/2bZLniQ+o7g4JFlOPd4dpjDqTfhyVpeM9nItOnRbbaHh7UAbKSwyv5J3Pa91yd
	 HwK1cB3I2Aw2F+QsNjOi7gmnm7Hb0PaWGFaj4lDJ9vSD3Atre/Mw6aSULKVkJBrtnNfAd
	 sjNGFf81lxVkIAMoU/EUaGm7ecHeakg72CdYLdrv6seObiNasK62231nk727g1dM8wtxv
	 ybIRrZqurzqFWMlK09HFGo9Yu2QPhHHNofNG4qhTdCsFIxxzQYnUCW1IwQh+dnLcdjcXj
	 A52YGAUwhSStqkArZ5Zf3EjPML2N85kBTSKWciimlIN2THsAzmgxz8rH9J/JBnJ7MaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fZhi9GnhOrv0Nx2QRgn+PxFU5Gy/Sz/ySOJsM4gLE/Y=;
	b=GCZ3bhjX/kZz7/xjMpLBljEs1TdHmmL/2c7kkYMjqKRD2ejCPU1Yx/4LWvPln2Q/siLr
	 8W/O9woZtyD7vcBr6WhNegDlFWhlLANx0yUXf79eEOUm9SkF761UUOfx7ZyYNMSzDF5W7
	 ZXXrxyhz7Se+5Mc2s4cwGZf3NL1Jgl548S/G49E/WlOrIGFEjSrj5efI6vcfyKCOHmOTJ
	 k2/u8TIEraib4mWK5vN7yya4yd62Mks9rMmApUQc/DjmF+fWVISdZL4LkLPRhp6kL5hkS
	 sDSIpDkKmqqEdC6UoeMiQm5fYqe++0Hjss88p/27mNL5bEHS25JVuIYMFdJpu21yw7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=sL3eutxz;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF98606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF98606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=sL3eutxz
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 92C223F1B8
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797230910;
	bh=fZhi9GnhOrv0Nx2QRgn+PxFU5Gy/Sz/ySOJsM4gLE/Y=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=sL3eutxz3vW69nhn7ppE4NnRBSq4m62UsNPdZ/icIuGP7rYyYjkcV8oprEJDhqufR
	 Xshrvgg+ncLF++fwA1HiHFtX+KbKXBoEEyldbzyoV2k5n44p5hDTc6dL2EVMcF21MT
	 pRDJZibU6HonSWEwCRFeEXqMLU1a1uwYvn9oimSb/AG92B/32dQj6qlELNSiNaDcyy
	 FZzEKeWUVXRS3MWHdgHIOahmWvO0qDhHAj+d21J86HfXVZTY5yqBqDrGU0uKP8GtRK
	 /Xtn9TgHuRgXMRqMwIDOeWgnn9sZfX5JqXOpPAFW90ZlfDEOg1vQB+JcfBwJq/qsN3
	 kaGGhjGjZDL7re87/PbpL1pfT6lWTFeRB0PLspyJbhyB58DcUsZp6BRuT4cNJSaSif
	 P1GO9u3Uyl1KitWKTC7QLMkvz/ipDvcISSd2JELNbyG/WB6dXwZefo577irmV2OvBR
	 amLP1wXoZz6OdOnyg2FjosToI12BA6vVevxLVo6r/0nznfMZ3CnQ/rX2/CEA82l1fe
	 6anUYDA9qgQYtxS/JZZp1nfENJHIYiFiMrdYs1BhDqsc/LPBCYhQEJdNVYSd/cmR0g
	 nbwoqyf/2Gp2MccOmhrO6WJ0M+lIhbA+4tYEQttuCrr5njXoTOvS1LnOQuvp86t0bJ
	 9KEIRm8VoCLhmtdTmZ4MKW1A=
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e052d513b9so1997348b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 22:48:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797230909; x=1797835709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fZhi9GnhOrv0Nx2QRgn+PxFU5Gy/Sz/ySOJsM4gLE/Y=;
        b=piDJ9vBZOis2rxed8r7ogVpaNTl8ih60Nkjvbe7M8N9X8L8sXifVwT+nR7tH5Iz/Jr
         Di4DEes2+Zkt/putxGSZi7sy0OsdEfJI65LkV2VYYwq4x7BT1g4TVuHRLMuvo32h87k7
         POz7RRGLKHk2q0uzmuKvFbsMrWMgc6in/eJ5DT0Rj6l0r+OL3kx9LL5Vz0uWa3EkdDx2
         LTJ2jdFQ+a8gLA/wn0DGgJHjJ1RQmRXCaoIBxj60v9FKzQTq77vliCbl6jVfkmKpPMEa
         i0pDmoOIkSAJmq3ff+6KY4VelUJ8d2wcQC7bsjJwOT9g14rdfd6SX8p5uyYO1y6bcOJR
         yuQA==
X-Gm-Message-State: AB4q+uFDp5oWTNeb/oWz5MmIhYiI7kgJI6nNeNVKu0ctine6OR35zIVP
	jU/u7vPWoch8I7ZgWrzv5OVRWV5kkFAEynCogAiWz2oszNTXKlKwxx2xHGUl8rNyKVI7u05SoPg
	R8AqhKsc6v1ihKkiJphTj8KFdO4UbelbDowvhpR/Kx1mfUD6/BV9W3djIu+/BxykN//dpmo77zU
	+cZlEx0A==
X-Gm-Gg: AZFdTZcA4NYmS9k264c0eSMo9abLUxZHTVNdTlHZP7Och1dGVAE2LnYpI4LZU0jgkP4
	lD9PhUjPUR3DQV9K0pK+Nhl//+J0gNBGN36mzEJ/e7knd0IuF10+V9drlk+XlmDy8TdpnTjwO4l
	2gcRQj7/iIsXGh01LWsGJd1V5ej5zNiWoKEf05HdQvJ9cNuR9UfbfK5ZJxjX5KKAprWDZIy0ANM
	PY9GQdblvT4JonfQigtznTWTrVSwYcIUV0UKfx+yKRh1W6RYYVH4eIa2RyLuYls6dAFo7iE1shh
	x3QlCfuqAVBgkF8ezhfQ++hyniAsLLJrw60BWeUd9xsN/oTsgW/pLLf3F7x2PIGspFToO3QlKgL
	sYGnwp3UOAkDuzrc/yVtqq9QziWg7EyRFxEnNsel5H6yYH1CIAf2Edopuf30S4M7HF9O8Qq3lUH
	7Kxgcca5qbJvbJUvjCFJlDOSxonKzRbHHPJJrsXyhZDanicSnV2dQ=
X-Received: by 2002:a17:90b:1807:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b8e9fd33ddmr4013388a91.27.1797230908854;
        Sun, 13 Dec 2026 22:48:28 -0800 (PST)
X-Received: by 2002:a17:90b:1807:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b8e9fd33ddmr4013374a91.27.1797230908446;
        Sun, 13 Dec 2026 22:48:28 -0800 (PST)
Received: from localhost.. (118-163-61-247.hinet-ip.hinet.net. [118.163.61.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b685sm16002936a91.9.2026.12.13.22.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 22:48:28 -0800 (PST)
From: Chris Chiu <chris.chiu@canonical.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>
Subject: [PATCH v3 0/3] ASoC: rt712-sdca: register mute and mic mute LEDs
Date: Mon, 14 Dec 2026 14:46:46 +0800
Message-ID: <20261214064649.3158533-1-chris.chiu@canonical.com>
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

Changes in v3:
 - Split the output level/direction ordering out of the LED patch
   (new patch 2)
 - Claim the LED GPIO lines through gpiolib with
   gpiochip_request_own_desc() and drive them with gpiod_*(), so other
   consumers get -EBUSY and the polarity is handled by gpiolib; this
   also removes the redundant direction_out call per update
 - Register the LED class devices without devm at the end of init and
   unregister them from the SoundWire remove callback before runtime PM
   is disabled, so LED_OFF reaches the hardware; drop the hw_init
   clearing from remove()
 - Keep the requested brightness in the driver under a mutex and
   restore it from a work item after (re-)initialization instead of
   calling led_set_brightness(), which avoids clobbering concurrent
   updates and stopping software blinking, and does not run runtime PM
   from rt712_sdca_io_init()
 - Set LED_CORE_SUSPENDRESUME so the LEDs are not touched while the
   codec is suspended
 - Read realtek,mute-led-active-low as an integer when it has a value,
   so an ACPI _DSD value of 0 means false
 - Use READ_ONCE()/WRITE_ONCE() for hw_init and run the LED setup
   before hw_init is initialized
 - Select LEDS_CLASS and SND_CTL_LED only if GPIOLIB is enabled, and
   guard the LED code the same way
 - Known limitation: regcache_sync() on resume still writes the GPIO
   registers in address order, so an active-low LED may flash briefly;
   it is corrected by the restore work

Changes in v2:
 - Check the LED properties with fwnode_property_present() so a
   missing property is reported as -ENOENT
 - select LEDS_CLASS instead of implying it
 - Resume runtime PM outside gc_lock in the gpiochip callbacks and
   only put the runtime PM reference when the get succeeded
 - Program the GPIO output level before enabling the pin as an output
 - Reject both LEDs being assigned to the same GPIO
 - Split the gpiochip fixes into their own patch (new patch 1)

v1 was a separate leds-rt712 driver:
https://lore.kernel.org/linux-leds/20261119055755.1714527-1-chris.chiu@canonical.com/

Chris Chiu (3):
  ASoC: rt712-sdca: fix runtime PM and locking in the GPIO callbacks
  ASoC: rt712-sdca: set the GPIO output level before the direction
  ASoC: rt712-sdca: register mute and mic mute LEDs

 sound/soc/codecs/Kconfig          |   2 +
 sound/soc/codecs/rt712-sdca-sdw.c |   6 +-
 sound/soc/codecs/rt712-sdca.c     | 331 ++++++++++++++++++++++++++----
 sound/soc/codecs/rt712-sdca.h     |  21 ++
 4 files changed, 321 insertions(+), 39 deletions(-)

-- 
2.43.0

