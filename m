Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761663;
	b=iqWZwYGGg9CTBKzRZ0hl7ptwzvrrY6tgyxXaBFckBUSek7s7yPkkLLml4ftokVZYzt/a
	 YkOzdN+CWSuqVyq4RisPbP4sT1XhfapOg+fUL1awt+dWn4gmWuZuRXCsCWPtw7/I3xnCG
	 acq7fdSlN0XSEtUjYzGw2ubyAuCDdod+/+1hSCppYjZ0SVIGrcjEA8254+iDtdCpZPmCq
	 TgiWOJm/sfinmNalHjCTL/FLwfTBjsP8wB18eGwRGOsLjuO5Hzkg68/EMDOEhYakwlWF6
	 prKzTzBnIJLWnYFn1K4HZq8N7o3HSlq092CD87N/RMUzTuUCi/TPSH8PAokFkOfUVeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V9j2FGj85cLtvHmtINDhaPU9g+99qiBUnWEgvkHTOwY=;
	b=vlYNcOWlGRcwJ1QWg9DxzMgy50cs9h268ttf6WXTjkBieAKVePPLhIFyEVQ4vy7dezPc
	 4uMG+7sbmHTdSSj7ak99mkOBjj1750AAo1SjGa5lw6vVKx9jXvrkfoqFD8APenNrrwzzc
	 sfrhxfhtl20zWGYgy6i/+PTO8NpnomCEhamG5yPv2cLW/F2+yZMGc7ptaY5qmT7muyDsj
	 cBfkixioaYH0PwiujPgS4hkphWWOldcG4jAycDdopPhWSyROk1Eb/FV42e9nOa5Lgw7fg
	 H8MnTQ4McYODSXiK4A9TfzpFARXzzRMv8lslxVIBEC1zrx39er+OzWKOhDN4U5/4iKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVeMxeHf;
	arc=none smtp.remote-ip=74.125.227.137
Received: from mail-pj2-f9.google.com (mail-pj2-f9.google.com [74.125.227.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219DB606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219DB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rVeMxeHf
Received: by mail-pj2-f9.google.com with SMTP id d9443c01a7336-2f5333128f7so10983575ad.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761662; x=1798366462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=V9j2FGj85cLtvHmtINDhaPU9g+99qiBUnWEgvkHTOwY=;
        b=rVeMxeHfsXFDPi4VYDdKmNfINH0kg9mKHoF4+rxjYdA3p9UO7zvSsr97wygbsXHpge
         fNdTnzE6lYnsXgQLkgt5GayWwlnyZgS+vxWU2GC/QxoVEX1yCXnJWx1KQBoARfkz93ZF
         NIfFml1gxu7WOBPId8/SY6GIP//3eKPal5imE5GEPxhABZQegXrC0cCSuRI1ryjRCKpb
         3vd3636JTOhZfS5hqs4Y9iet6Q/gchDGOJKsMrDgERJf3M/XncMxGsox/I0TRWseXhvP
         zxlrPpqk36ymZp+aLDz5WuEws0LPaWwdAuKit0pDGi3ts42xRZYyaXRcUPOb2BmQCa/k
         zJFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761662; x=1798366462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V9j2FGj85cLtvHmtINDhaPU9g+99qiBUnWEgvkHTOwY=;
        b=Q/+gkbQjkQeYiun8viEj1OUoVVnNqng7brWPwl9AQEWqKtsMhfsrU16qKRabVqI9r0
         nhxMS9MhbGleLsGG2HDcHFOtk2i4ktzVwsi2TNfRkKlJ9YyZECmWIb2qkXYCUDRBY1b6
         4X///na3FE/+CWy5vlP1G9SuApgUOb7p0lvPUqwoxEIGN6MnrSmcNTuSQGesVYDXdXf6
         BVaA9u1S1Gl0xPvmVb4eHQmAhYjsjZWED5Q+b1zuhse2+YKk0jcgFmbSprA08imLv9fn
         TR5WlM3TKUdx+1c11hG6Es8Uvv+56WAH6x8o7/fHFdaTV5X/NYlY42b9ZQ79K8AERNf0
         nkeQ==
X-Forwarded-Encrypted: i=1; AL+hErEYvZShjl5peth5xATEcoKLxHLaho+RwoaU56/rfC2GLLlSK1MEoHSwZMdDJdyHB0rndAz2z0DA2Wff6O8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrCgBukph39WdpIhUolbFjfizJ3y2vnyKkxIwICoMR6CwEFQDb
	ljTrw6cyRfFLx9kte1y+TcDHxQaq3H1vAFcW5D6AZ5nZc47sVJzph/9O
X-Gm-Gg: AZFdTZcfZhz7lDElHKi+vNJgP/iBURVK11ahXiy3DF14iAqVD0cv6IChULmkQ33hOGX
	0tmhSH48WDTUk4/9S1VR7e1HQytWnDZcHdzyxEmfQAIxNyrcSBBC/nBikDKiJ8E+FyCKK8WV8Hm
	FCa/F9kpLPeiScO1l4rJoP2E0tU4xb29QvsXMozPAjAwC1i34NNZfwY5q3XQsn3dpBhmqs03YDp
	fRVbL/RhAJyRwHRrmV5fj161etXJJydVIUnU0mWAvKXUP9amPzmwe5XkgSvV2dfxlYtE57HpI9H
	gSsUpV0Rm6ufcjc5E+emBMOTT9O25V0pylXY5BBlhXfgLD8+/SQu9JSl8d5EH8VTVGYpHraM2cI
	h5ahaxr2wPSQ79e9j6ZMVG3k5l5uX0WzDLOP9+iXUpW9qlqlA1qdjnzqn+uUtaEEIAMIjmg7afr
	jQEHaMSEeO9ePozbCuifCFnJYcDpe8QUyz9w9pDChRa/6iZegO9b2TKnDq5XFY8pxqMdo9xqifa
	X+8C9av3mlR2oCmumVTKnpJepC1Wo+XBwYzrp88jeYbfd0LaUSP5ohNfY305Oe3QwUEFXvzca91
	H2DiUewY/LrXEJbAkE6P5NFONZWJ1ptL7KFZIUrpzEHhgTNqQoEBzQ==
X-Received: by 2002:a17:903:1b67:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f58cfc4944mr31672685ad.60.1797761662211;
        Sun, 20 Dec 2026 02:14:22 -0800 (PST)
Received: from AERO17 ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm23808435ad.2.2026.12.20.02.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:14:21 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Yixun Lan <dlan@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	linux-gpio@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/9] gpiolib / reset: resolve GPIO references via gpiolib
Date: Sun, 20 Dec 2026 18:14:01 +0800
Message-ID: <20261220101410.70485-1-cyan2254650260@gmail.com>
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

This series moves fwnode GPIO reference parsing and translation for
reset-gpios into gpiolib and adds explicit bank ID support for
multi-bank controllers sharing a single firmware node:

- Patch 1 updates software_node_get_reference_args() to return the
  stored ref->nargs when nargs_prop is NULL and nargs is 0, with a
  KUnit check in property-entry-test.c.
- Patch 2 adds bank_id and has_bank_id to struct gpio_chip and struct
  gpio_device, exports gpio_device_get_bank_id(), and adds internal
  gpio_device_find_by_fwnode_and_bank().
- Patch 3 sets the bank ID in multi-bank controllers sharing one
  fwnode, uses it directly in of_gpio_threecell_xlate(),
  of_gpiochip_add_pin_range(), of_gpiochip_add(), and
  gpiochip_irq_select(), and removes of_node_instance_match.
- Patch 4 adds PROPERTY_ENTRY_GPIO_BANK() and teaches gpiolib-swnode
  to parse 2-cell and 3-cell references while preserving 0-arg
  swnode_gpio_undefined references.
- Patch 5 adds gpio_device_find_by_reference() for OF and software
  nodes.
- Patch 6 updates gpio_shared_dev_is_reset_gpio() to resolve the
  reset-gpio software node via gpio_device_find_by_reference() and
  match the resolved gpio_device and offset against entry->offset.
- Patch 7 makes reset-gpio read fwnode_reset_n_cells from
  platform_data and return 0 from reset_gpio_fwnode_xlate().
- Patch 8 converts __reset_add_reset_gpio_device() to use
  gpio_device_find_by_reference() and encode a 3-cell software-node
  reference when gpio_device_get_bank_id() returns a bank ID.
- Patch 9 adds KUnit tests in drivers/gpio/gpiolib-kunit.c covering
  3-cell bank lookup, multi-bank deferral, and
  gpio_device_find_by_reference().

Changes since v3:
- Rebased onto gpio/for-next (7744d7b5ca3e).
- Replaced v3 Patch 2 with explicit bank ID support on gpio_chip and
  gpio_device plus 3-cell software-node references as suggested by
  Dmitry Torokhov (Patches 1 to 4).
- Avoided premature fwnode->secondary fallback in
  swnode_gpio_get_reference() by invoking fwnode_call_int_op()
  directly, and guarded of_gpio_flags_quirks() with if (lflags) in
  of_gpio_device_find_by_reference().
- Updated gpio_shared_dev_is_reset_gpio() to use
  gpio_device_find_by_reference() so both 2-cell and 3-cell reset-gpio
  software nodes are handled.
- Expanded KUnit tests for 3-cell bank references, deferral on
  unregistered banks, primary deferral with secondary fwnode, and
  invalid nargs.

Changes since v2:
- Replaced gpio_device_find_by_fwnode_args() with
  gpio_device_find_by_reference(fwnode, propname, args, offset,
  lflags).
- Reused of_find_gpio_device_by_xlate() and of_xlate_offset_flags()
  in gpiolib-of.c.
- Simplified reset_gpio_fwnode_xlate() to return 0 directly.
- Added KUnit tests.

Changes since v1:
- Moved specifier translation from drivers/reset/core.c into gpiolib.
- Added support for non-2-cell devicetree GPIO bindings, multi-bank
  single-fwnode controllers, and OF flag conversion.
- Updated gpiolib-shared reset-gpio matching to use entry->offset.
- Derived fwnode_reset_n_cells from platform_data in reset-gpio.c.

Verified with KUnit (drivers/gpio/.kunitconfig with
CONFIG_DRIVER_PE_KUNIT_TEST=y: 30 passed, 1 skipped due to
CONFIG_OF=n) and W=1 -Werror builds for arm64 with COMPILE_TEST,
x86_64 with CONFIG_OF=n, and x86_64 with CONFIG_GPIOLIB=n.

Pufan Jin (9):
  software node: return stored argument count when nargs is 0
  gpiolib: add explicit bank ID to gpio_chip and gpio_device
  gpio: use explicit bank ID in multi-bank controllers
  gpiolib: swnode: support 3-cell bank references
  gpiolib: add gpio_device_find_by_reference()
  gpiolib: shared: match reset-gpio against translated entry offset
  reset: gpio: derive fwnode_reset_n_cells from platform data
  reset: core: use gpio_device_find_by_reference() for reset-gpios
  gpiolib: kunit: add tests for bank references and
    gpio_device_find_by_reference()

 drivers/base/swnode.c                   |   2 +
 drivers/base/test/property-entry-test.c |   9 +
 drivers/gpio/gpio-brcmstb.c             |   1 +
 drivers/gpio/gpio-lpc32xx.c             |   1 +
 drivers/gpio/gpio-mt7621.c              |   1 +
 drivers/gpio/gpio-spacemit-k1.c         |  13 +-
 drivers/gpio/gpiolib-kunit.c            | 476 ++++++++++++++++++++++++
 drivers/gpio/gpiolib-of.c               |  99 ++++-
 drivers/gpio/gpiolib-of.h               |  20 +-
 drivers/gpio/gpiolib-shared.c           |  74 +---
 drivers/gpio/gpiolib-swnode.c           |  95 ++++-
 drivers/gpio/gpiolib-swnode.h           |   8 +
 drivers/gpio/gpiolib.c                  | 133 ++++++-
 drivers/gpio/gpiolib.h                  |   7 +
 drivers/reset/core.c                    |  75 ++--
 drivers/reset/reset-gpio.c              |   6 +-
 include/linux/gpio/driver.h             |  44 ++-
 include/linux/gpio/property.h           |   3 +
 18 files changed, 898 insertions(+), 169 deletions(-)


base-commit: 7744d7b5ca3e2db8d51101af766cf5dcffb75028
-- 
2.56.1

