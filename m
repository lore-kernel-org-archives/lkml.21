Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798160528;
	b=jot0GBetKG1C2YEVkQWIK1PJt2vD1UTPTiLjQclhypFka7Kzr4YB2JUHmmrngwaQRKxB
	 xi9x6nO3Admj2eGRY3Aoid3e4VxNfye8Vg6n1Z7OWQrelDaLCnThglVrJrZuj6rEzG3F+
	 HlFQgTOYgSZs1DLCYB2EqTYACzRpL7TOe+W1wiDu5P0R2h/6WIBgpILbtvCL3xu2YDpww
	 JtBxoReWse3PeK5nMGt+y1tCtyd3jnVbVPJTINx1KQkc0g87JCvyJPnDK1BkJ++3jX4ce
	 FbzRh/gQ+AafmcBovH1CP4EiN8wGLqvDfbdIgNNDnUpHst7aRDMihsI1sQxrpZvRdTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798160528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=URgKqiZOERAoGaKzxzQc4VUO4VCiIXOLQrN3LRko2tg=;
	b=pKsgeD+9VtvBOllAUVOgTuoYoP+QIV/w2gMKLcbSbvGNKJukqy7f8TgjXhkyAUobrrFF
	 /OqyCAPMAqUCubp5WV7Jjc6f77bj7NDFuCjJyNhu2/fCotrxohnaARS64V3Yd/2Ce0CVC
	 JqkGSRmqJOFw26DC6cDE6DBQQCyax7RzvdmF9atYHvVf2Zf8b83ObVkTPxx7FJ7jSQOLL
	 whOwczU3j+S4zK5D4tEDTg/N6gISUH1rfwhFVRlhaAp6/CVY5bGjjSc60Yjq/noh+Z3yH
	 TdtI4ji3TOm6y8IP8km0RlTAzEV59wesBFqSZlqHnnJm6G7aUfgMcon1QxxVadaRfvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wSN//1KS";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D8B606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 01:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wSN//1KS
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso5791651eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160527; x=1798765327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=URgKqiZOERAoGaKzxzQc4VUO4VCiIXOLQrN3LRko2tg=;
        b=wSN//1KSB1IQ2KiHYs1G/VpKuIojzRDfHXfZQJPaWFiBKW5K89Yu6QwULl4raNqr0x
         k8TdsT9sU/D+9TQb5YSBIhWkOB9aEn8zvdscEFCHaGdJDOw8vw5+a0AdLXAfIzvgVfDi
         tM2iOvIFaBctZxg5e5SbyGFqyV3LsBXm0YVsZzi6SKF/ee1WtXRlRrhYPwUarqmzwbUR
         UZxWP3IhkfWzjpMzxtQ+Fsr0gPYrFtfqvu75gdyLAnO5+r0HMmK1DMpviyQlVZa6ToW4
         wxTVQlIZyxJqfsQFS+SRnsHCZ6jdGFe8hQIsbjJNjXVf2aswPkhNpupmmTldzVjFaEv6
         wr9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160527; x=1798765327;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=URgKqiZOERAoGaKzxzQc4VUO4VCiIXOLQrN3LRko2tg=;
        b=dGoDRlJ1k8ih/NfuRJN9pmGCLyxAnBplhEneGiJOVegywhnI9agSej2r4LhVGdBoMl
         UktcGwx1tu4AgEPu+Yn1+4KTk4ydK1QxR55EKKVAbwVbZ8hl9BBPM76Zmbskno8YcTyE
         sDyatKXoZNWtfxPIGzW/IVtN8HotodfRTLO73wCulh6kgLv0AtT8GRQSGX2VY4HbsoTf
         GTRrOoKfOT04koIgFJ9SQtqGRMNM6qfjQ4tgVXvLKzih7ot8rcpbafn4xidDSUPA2Fne
         JOJ1vabig9eptue2FLzmlk1jYN40cMWzhI08u310poFKtZfDgzWzOjoYdhp1qYLOtrP+
         RmEA==
X-Gm-Message-State: AB4q+uF8+3DseRAbTFb8/gO9VODKbZili9/lceGHK5YJnC4jllhrCEh+
	EoEvVJ9bN6g0E3pj8mB6qA2W8EHfOmhmZ81/Wx43dYTaQ3Bl3sjYB93K
X-Gm-Gg: AZFdTZeg0dVyv7Nbj5IP17K8cf1nZUs0KONF88opY8Hi9724zVUGuIrIhtiqdO78FlE
	ADhUCzt9SPnIV0FWvV/CYX2668te9JPcdevG73YXzbgWpaq9HyvC6caVW3CQE7AvyHbEt8quL0j
	tKo94Wl2sqnrxdcEyNjUrV5dU+XV2zI2ShXBnBqln/NnDvx2Qvvk25TlFjQ8jIqYBjFqIFV8ohi
	de48A4eEr2RlHu1N+y7871CXkAlx9Y4kTFAJ3B7dX+uR6Bw/8LjQM7/MkDOYDkL/7H1ZN1UFnpO
	gEXGDraGLDqB9pWQN2dDZcw4B3FCkdu8tHLJ5MYgY8XXC5l/uB88k8RM6OrnD3HGjaYL8R7JAj0
	iEXskvEuKze33VFtJvZFrr7BLXIK/0Joa9w79kIyoHChojbE6ypl5yJkdzfdJE/6ZXvQ2/Gmy2s
	bfoHe2WT9wgfDfU0mlSPbEBPqiFi6XGvhDpEiIZpYLC33XefqcHnEN0PatcROT8xg18aiqhovKi
	SNPz4zRrJ5TAREIaFItJz3b3RSiZSc7rStqWfnNcdpbSqYrbQeZwcVFTXfmBiqHjZ2lTfOGUZsO
	DEzuTNpQ3FQk91nL6lHVwpgkadXvc+oU4WO5l2ICSSR5652fcWzZa3QOXHMCoU6PV4ArrL7/2+x
	uai+HidaVQ6/a1eI=
X-Received: by 2002:a05:693c:25c6:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38b180cdfa6mr14309212eec.2.1798160526194;
        Thu, 24 Dec 2026 17:02:06 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm6167156eec.11.2026.12.24.17.02.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 17:02:05 -0800 (PST)
Date: Thu, 24 Dec 2026 17:02:03 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-input@vger.kernel.org
Subject: [git pull] Input updates for v7.5-rc0
Message-ID: <ay3AeooLvJt_KDm4@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi Linus,

Please pull from:

	git://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git tags/input-for-v7.5-rc0

to receive updates for the input subsystem. You will get:

- Updates to the touchscreen helper to parse touchscreen-x-mm and
  touchscreen-y-mm properties for axis resolution along with KUnit
  tests, and updates to wacom_w9000, goodix-berlin, and apple_z2 so
  they use or preserve the computed resolution

- Input handler and force-feedback fixes: preventing s16 negation
  overflow and 180-degree force inversion in fixp-arith and
  ff-memless, avoiding signed overflow and undefined shifts in joydev,
  and propagating EVIOCSFF copy errors in evdev

- Support for STMicroelectronics FTS5 touchscreens in stmfts and its
  device tree binding, along with fixes for reset readiness, system
  resume when open, FIFO event parsing, slot validation, and axis
  transforms

- Support for the Cypress touchkey controller on Samsung Galaxy S6
  (cypress,zeroflte-touchkey) in tm2-touchkey and its device tree
  binding

- Fixes and cleanups for hid-rmi, acked by Jiri Kosina, hardening
  report and transfer bounds, failing short output writes, limiting
  0xff stripping to attention reports, fixing suspend, reset work, and
  page-0 tracking, avoiding GFP_ATOMIC allocation with hard IRQs
  disabled, and adopting scoped cleanups

- Updates to Synaptics RMI4 F12 to fix Data1 size bounds and read only
  object data on attention interrupts to improve SMBus report rates,
  plus enabling SMBus/RMI4 mode on ThinkPad P14s Gen 2i (LEN2072) in
  the synaptics driver

- Removal of obsolete drivers: legacy platform-data-only lm8323 and
  lm8333 keypads, and yealink and cm109 USB VoIP handsets, which also
  lets non-phone CM109 audio and radio devices bind to usbhid without
  blacklisting

- Removal of legacy platform data support from ads7846, tsc2007,
  max7359_keypad, and regulator-haptic, along with filtering and IRQ
  cleanups in ads7846 and tsc2007, and conversion of soc_button_array
  to software nodes and IRQ resources

- Hardening and cleanups for the Logitech ADI joystick driver fixing
  out-of-bounds writes in packet reading and two-stream merging and
  validating ID packet axis and button counts against model tables

- Fixes for wacom_w8001 resolving disconnect teardown order and probe
  lifetime races and assigning distinct phys paths to pen and touch
  devices

- A fix for serport deferring write_wakeup() notifications to a worker
  to break a UART port lock deadlock when serio drivers such as
  I-Force transmit from their wakeup callback

- Driver bug fixes: full 44-byte touch reads in silead, Elo 2700 touch
  release in usbtouchscreen, dedicated IRQ debouncing and dropping
  BUG() on wake IRQs in gpio-keys, preserving the shared UART RX pin
  in rb532_button, wakeup event reporting in pm8941-pwrkey, and PM and
  teardown fixes in s6sy761, xpad, cyttsp5, bma150, and psxpad-spi

- Bounds-checking and memory-safety fixes across matrix_keypad,
  mt6779-keypad, lpc32xx-keys, tegra-kbc, applespi, goodix_berlin_spi,
  max7360-rotary, db9, spaceball, adafruit-seesaw, and amijoy, plus
  converting cyapa, elan_i2c, and synaptics-rmi4 to 4-argument
  i2c_smbus_read_block_data()

- Device tree binding updates adding MediaTek MT8173, MT6595, and
  MT6895 keypad compatibles, Goodix GT970 support, and touchscreen.yaml
  and power supply properties for Hynitron CST816x

- Assorted cleanups, Kconfig fixes, and managed resource conversions
  across the Dreamcast Maple drivers (maple_keyb, maplemouse,
  maplecontrol), da9055_onkey, adp5585, ep93xx_keypad, omap4_keypad,
  nxp-bbnsm-pwrkey, ti_am335x_tsc, n64joy, drv260x, cobra, amikbd, and
  Asus Transformer EC drivers.

There will be a conflict in arch/arm/mach-pxa/spitz.c because dropping
ads7846 platform data removes an include from it while the legacy PXA
board files were deleted. Please resolve it by deleting the file.

Changelog:
---------

Aibing Chen (2):
      Input: adi - use scnprintf() for the device name
      Input: cobra - use scnprintf() for the device physical path

Alexander Letuchiy (1):
      dt-bindings: input: mediatek,mt6779-keypad: Add compatible for MT6895

Andreas Kemnade (3):
      Input: gpio-keys - do not rely on debouncing capabilities of dedicated irqs
      Input: gpio-keys - do not BUG() on requested wakeirqs
      Input: cyttsp5 - use dev_err_probe() to hide EPROBE_DEFER

Arina Kharlamova (1):
      Input: bma150 - fix runtime PM usage count leak in open

Cong Nguyen (1):
      Input: psxpad-spi - use devm_pm_runtime_enable()

David Heidelberg (5):
      Input: stmfts - wait for controller ready after reset
      dt-bindings: input: touchscreen: st,stmfts: Improve example
      dt-bindings: input: touchscreen: st,stmfts: Introduce STM FTS5
      Input: stmfts - support FTS5
      Input: stmfts - restore touch after system resume with the device open

Dmitry Mikushin (3):
      Input: synaptics-rmi4 - f12: pass Data1-relative size to process_objects
      Input: synaptics-rmi4 - f12: read only the object data on attention
      Input: synaptics - add LEN2072 to smbus_pnp_ids for ThinkPad P14s Gen 2i

Dmitry Torokhov (71):
      Input: s6sy761 - fix error handling in power management paths
      Input: drv260x - switch to using fsleep()
      Input: wacom_w8001 - fix teardown order and device lifetime
      Input: wacom_w8001 - assign distinct phys paths to pen and touch devices
      Input: wacom_w8001 - use ACQUIRE() for interruptible mutex in w8001_open()
      Input: da9055_onkey - switch to using managed resources
      Input: lm8323 - remove driver
      Input: lm8333 - remove driver
      Input: touchscreen - parse touchscreen-x-mm and touchscreen-y-mm
      Input: wacom_w9000 - rely on touchscreen_parse_properties() for resolution
      Input: goodix-berlin - set default resolution before parsing properties
      Input: apple_z2 - set default resolution before parsing properties
      Input: stmfts - do not abort event parsing on non-touch events
      Input: stmfts - validate slot ID in touch events
      Input: stmfts - use touchscreen_report_pos() for coordinates
      Input: cyapa - use 4-argument i2c_smbus_read_block_data()
      Input: elan_i2c - use 4-argument i2c_smbus_read_block_data()
      Input: synaptics-rmi4 - use 4-argument i2c_smbus_read_block_data()
      Input: ads7846 - consolidate coordinate filtering logic
      Input: tsc2007 - drop platform data support
      Input: tsc2007 - remove unneeded memory barriers
      Input: tsc2007 - fix minor coding style issues
      Input: tsc2007 - do not register input device without IRQ
      Input: tsc2007 - use IRQF_NO_AUTOEN when requesting interrupt
      Input: tsc2007 - drop unnecessary cast in tsc2007_calculate_resistance()
      Input: tsc2007 - use scnprintf() when formatting phys string
      Input: tsc2007 - drop redundant error message on IRQ request failure
      HID: rmi: return error on short output report writes
      HID: rmi: only strip trailing 0xff bytes from attention reports
      HID: rmi: validate read data report and protocol transfer bounds
      HID: rmi: fix device lifecycle, suspend, and reset work handling
      HID: rmi: re-select page 0 across device resets
      HID: rmi: avoid GFP_ATOMIC allocation with hard IRQs disabled
      HID: rmi: do not mutate shared platform data template
      HID: rmi: use put_unaligned_le16() to populate output reports
      HID: rmi: use scope-based cleanup for mode feature buffer
      HID: rmi: switch to scoped mutex guards
      HID: rmi: remove dead code and reorder report write helper
      HID: rmi: clean up coding style and logging
      powerpc/configs: drop CONFIG_INPUT_YEALINK from ppc6xx_defconfig
      Input: yealink - remove driver
      powerpc/configs: drop CONFIG_INPUT_CM109 from ppc6xx_defconfig
      Input: cm109 - remove driver
      Input: ads7846 - drop platform data support
      Input: ads7846 - simplify sample filtering
      Input: ads7846 - remove unneeded memory barriers
      Input: ads7846 - remove unused code
      Input: ads7846 - fix minor coding style issues
      Input: max7359_keypad - drop platform data support
      Input: max7359_keypad - fix coding style issues
      Input: regulator-haptic - drop platform data support
      Input: regulator-haptic - fix coding style issues
      Input: soc_button_array - use resources to set up IRQ info for gpio-keys
      Input: soc_button_array - use __free() cleanup facilities to free memory
      Input: soc_button_array - convert to software nodes
      Input: maplecontrol - simplify maple_device retrieval in open/close
      Input: maple_keyb - convert to devm
      Input: maplemouse - convert to devm
      Input: maplecontrol - convert to devm
      Input: maple_keyb - fix style issues
      Input: maplemouse - fix style issues
      Input: maplecontrol - fix style issues
      Input: maple_keyb - remove redundant 'new' buffer from struct dc_kbd
      Input: adi - fix out-of-bounds write in adi_read_packet()
      Input: adi - bound two-stream packet merge in adi_move_bits()
      Input: adi - validate ID packet axis and button counts
      Input: adi - use explicit fixed-width types and const tables
      Input: adi - simplify device name formatting
      Input: adi - use dev_warn() in adi_id_decode()
      Input: adi - use BIT() and GENMASK() for bitmasks and bit checks
      Input: adi - clean up formatting

Eliav Farber (1):
      Input: adp5585: use devm_blocking_notifier_chain_register()

Gabor Juhos (1):
      Input: rb532_button - don't configure GPIO direction during probe

Geert Uytterhoeven (2):
      Input: Enable compile-testing for KEYBOARD_ASUS_TRANSFORMER_EC
      Input: Enable compile-testing for SERIO_ASUS_TRANSFORMER_EC

Gerard Marull-Paretas (2):
      dt-bindings: input: touchscreen: hynitron,cst816x: Reference touchscreen.yaml
      dt-bindings: input: touchscreen: hynitron,cst816x: Add supply

Guanglei Zhu (6):
      Input: joydev - avoid signed overflow in the broken-axis correction
      Input: db9 - enlarge the Saturn multitap packet buffer
      Input: mt6779-keypad - check the reported row and column
      Input: lpc32xx-keys - reject matrices bigger than the hardware has
      Input: tegra-kbc - check the pin numbers from the device tree
      Input: joydev - avoid an undefined shift in the legacy 0x read

Hossein Naghdbishi (1):
      Input: cyttsp5 - use devm_regulator_bulk_get_enable()

Ian Rogers (1):
      Input: ff-memless - fix 180-degree force inversion from s16 negation overflow

Iván Ezequiel Rodriguez (1):
      Input: evdev - propagate EVIOCSFF copy errors correctly

James Hilliard (1):
      Input: serport - defer write wakeups to a worker

Jiang Tianyou (2):
      dt-bindings: input: cypress,tm2-touchkey: add cypress,zeroflte-touchkey
      Input: tm2-touchkey - add support for cypress,zeroflte-touchkey

Lee Jones (3):
      Input: matrix_keypad - validate GPIO counts against matrix limits
      Input: xpad - flush presence work on xpad360w_start_input() failure
      Input: goodix_berlin_spi - validate SPI max transfer size

Li Ruijian (1):
      fixp-arith: Keep the 16-bit negative peak in range

Maoyi Xie (1):
      Input: silead - read the whole touch report

Michael Auer (1):
      Input: pm8941-pwrkey - report wakeup events

Muzaffer Kadir (1):
      dt-bindings: input: touchscreen: goodix: Add binding for GT970

Peng Fan (4):
      Input: ep93xx_keypad - use devm_pm_set_wake_irq()
      Input: omap4_keypad - use devm_pm_set_wake_irq()
      Input: nxp-bbnsm-pwrkey - use resource managed API to simplify code
      Input: ti_am335x_tsc - use resource managed API to simplify code

Pengpeng Hou (1):
      Input: n64joy - explicitly depend on INPUT=y

Pepe García (1):
      Input: usbtouchscreen - release Elo touch on untouch status

Roman Vivchar (1):
      dt-bindings: input: mediatek,mt6779-keypad: add mt6595

Ryan Brue (1):
      dt-bindings: input: mediatek,mt6779-keypad: add the MT8173 keypad

Shirong Zhao (1):
      Input: max7360-rotary - reject a zero step count

Siqi Chen (1):
      Input: adafruit-seesaw - check i2c_transfer() return value

Thorsten Blum (4):
      Input: amijoy - remove amijoy_phys
      Input: amijoy - fix memory region leak on registration failure
      Input: amikbd - mark amikbd_keycode as __initconst
      Input: amikbd - use ARRAY_SIZE() in amikbd_init_console_keymaps()

Tristan Madani (1):
      Input: applespi - validate ACPI property buffer length

Weidong Wang (1):
      Input: spaceball - zero the driver state on allocation

Diffstat:
--------

 Documentation/.renames.txt                         |   1 -
 .../bindings/input/cypress,tm2-touchkey.yaml       |   1 +
 .../bindings/input/mediatek,mt6779-keypad.yaml     |   3 +
 .../bindings/input/touchscreen/goodix.yaml         |  35 +-
 .../input/touchscreen/hynitron,cst816x.yaml        |  11 +-
 .../bindings/input/touchscreen/st,stmfts.yaml      |  30 +-
 Documentation/input/devices/yealink.rst            | 226 -----
 MAINTAINERS                                        |   6 -
 arch/powerpc/configs/ppc6xx_defconfig              |   2 -
 arch/sh/boards/mach-ecovec24/setup.c               |   1 -
 drivers/hid/hid-ids.h                              |   4 -
 drivers/hid/hid-quirks.c                           |   2 -
 drivers/hid/hid-rmi.c                              | 503 ++++++-----
 drivers/input/evdev.c                              |   5 +-
 drivers/input/ff-memless.c                         |   6 +-
 drivers/input/joydev.c                             |  23 +-
 drivers/input/joystick/Kconfig                     |   2 +-
 drivers/input/joystick/adafruit-seesaw.c           |   2 +
 drivers/input/joystick/adi.c                       | 301 +++++--
 drivers/input/joystick/amijoy.c                    |  21 +-
 drivers/input/joystick/cobra.c                     |   4 +-
 drivers/input/joystick/db9.c                       |   5 +-
 drivers/input/joystick/maplecontrol.c              |  74 +-
 drivers/input/joystick/psxpad-spi.c                |   9 +-
 drivers/input/joystick/spaceball.c                 |   2 +-
 drivers/input/joystick/xpad.c                      |   6 +-
 drivers/input/keyboard/Kconfig                     |  25 +-
 drivers/input/keyboard/Makefile                    |   2 -
 drivers/input/keyboard/adp5585-keys.c              |  18 +-
 drivers/input/keyboard/amikbd.c                    |   8 +-
 drivers/input/keyboard/applespi.c                  |   9 +-
 drivers/input/keyboard/ep93xx_keypad.c             |   8 +-
 drivers/input/keyboard/gpio_keys.c                 |  20 +-
 drivers/input/keyboard/lm8323.c                    | 813 ------------------
 drivers/input/keyboard/lm8333.c                    | 213 -----
 drivers/input/keyboard/lpc32xx-keys.c              |  10 +-
 drivers/input/keyboard/maple_keyb.c                |  66 +-
 drivers/input/keyboard/matrix_keypad.c             |   7 +-
 drivers/input/keyboard/max7359_keypad.c            |  27 +-
 drivers/input/keyboard/mt6779-keypad.c             |   3 +
 drivers/input/keyboard/omap4-keypad.c              |   8 +-
 drivers/input/keyboard/tegra-kbc.c                 |   8 +
 drivers/input/keyboard/tm2-touchkey.c              |  53 ++
 drivers/input/misc/Kconfig                         |  28 -
 drivers/input/misc/Makefile                        |   2 -
 drivers/input/misc/bma150.c                        |   8 +-
 drivers/input/misc/cm109.c                         | 940 --------------------
 drivers/input/misc/da9055_onkey.c                  |  59 +-
 drivers/input/misc/drv260x.c                       |   2 +-
 drivers/input/misc/max7360-rotary.c                |   3 +
 drivers/input/misc/nxp-bbnsm-pwrkey.c              |  15 +-
 drivers/input/misc/pm8941-pwrkey.c                 |   3 +
 drivers/input/misc/rb532_button.c                  |   2 +-
 drivers/input/misc/regulator-haptic.c              |  29 +-
 drivers/input/misc/soc_button_array.c              | 219 +++--
 drivers/input/misc/yealink.c                       | 950 ---------------------
 drivers/input/misc/yealink.h                       | 206 -----
 drivers/input/mouse/cyapa_gen3.c                   |   8 +-
 drivers/input/mouse/elan_i2c_smbus.c               |  36 +-
 drivers/input/mouse/maplemouse.c                   |  43 +-
 drivers/input/mouse/synaptics.c                    |   1 +
 drivers/input/rmi4/rmi_f12.c                       |  20 +-
 drivers/input/rmi4/rmi_smbus.c                     |   4 +-
 drivers/input/serio/Kconfig                        |   3 +-
 drivers/input/serio/serport.c                      |  40 +-
 drivers/input/tests/Makefile                       |   1 +
 drivers/input/tests/touchscreen_test.c             | 209 +++++
 drivers/input/touchscreen.c                        |  18 +-
 drivers/input/touchscreen/ads7846.c                | 506 +++++------
 drivers/input/touchscreen/apple_z2.c               |   2 +-
 drivers/input/touchscreen/cyttsp5.c                |  51 +-
 drivers/input/touchscreen/goodix_berlin_core.c     |   4 +-
 drivers/input/touchscreen/goodix_berlin_spi.c      |   3 +
 drivers/input/touchscreen/s6sy761.c                |  59 +-
 drivers/input/touchscreen/silead.c                 |  20 +-
 drivers/input/touchscreen/stmfts.c                 | 549 ++++++++++--
 drivers/input/touchscreen/ti_am335x_tsc.c          |  93 +-
 drivers/input/touchscreen/tsc2007.h                |   5 +-
 drivers/input/touchscreen/tsc2007_core.c           | 181 ++--
 drivers/input/touchscreen/usbtouchscreen.c         |  15 +-
 drivers/input/touchscreen/wacom_w8001.c            | 372 ++++----
 drivers/input/touchscreen/wacom_w9000.c            |  10 -
 include/linux/fixp-arith.h                         |   8 +-
 include/linux/input/lm8333.h                       |  24 -
 include/linux/platform_data/lm8323.h               |  34 -
 include/linux/platform_data/regulator-haptic.h     |  26 -
 include/linux/platform_data/tsc2007.h              |  23 -
 include/linux/spi/ads7846.h                        |  45 -
 88 files changed, 2321 insertions(+), 5141 deletions(-)
 delete mode 100644 Documentation/input/devices/yealink.rst
 delete mode 100644 drivers/input/keyboard/lm8323.c
 delete mode 100644 drivers/input/keyboard/lm8333.c
 delete mode 100644 drivers/input/misc/cm109.c
 delete mode 100644 drivers/input/misc/yealink.c
 delete mode 100644 drivers/input/misc/yealink.h
 create mode 100644 drivers/input/tests/touchscreen_test.c
 delete mode 100644 include/linux/input/lm8333.h
 delete mode 100644 include/linux/platform_data/lm8323.h
 delete mode 100644 include/linux/platform_data/regulator-haptic.h
 delete mode 100644 include/linux/platform_data/tsc2007.h
 delete mode 100644 include/linux/spi/ads7846.h

Thanks.


-- 
Dmitry
