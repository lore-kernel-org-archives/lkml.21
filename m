Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188225;
	b=EFhpCB1lly2YzsXrlGx4ult577dTh0JzMpY2DZXraF0HZrKi2pm8SOUdnd2k9XAIfdL/
	 wz1Z7xUwi4DpMFUV890yE/TAGC9c34XRiyk+40T202wRawBJ7K9wnCDk9kxnnaxiEKBU2
	 yzXFre+XFLvBbbdHk8QYz78b3M7zm9CM4a2D9Oe+dxs6FH92kKP5tSmwj11KV8MJwkqwO
	 sEtXaeJzzqe+wC3Ypks1OIqXTpMYRM9npzsYFu7vS9Vfi13gBdwk57VHOjqHadFHtqxti
	 KrkauayOPMHM+InAgr1Hgeqzji7yULfVH7LYWtM3JnDremzkhCjfaNPXuEphUOvixvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fe/UOG6oLk4F+WRhXji0oGTqHQgSqy3qwB2KozgvhU4=;
	b=2z7aLatjhuRck7jiOKS3eH91wpRdNS+LltCEByOfb/pYhyZVqlnrnKZpVE17hxuzMXXQ
	 c0tkxdwPAAm2gL1igbRZZ27AToh6J8BPwDFieQy5pPSnY3JbEQtIx7FlNkjF86MN0mWIw
	 IFmXGF4pJfak5mUhkYQMMIFG+xNqmeeMI3tNac0wzIkryRNUaYc2hO5LkJD1a9Z6IfeNA
	 aos/0UP6S7NSq2kvk2JyTyJvpWPu+lXvbUabvZQyrOW8KckVgVwzVRhGJgTSeA/bB0PMv
	 xFGwp5re1Et/H0NYGezwsvnHqcvDrPEzIpRKT2TRSFKXxKXAFGymXPff5dW2GUiOVYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHEFbDVv;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D266A606A680
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D266A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IHEFbDVv
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57391a89682so1368297b6e.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188224; x=1797793024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fe/UOG6oLk4F+WRhXji0oGTqHQgSqy3qwB2KozgvhU4=;
        b=IHEFbDVvd7X/ALKsOTEFyCo1CB7O3+599cTb+29drYxjEERUQUi4BRRRx1NFgV7qg1
         cLZSu2M9G9B46AmkfkxUO2ToHyOBafulV9sjYGJMidA4rqjSORysvjRa0BFxiSeB1csu
         4IEqYG94ziIPsh/fCuRkmIxOibtl76RwzlgYwf2c2GPdIbtlgf7XerZXOB6SH/5ygijp
         pSSd+y9mK2pZZtvglvdTkpaELnBHh2TePOIvvWakvIoWrsFlqe0ZNqSFumyCBychKF78
         boqum3WbC/HXo9xq7XPBssqJZhQ2nyTQdlzjtgRPgOzA0hLAw6RkFBb7a/Z/gjqvt+CR
         0HBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188224; x=1797793024;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fe/UOG6oLk4F+WRhXji0oGTqHQgSqy3qwB2KozgvhU4=;
        b=OnmxZ3A45K2mhjspJpVmShAUdnvw8XoZwDaBY9oqN05jt1HRvJkZW3xCntRobzNlid
         AIjb9PT9VOPDjfT4bgv7JjewUr5Mhb3/VmAvEllUw+hEjLkIB0vPp4rxoaHEYYOksx+T
         3uekydVFVDOx13ctFNvz76dN51Zsei6C094Hd/S524j7Yth5191+UXiZwb7LXEmn0dKq
         AaBW1tNOWed+ekq3p4USYl/m9mhlym1WIU1qEXSAGAKXC69UbFuSiN01HtQL+XYC2Xzp
         g2LV9KWSo3Nj/zUP4Jdyv6VvLfggBryIEH3+1vFTsdIkmiUHVdFgDNRpkvcn+Sjix/Lq
         HkfA==
X-Forwarded-Encrypted: i=1; AL+hErGBG0hyOK3zSbk46NHYsN3l8zW5Lj03SEWvAKGNQLwdT/Cqcysx1jKxm6JioicYlQZi5UWiuNxbUz91oUs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8CBhhy44GxhcEG+i8JT3Oy9X05ElI7bvoofOb+bSnYX3BQaPpw
	l0vREBKPxbJxIa0GVG+jQi2Z4EieBfsqtgnOPWelGa9pt5TzO3TEVTsM
X-Gm-Gg: AZFdTZeYToT2v+vaf93wC3f+7etfy/PNFp2WqYWAZwWiqr9ljc4yA6aU0Z4hYOH5TvV
	oRAUqxR0KfFh0OwAJP3gqPZueXyu4AVbwX6loN0euRH6GVHcmwm20E+44iVj5ydIC7ss1iX21AB
	cr7sy43sU4zqVwCw7RN/cL6MDiVrw/u4nhdfOy0Bg8zWUwqvEvFANjpPC8MLqMIi6yL0NvBzzrK
	Or6iBooFDxncpSkI6YEUAhRV24oCZUsMDg8dpbUWULMGGRqcqr/2YiuK+f2KzjGqSbNyMV7Lkxw
	ew34DiZDRftThsN5CFYQzgg87alE8Xf9IOhBG7LjCENjIx4fgHLJCLFcLXmQqRDaNxSEJMG81hI
	vZSnYN9ab+OQiWuUrWSMaiXpxuit/zf3yknitEarznKV/qdhSD5+QcUDdBVZ5HGhXh+9BiprZgF
	4tYCUyZVzeqUHlupqtkQ3e067OsqrnEyaia45FNCtU1VieOXAmMzYQLmto5uJIM4hfXV6JbXoV7
	elT4TPiW/bTg9l7CcTIvLwZ9JWc1aSp3/T8ydHjspW6cF8WglGnipGZKukDHksNWmZmeNJ6IwtS
	um/CHCUFRi1+PfQWgOkNtvElltqFqwXJt0TGKiWXqe+mAsY=
X-Received: by 2002:a05:6808:2383:b0:557:4340:4d47 with SMTP id 5614622812f47-57fedbed82dmr5104475b6e.35.1797188223698;
        Sun, 13 Dec 2026 10:57:03 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236f8fsm4356287b6e.17.2026.12.13.10.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:57:03 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/6] gpiolib / reset: resolve GPIO references via gpiolib
Date: Mon, 14 Dec 2026 02:56:50 +0800
Message-ID: <20261213185656.204894-1-cyan2254650260@gmail.com>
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
reset-gpios into gpiolib:

- Patch 1 adds gpio_device_find_by_reference() for OF and software
  nodes, parsing the first GPIO reference in a named property on the
  consumer fwnode and translating its arguments and flags in gpiolib.
- Patch 2 makes swnode_find_gpio() prefer a consumer's parent
  gpio_device when its fwnode matches, so multi-bank controllers sharing
  one fwnode resolve the bank selected by of_xlate().
- Patch 3 updates gpio_shared_dev_is_reset_gpio() to match the
  reset-gpio software node offset against entry->offset.
- Patch 4 makes reset-gpio read fwnode_reset_n_cells from platform_data
  and return 0 from reset_gpio_fwnode_xlate().
- Patch 5 converts __reset_add_reset_gpio_device() to use
  gpio_device_find_by_reference(), moving "reset-gpios" parsing out of
  __fwnode_reset_control_get() and removing the #gpio-cells == 2 check
  for devicetree providers and the flag check in drivers/reset/core.c.
- Patch 6 adds KUnit tests in drivers/gpio/gpiolib-kunit.c covering
  gpio_device_find_by_reference() and parent gpio_device matching.

Changes since v2:
- Rebased onto gpio/for-next (7da9712c2b3c).
- Replaced gpio_device_find_by_fwnode_args() with
  gpio_device_find_by_reference(fwnode, propname, args, offset, lflags),
  moving reference parsing into gpiolib and dispatching on the consumer
  fwnode with fwnode->secondary fallback.
- Reused of_find_gpio_device_by_xlate() and of_xlate_offset_flags() in
  gpiolib-of.c so multi-bank OF controllers keep -EPROBE_DEFER when the
  owning bank is not registered yet.
- Simplified parent lookup in Patch 2 to gpio_device_find_by_dev() with
  kernel-doc.
- Updated Patch 3 commit log for gpio_shared_get_proxy().
- Simplified reset_gpio_fwnode_xlate() in Patch 4 to return 0 directly.
- Added KUnit tests in Patch 6.

Changes since v1:
- Moved specifier translation from drivers/reset/core.c into gpiolib.
- Added support for non-2-cell devicetree GPIO bindings, multi-bank
  single-fwnode controllers, and OF flag conversion.
- Updated gpiolib-shared reset-gpio matching to use entry->offset.
- Derived fwnode_reset_n_cells from platform_data in reset-gpio.c.

Verified with KUnit (drivers/gpio/.kunitconfig, 19/19 passed) and W=1
builds for arm64, x86_64 with CONFIG_OF=n, and x86_64 with
CONFIG_GPIOLIB=n.

Pufan Jin (6):
  gpiolib: add gpio_device_find_by_reference()
  gpiolib: swnode: prefer matching parent gpio_device
  gpiolib: shared: match reset-gpio against translated entry offset
  reset: gpio: derive fwnode_reset_n_cells from platform data
  reset: core: use gpio_device_find_by_reference() for reset-gpios
  gpiolib: kunit: add tests for gpio_device_find_by_reference()

 drivers/gpio/gpiolib-kunit.c  | 322 ++++++++++++++++++++++++++++++++++
 drivers/gpio/gpiolib-of.c     |  79 ++++++++-
 drivers/gpio/gpiolib-of.h     |  14 ++
 drivers/gpio/gpiolib-shared.c |  70 ++------
 drivers/gpio/gpiolib-swnode.c |  55 +++++-
 drivers/gpio/gpiolib-swnode.h |  12 +-
 drivers/gpio/gpiolib.c        | 116 +++++++++++-
 drivers/gpio/gpiolib.h        |   3 +
 drivers/reset/core.c          |  61 ++-----
 drivers/reset/reset-gpio.c    |   6 +-
 include/linux/gpio/driver.h   |  15 ++
 11 files changed, 638 insertions(+), 115 deletions(-)


base-commit: 7da9712c2b3ccf28eb0775bb21370fd9cee6d243
-- 
2.56.1

