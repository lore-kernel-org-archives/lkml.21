Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797147127;
	b=FuQE+1oRXf5sy1fZZy4N56zsi/JfyJF6spSA+wmsC+kFYYKS4DONeJRpc4AR3pCu2gvr
	 OpEkvOAfrJbP+e8S4QFVvnFeqBgTu0/kzmgRfKUHgRkCR1bxI+S4ivWINtxmBhRUB4Jbf
	 24YvhpKMkG2PzqN+TzJkWwwajDgteaCY5qDndysGocZx96zuUEpOF1K58kre5YNCVPXTr
	 bGiqRfhIB5RO5q5FqC/ASedwpMg57CPDyFcNVtWbVKY9kgbsln225SRaSVjvQXJeQCMGh
	 zuAid6kV4k7CNMUU2Btz4jTmnpvN4XB6QI52bvx+ql8ILe4BmeF5DlghiUvoldiVoIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797147127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=kOwwlxdwgFDoQG/+tV/ngG4tuW4WWJtEbQGCsu2geOI=;
	b=m34rsSMR2OsG4BABsrQ0WT71d4vcDz2mL/UsvJVqWNIM7lIXfz3MeM5niFv3ilh3lcu1
	 VpPnQPdVRU8gqgPuGPH4oriO6bPpRR5qRAZLu4uZYmNiY0llYw+ufCjiTuPqKDlab2EHi
	 T0EGHCbNzT+tlvcPQwTl7oqhwDxEpwwZ8XaivdFGzgKpH632OnTwaqL20t03AGBN6QnI2
	 RAt+72fzzDYff46Xf41SxTzzHdt1hBBqfT0UYPTy6kd/HMIYIvYhwDx/NU+NSV1p3BZJc
	 rl6zJQomtFFfb6W+k5OBCjqeGJT2dT2rzog+W1IrbAtCOZ7qDE3IMe6z3cohrdMXykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SgdItQTR;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C1D606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SgdItQTR
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5912841eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797147126; x=1797751926; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOwwlxdwgFDoQG/+tV/ngG4tuW4WWJtEbQGCsu2geOI=;
        b=SgdItQTRT8ha9731sVHbfZOD08fyDtfS3WAaI6TrQLGp16qZtcV3HYF8Kf6VSxbCGU
         jOXELTMAIRgzZ7NHi4a/c8AKPnzXEGAnLGKq4JHb2REsbvzsh1hrL9HNZLdyzNR61d5a
         5qTlA4i0GRq6XlZglF4mcUXfxUIBa+43BKrDIhFbRqw+jA4ZcLz5em/Dz7ygQEuqJioU
         qJrOakq9RcaAnMPpUA5RGWmsMSjRGx9zEPPZ4NiCFnamczJ75KOf5HY7Jz3WXQaaqQ5X
         D4MsudluEdHxluQyGk/HLIJTT1v4rOHqpoHl4iDXE59vBAkXSivC8IF/2ZKS3eMd5IqS
         uVmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797147126; x=1797751926;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOwwlxdwgFDoQG/+tV/ngG4tuW4WWJtEbQGCsu2geOI=;
        b=QeazinVMwSIkgAOxGuXKrqJuKXJJ59w1uTEcmXAjph4H9VMJ1B1DBvLOBNpeTP8M6h
         HizVcbO9SYzYSFdGV9CFbmf6kxxapSMtpL30lvhfmKvWu3WldEUSMnDrVird4RLGsmG0
         cl54MkdzFNLc9CdylcFh5y3vIV6qghKcDTebAYuUcqARrWA/mJtF1rYKGQTjtt43Y7Xa
         d3KdZdh7nea94+4g42IfkFwC4FdbcpPkRTBRFthGV+zTdiC5ytzj+IWEbxAJmecZ1DtB
         uQEQfanAgxD3ViB9ET+3gXC7MPYhFUSiBzQyaIUXRJ9+m74jf0cJjvyJwskNZWX3sovd
         aUFg==
X-Gm-Message-State: AB4q+uEh6YZ31+je2ybo5p6Xso2NmaLUVkEq4L7tg0VzEx5f8jz+S0YK
	TqFXzh6fd27w+k+JN0VUySE3lKfl65iw/wrKDZVcjUg0qwSX4Ni0eNsx
X-Gm-Gg: AZFdTZcaGFxT7OSWqg0fabxZQJKsNMuXb/Nhxurq1m0i4GshxoAz0tmETn7q/bxHa8+
	vocfxLlfdBdL/242UAIm+O9Horbr4cahn2lvDZ5lHF1M/VtsoW31UNqSKoSeXZmIGHLQaWBf6rB
	QfqiemsRVf4P5PIbH0vvlmAwgcvr1+CqKn7AZ29TiyyRUEAH8C6EmaBqTX0FVl8WAXSJ32l3DiW
	oyx7YJ6x2FzkjsR/HDgb/DZemueB8P6GfJPgUxXab5pglU4uJCZJHBYwawYmeIlGphEY9LplfeJ
	8CJNCbYj+aCti7idP/rZRubayx9J5cLLOa5wNd2UEj1RDe/lIXmWzcIqAMdR6LxvZGFc8NQ8qD9
	KOI2AGnhv8UXwEOKntH4JK9izj9WAHk9KhQDYG90EqcyGFObXbhRalA+LAFLMf6TWL5FAE5uw+R
	PnpLy7HplZzHlyt9H/6ZYVzfLHS5BblXBm4KfXAt9dYFlHICVtHdkEHSM0prisSPma9rW5MOZUT
	Sto6ZmOjbekLBCwkvgALLobD2SrRuSjg4ACQjWR0vM8uMbrhdOi4p19UiK/5VX0VTP++AaZ+xXN
	pXxsRV73TxVkv6GH53lW6vREKQxHLoiTFH3cwJkhgDGB11yzbMRZN590nGsS5bZlequEiD8=
X-Received: by 2002:a05:7300:7f9f:b0:386:bc42:b5bd with SMTP id 5a478bee46e88-389fc953100mr3309111eec.25.1797147126262;
        Sat, 12 Dec 2026 23:32:06 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dc8e5sm14978162eec.21.2026.12.12.23.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:32:05 -0800 (PST)
Date: Sat, 12 Dec 2026 23:32:03 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-input@vger.kernel.org
Subject: [git pull] Input updates for v7.4-rc6
Message-ID: <ax5J7SOBViuHckrS@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

Please pull from:

	git://git.kernel.org/pub/scm/linux/kernel/git/dtor/input.git tags/input-for-v7.4-rc6

to receive updates for the input subsystem. You will get:

- A fix for the Synaptics RMI4 driver to check for NULL driver data when
  handling attention reports, preventing crashes if the physical driver
  failed to probe or was unbound

- Fixes for the xen-kbdfront driver to snapshot and bounds-check
  backend-supplied keycodes and check device pointers before use,
  preventing out-of-bounds bitmap reads and NULL pointer dereferences

- A fix for the applespi driver to synchronously disable touchpad
  registration work on removal, preventing use-after-free and devres
  corruption during teardown

- A fix for the Gravis Stinger joystick driver to zero-initialize its
  driver state on connect, preventing heap corruption or wedged packet
  assembly from an uninitialized packet index

- A fix for the cyapa touchpad driver to validate firmware image and
  record sizes during firmware checks, preventing integer underflow and
  out-of-bounds reads on malformed images

- A fix for the raydium_i2c_ts touchscreen driver to validate
  controller-supplied report parameters and propagate init query errors,
  preventing buffer wraps, divide-by-zero, and out-of-bounds reads

- A fix for the stmfts touchscreen driver to check the byte count
  returned by SMBus block reads in its status sysfs attribute,
  preventing unpopulated output and uninitialized stack data leaks

- A fix for the wacom_w8001 serial touchscreen driver to use
  reinit_completion() when issuing commands, avoiding lockdep warnings
  and races with late interrupt responses

- A fix for the matrix_keypad driver to hold the input device mutex
  across suspend and resume and only stop or start active devices,
  avoiding unbalanced IRQ disables and dangling scan work on unbind

- A fix for the axp20x-pek power button driver to skip IRQ management
  during suspend and resume when no input device was registered,
  avoiding manipulating IRQ 0 on Cherry Trail systems

- Fixes for the pinephone-keyboard driver to request its threaded IRQ
  before registering the input device to avoid unhandled interrupts and
  teardown races, and to fix a firmware node reference leak on probe

- A fix for the mt6779-keypad driver to acquire and enable the keypad
  clock before programming MMIO registers during probe, preventing bus
  aborts or dropped writes

- A fix for the goodix touchscreen driver to synchronize the interrupt
  line before restarting the watchdog while starting uploaded firmware,
  fixing bringup on devices such as the GT-912 on Lenovo Tab E7

- A fix for the ili210x touchscreen driver to widen firmware address
  types to u32 so 3-byte addresses reaching 64K are not truncated during
  firmware updates

- Fixes for the sx8654 touchscreen driver to use the proper soft-reset
  register address on SX8650 chips and check SMBus read errors before
  testing the conversion-pending status bit

- A fix for the Amiga mouse driver (amimouse) to invert the active-low
  hardware register bits so mouse button states are reported accurately

- Quirks for the AT keyboard driver (atkbd) to skip deactivation on
  Lenovo IdeaPad Slim 3 (14IWC11, 15IWC11 83WA, 17IWC11), Xiaomi Redmi
  Book Pro 14 2026, and all HONOR laptops so internal keyboards work

- An update to the xpad driver adding support for the 8BitDo Ultimate
  3-mode Controller for Xbox (2.4 GHz mode) so its Share button is
  exposed properly.

Changelog:
---------

Aibing Chen (1):
      Input: ili210x - widen the firmware address types

Andy Taylor (1):
      Input: atkbd - skip deactivate on IdeaPad Slim 3 (14IWC11)

Antoni Marzec (1):
      Input: xpad - add 8BitDo Ultimate 3-mode PID 201b

Chris Sutherland (1):
      Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 17IWC11

Cryolitia PukNgae (1):
      Input: atkbd - skip deactivate for all HONOR laptops

Daniel Palmer (1):
      Input: amimouse - fix the buttons

Eason (1):
      Input: atkbd - skip deactivate for Xiaomi Redmi Book Pro 14 2026

Fil Dunsky (2):
      Input: sx8654 - use the SX8650 soft-reset register
      Input: sx8654 - check SX8650 status read errors

Guo Zihao (1):
      Input: xen-kbdfront - bound the backend-supplied keycode

Igor Sousa (1):
      Input: atkbd - skip deactivate for Lenovo IdeaPad Slim 3 15IWC11 (83WA)

Lee Jones (11):
      Input: stinger - zero-initialise driver state in stinger_connect()
      Input: axp20x-pek - skip IRQ handling during sleep without input device
      Input: mt6779-keypad - enable keypad clock before programming registers
      Input: pinephone-keyboard - request IRQ before registering input device
      Input: wacom_w8001 - use reinit_completion() in w8001_command()
      Input: cyapa - validate firmware image size in cyapa_pip_check_fw()
      Input: synaptics-rmi4 - check for NULL drvdata in rmi_set_attn_data()
      Input: stmfts - fix i2c_smbus_read_i2c_block_data() check in status sysfs
      Input: matrix_keypad - only stop and start active device across sleep
      Input: applespi - disable touchpad registration work on removal
      Input: xen-kbdfront - check info->ptr and info->kbd before dereferencing

Luca Leonardo Scorcia (1):
      Input: goodix - sync the irq controller while starting firmware

Pooyan Azad (1):
      Input: raydium_i2c_ts - validate report parameters

Wentao Liang (1):
      Input: pinephone-keyboard - fix firmware node reference leak

Diffstat:
--------

 drivers/input/joystick/stinger.c            |  2 +-
 drivers/input/joystick/xpad.c               |  1 +
 drivers/input/keyboard/applespi.c           |  1 +
 drivers/input/keyboard/atkbd.c              | 36 +++++++++++++++++++++--------
 drivers/input/keyboard/matrix_keypad.c      | 10 ++++++--
 drivers/input/keyboard/mt6779-keypad.c      |  8 +++----
 drivers/input/keyboard/pinephone-keyboard.c | 30 ++++++++++++++++--------
 drivers/input/misc/axp20x-pek.c             |  6 +++++
 drivers/input/misc/xen-kbdfront.c           | 19 ++++++++-------
 drivers/input/mouse/amimouse.c              |  7 +++---
 drivers/input/mouse/cyapa_gen5.c            | 31 ++++++++++++++++++-------
 drivers/input/rmi4/rmi_driver.c             |  2 +-
 drivers/input/touchscreen/goodix_fwupload.c | 13 ++++++-----
 drivers/input/touchscreen/ili210x.c         | 17 +++++++-------
 drivers/input/touchscreen/raydium_i2c_ts.c  | 18 +++++++++++++--
 drivers/input/touchscreen/stmfts.c          |  5 +++-
 drivers/input/touchscreen/sx8654.c          | 13 ++++++++---
 drivers/input/touchscreen/wacom_w8001.c     |  2 +-
 18 files changed, 153 insertions(+), 68 deletions(-)

Thanks.


-- 
Dmitry
