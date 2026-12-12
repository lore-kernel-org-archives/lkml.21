Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112955;
	b=AI8EnNzLPdti6QYZE95ZB1wF7/jOiiRok7M3lMy/8olWEUGKTYkQ/C8PgTGLLfuj+1PT
	 kA/NmmyP3qM9WYpXlsNqq4j7qQzsTnT7vqMAbvsiXdZdQfPUdc5l/SdFfa9fAJpunWtXL
	 26S4F/d1ZmD5ojVhjuiKJe8znXgn7Btt0Y14e53r6Ujk3MwqZWmnnSYGPAlr0sA9qR1H2
	 FfD4xvTct5ouvGS+NwqqZqkK7q+GN4/IX4Chpmn0So1YKQz+hA86+EGKXjZunoaIP2pw9
	 cX1BF/HdqFaQb6LJnvivOrk6Ag6/e1rIpEEZsj9/awwDvLeHoNlESjaYwMpH0ALFupw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gsR4eixYCSjHoOyzg20/td8yvmLuzbbLNAWE0Fjy8I0=;
	b=E7gWv8BLZuZFZ9DJyaVOiomgZdlzNJCS3Cn0Q3DI/Chd7ZGF4NWo4NjV061pxGfvbTSN
	 vw2hBkAaA/gx16Ikdoyhf0ha/6dlI0rqEI2ohv7zirvU4/kgaCF2jXkow77rSNHNhZneV
	 4Xk8MeIHKZSaZn0xvccRMJs5ZjNlfwT4FlnXtLUYC5uKw1kXtvN19TSa7gy2qU6XiQxPc
	 X5DscpzRMtmzSiEif9V10mnsHwrNJFzRYpbXqqsC/2yIP7UsmN2Q2mURsyGIXGHm/Yrtt
	 RljqU1e+F7kpGMWbYH2GjeXBgBm0mY2HhSz2RzvGWIhcTu8cCdFjQMWmDV4qRMHxocA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHSn6nwZ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20485606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20485606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yHSn6nwZ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1050013f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112952; x=1797717752; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gsR4eixYCSjHoOyzg20/td8yvmLuzbbLNAWE0Fjy8I0=;
        b=yHSn6nwZTH8rHT+HRn6W97HuooHme51krBOcb0dB9rkOn61QFmRULmrE7PgmdhYIlj
         vIupU8SEH7r2c6RLdP39iEHei5ryoIe3sfwAtEkMHa5Jv/N+4z2+kcmQhfv35fwogoIn
         ubVEnGYF2jrdP1uGGvz3BVcXfMomNsIxvMPkg/cryzYYiPdYkcfiYuxYDGIlGTeZwqVH
         DGZ7p7gLFGTkU1HshZGq4GdEfxbDhti99VMOiP7yR2ruQGnpNPGUxiLsxiSpXWV+eUuS
         T1T/9Sg3p6HRh7Px5sXn25BZ1JN10jQQ49xMefJJidLQtAfIvcffv64M0287ASrHtgJj
         u/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112952; x=1797717752;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gsR4eixYCSjHoOyzg20/td8yvmLuzbbLNAWE0Fjy8I0=;
        b=XwH+p71v059Nmc6od7mLVMLCBc9NilkHqKyehUPJXaG9vyMfSGZ6tBL25xk7Ax/9Ho
         z/x1ROnhRwl4SoQAQHMsRPa5VjRS12jIFmRh0hI/L5YoxibjDKmQUjX7TyBqlC1VXoSs
         CEFn+bER/MW31Acjst6NJPToPFxxU3DrC0ktfeniW92jkomXsIV6d0Hm4i6XjGLqbdJt
         UhQAujrl6J4Oh96oW9RSoyzac0yknzucGfC3W0Xa982H146uliUh4Zi5S7Wxm8g0SMDv
         7nQufL7oz/N52FC9FFZYcZAiCn4GvkzYOXzoUTRACnZbs3YR/+FqphJJ2dtk5qGkRdxe
         5mgg==
X-Forwarded-Encrypted: i=1; AL+hErGxL7+uxOEEcdqrKE9tcuFC0kUi6dSEErTOqTxFNFfAEVeTbwVKuktIxEII6tM4PjkxOoW0b9IhR5lb0Es=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmTDO8AfsXNQXs8fkOeWPakJYUXjj1afE5EqtpPZF+6OVqSWxL
	nrYdHz8rYY0xE8Uo9X3Z23yNX4JuIVEmKdfDZZjhABrPzuEN/iETg3ov
X-Gm-Gg: AZFdTZe2kJYj7LEgRJbRvYbF68ePsGuc5Fwy8ojwxtozTs9ykFZF6qIMSMR9UAoxJqe
	OWMDkO9Mw77tMv4+dbiKm33NQrM7nIXms2WDyuHp2qE0Hcnem9ucXpyC3bg9OR47/SYHHabpyhu
	nw1673uhyWQjg4KpbqbYhL1vdPx3uciDxnEqWAHI4ZVHw30ww0T2uM+bGVHCba6seviaBQ1NDRV
	sO3Qz3pLmXTULxJdNIGqSdMOUBAF9lKsAqYM8C455DEq0+VqTsLUYHpsleYSZDVzjqsciemr0Z5
	mh2PvDG94lYCOLqNZKNbZhrieG5J/yQcCwQBVTHNHUywqyHXBGPfOHyn4iq7s5kTCgg+mrkDUkE
	ClkS3O/G/M8TW4Ldi/CwGzCdkocJ6nJ/oca9ORPbdU95iBvddfD/m5dl7YnAVt6tn6v03EakZgj
	IYx1q/0N/4Nc8HyB+9cLJQf+8l5Jvg7gp1qf5Huxkh50QwB7SC1mOWw0jakRuB45tHWqlvM/zkw
	gOaT4bds873fy/bmuc3H9xbvHf3X/11cNIOg6oL1Mwn+AO8uqlebbtUlR5CL0VULki4aL1FKi6K
	dbod+a3JHxCv/UwwVAFtP0SeVxf3WV0HnEf3b98SYJnWpU9qKw==
X-Received: by 2002:a05:6000:4b0d:b0:4af:e519:cce5 with SMTP id ffacd0b85a97d-4e4b198db79mr6706901f8f.3.1797112952204;
        Sat, 12 Dec 2026 14:02:32 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:31 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>,
	Maarten Brock <Maarten.Brock@sttls.nl>
Subject: [PATCH v5 00/16] HID: ft260: add UART and GPIO support, plus I2C fixes
Date: Sun, 13 Dec 2026 00:02:06 +0200
Message-ID: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

Mainline supports only the FT260's I2C bridge. This series adds the
UART/TTY interface and GPIO on top of it, and carries the I2C fixes
made alongside them [1].

Patch 1 is Christina Quast's v4 serial driver, ported to the current
I2C code. Patch 2 holds the fixes it needed on hardware and the fixes
for the review findings in the patch 1 code. As agreed with Jiri, the
series keeps the order in which the code was developed, and each patch
keeps its own author. So the UART work is split: patches 7 and 8 add
flow control and the modem pins after the GPIO and I2C patches.

The v1, v2, v3 and v4 threads:
https://lore.kernel.org/linux-input/20260822213941.98882-1-michael.zaidman@gmail.com/T/#t
https://lore.kernel.org/linux-input/20261030223637.86907-1-michael.zaidman@gmail.com/T/#t
https://lore.kernel.org/linux-input/20261114230800.1344401-1-michael.zaidman@gmail.com/T/#t
https://lore.kernel.org/linux-input/20261117200423.19561-1-michael.zaidman@gmail.com/T/#t

Changes in v5:

After the review of Linus Walleij [3], v5 drops the four sysfs files
of patch 3 that selected the pin functions: gpio2_func, gpioa_func,
gpiog_func and uart_dcd_ri. The gpiochip enables GPIO2, GPIOA and
GPIOG only when the chip reports them as GPIO at probe.

All 6 issues that Sashiko reported on v4 are fixed. The v5 note of
each patch lists its changes. In short:

Patch 1:
The two I2C log changes are left out of this patch. Jiri Slaby
suggested a separate patch: patch 6 makes the pr_info() change, and
the hid_err() stays.

Patch 2:
Fixes for the issues reported by Sashiko on this patch, all in code
that comes from patch 1:
- TTY_DRIVER_RESET_SAVED_TERMIOS set, so a replugged chip starts at
  9600 8N1.
- xmit_fifo_lock taken with spin_lock_irqsave() at all sites, and
  write_room() and chars_in_buffer() read the FIFO under it.
- ft260_uart_install() calls tty_port_install(), and the port is
  added just before the tty is registered.

Changes suggested by Jiri Slaby in his review of patch 1:
- Sorted and direct includes.
- port.xmit_fifo in place of an own kfifo.
- An XArray in place of the sorted port list. When all tty indexes
  are in use, the probe fails with -EBUSY in place of -ENOSPC.

Patch 3:
Fix for the issue reported by Sashiko:
- No dev->gpio cache.

ft260_gpio_set() uses BIT(offset), as Maarten Brock reported for
ft260_gpio_output_cfg() in patch 8.

Patch 6:
Takes the pr_info() change from patch 1. The transport error keeps
hid_err(), with the text "failed with %d". The subject names the
transfer trace too.

Patch 8:
ft260_gpio_output_cfg() uses BIT(offset) (reported by Maarten Brock).
TIOCMSET reads the FT260_GPIO report, because patch 3 has no
dev->gpio cache (issue reported by Sashiko on patch 3).

Patch 9:
gpio2_func, gpioa_func, gpiog_func and uart_dcd_ri are not in its
attribute groups, because patch 3 no longer adds them. The other
changes are in the context lines.

Patch 11:
Fix for the issue reported by Sashiko:
- The reset work waits for the running probes of the chip before it
  unbinds the interfaces, and a probe that starts while a reset is
  pending fails with -ENODEV.

Patch 15:
Takes chip->gpio_lock around the FT260_GPIO read and write (issue
reported by Sashiko on patch 3).

Patch 16:
The spin_lock_irqsave() pairs and the tty_port_tty_get() and
tty_kref_put() pairs use guards too (suggested by Jiri Slaby).

Patches 4 and 13 change only in the context lines that patches 2 and
3 changed. Patches 5, 7, 10, 12 and 14 are unchanged from v4.

Testing:

The kernel is built from hid/for-next 720806515cb6 with KASAN,
PROVE_LOCKING and DEBUG_ATOMIC_SLEEP. The driver is built as a module
from the last patch.

The pytest suite [2] passed: 189 tests passed and 55 were skipped,
with no KASAN or lockdep report. 26 of the skipped tests need fault
injection; they passed with a test-only build of the driver that adds
it.

For the TN_189 workaround, a HW setup that resets the FT260 chip by
its RESETN pin ran 14,601 cycles. 180 of them hit the endpoint STALL.
178 recovered with one USB reset, and 2 with two (details in patch
11). The run used the driver before the four sysfs files were
dropped; the drop does not touch the TN_189 code.

Every patch builds with W=1 without warnings. checkpatch --strict
reports no errors. It warns once, in patch 15, for a quoted kernel log
line.

[1] https://github.com/MichaelZaidman/hid-ft260
[2] https://github.com/MichaelZaidman/hid-ft260/tree/main/tests
[3] https://lore.kernel.org/all/CAD++jLm3C1VZU5OSQ8OV03B-L=f=MjMnH5Sr9DF00cZ-jXKuGQ@mail.gmail.com/

Christina Quast (1):
  HID: ft260: add serial driver

Michael Zaidman (15):
  HID: ft260: uart: fix serial driver
  HID: ft260: add GPIO support
  HID: ft260: i2c: reduce driver module loading time
  HID: ft260: fix sysfs store failure notice for big numbers
  HID: ft260: i2c: reduce bus errors and transfer traces print severity
  HID: ft260: uart: enable flow control
  HID: ft260: uart: add modem pins control via ioctl
  HID: ft260: group sysfs attrs per HID interface
  HID: ft260: i2c: fix large write transaction failure
  HID: ft260: workaround for TN_189 errata endpoint STALL after
    enumeration
  HID: ft260: i2c: abort in-flight transfers with STOP before reset
  HID: ft260: i2c: reject an I2C clock outside the supported range
  HID: ft260: i2c: fix i2c_reset sysfs store return value
  HID: ft260: i2c: recover a bus held by a slave
  HID: ft260: use lock guards

 drivers/hid/Kconfig     |   10 +-
 drivers/hid/hid-ft260.c | 2621 ++++++++++++++++++++++++++++++++++-----
 2 files changed, 2332 insertions(+), 299 deletions(-)


base-commit: 720806515cb6921ab05caaa6f470f7054b56385e
-- 
2.43.0

