Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452757;
	b=N7q7PGsM+SpLJlUNnvBut9rVfWNI9+Hs8mj4sKbcsEWFpbXRpq68+Mq9XcHrLP0FQhNE
	 7tFZcucvK+QAz3O2LBQP29kIXIacuqDfnX4FH/Rcm9pu6DXfKyS4lwA/lizYqFjESE1os
	 UFc6aQPfCGn7MUgYqBvfDxBtTGm/qeDdV3Pa+HjKFh2+ImgC+KkyOTcJ/sZxoPWrb/mwF
	 9/0cf+zLLGOAD17y6MoCk43HC8ZK0xpoQ+gAsf6EJ0gV4UBlM7XXbDaZkpwQds36z9tKz
	 hy3eP7KabNxxd0X7NsAFQ6VRpTUNNoGFpm5fMMdpeathJmuScI0jb0cmVGgk1MEgRhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=/KdW2L5lZnbrQjnIC1INODxAZeTOOuPgV+ZqW6OEnKo=;
	b=3g3F0G2R8FxDOs5SWPcjGwdxQRpMzZtpvNGAeh08rqfXO47K8hTxI7S9fxn9V1SdvmlE
	 oLWi3RdvdtoZ1D/gBHVR19DkGkYEV2c6KunoMF2kS0jzA8OFTUwPLNyxO1UAFQM+XAdIh
	 TNrkJw2/D+hxocFwXAJqCuv/eS7Z1qrO7JZr9QsP9/7+yH+RLMJvcXvb669mCGkL5/rsj
	 mRbmFcdtQeD5ulKbL1r2OR4KlTzzF9unPJeA8hRSkrY8n2hydNSbvH5krbK5OhW4bASBq
	 M0WPQuUzHEne/eYQa3gUHiY8IVw33sq+o0+e69nBTqVlkA/oFC/4MmoJgYtX1BbnyiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDhxWYGt;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 683F6606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 683F6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nDhxWYGt
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so12466eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452757; x=1797057557; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/KdW2L5lZnbrQjnIC1INODxAZeTOOuPgV+ZqW6OEnKo=;
        b=nDhxWYGtdinL+6K2zyz5+8wo9z5qe2jKErEuGHxrvgS5ho8RVUFehSa8MYqdzmT8J6
         zMiTVKFyZgUoq0PzMn/ikJCnY1teO3Bjfz6SJY7ZIap7Nv5yuGvVruXTlW52Tj9iq6lB
         GUN84pEc+WutPhjHoZCtoB/SjEv8GQA9pJ7zC1ZuDLmtwRF7hqJ/O13FnTFU+HjhEhKS
         mwyTNsIXtGcFu9DqgW/x2Ql0nwXOE+qAWEoiqzdfrRA4fdvF9e/Ww8OuRscZPXML6gIV
         LzBeG38Akp392HaG++Jh3/wAMJVncGcXBMhY/sGKdMDQUrSueqbqa773lTpCiw/5dXyG
         Uciw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452757; x=1797057557;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/KdW2L5lZnbrQjnIC1INODxAZeTOOuPgV+ZqW6OEnKo=;
        b=RqO7c+6MYGHkPEuEW/Dr77wpRzM6GHeO2hIHvsJRS785ZGEiMU5cjN1X2EcTJ+7S0J
         ggZdtdzRUTvAkhwLLT1XiokF4BV6AFCfIlkCiJpLn5Sw95QmRD9LYIkCdIdKKPH+bczO
         eTn6E7uxUQ2pGXGDciYYfUBj+LgvM5o6iB93g99oYGi4Uu2wdPxbVCocaoW59LVmXZaJ
         mtPD32RbNjYJGA32oKM1xZ1zklYL3oATAI8y3pEo0bAdOHEziYV4NfkgJgoSokD++BSi
         Z7YNijUcLulxGELpxBmf1ngC+TpkAxAhP42VdYLE/8WmNIhyk6N5qAR7lmOISMKreRwI
         l5Gw==
X-Forwarded-Encrypted: i=1; AL+hErG66hM+ro54zHuT0MNKcC/GZiu6dFr9n6Fel3phP9VJX5cX69JdAomkO1JXoTAoeUWA5Aqu/WggfbX4GTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG782nB9v8C7z4tX/rLuTxgyM0B93vJPwzN3pKg9jMOMlVX4XvI
	VfV6C2RI56q8JwYuSGlqm4PhR7WYUowaeOFA0zO/mVWk1/ACJ9dIyfYd
X-Gm-Gg: AZFdTZeV6nHjUYouVc6wOyoeWKgqWyi5thQu20ri31xNl7vtofDYPR7iHoTwArprrj4
	4MoM9NVqWZqtCXFm4MKmzlPKeetsW7bWsGRWsw1wmrxodj006BlLx3u4NaSX+xHp3fgvRUc6vTU
	iSxs3FSdYiIHdsRt0pFZA4YooY4E68c0YynVw3N/CpkotWqTomU8U6SMeEc87ax+ei2e7xv9RDA
	OVSEtakATIoM6f6wvdnLe2arvPKbXDHdmubXxy3oVXm0XCqmFyTIHNfqUbwFMl/VYqJYFLgQGHv
	9ad67a+UN1LIXF8vaN8DTqsJYSMeuWwI5u2371m2Mx9NufJfT5Oos0upWNFWTZ+RY1hQv62DzZq
	YKph0Z3gkyVqNtYkBRV6mPdQsf8UCG4ygDtA1c3Z0KcdVBNM94yp6D3d9GVQ6bln/vKfreY0qWh
	ayjVorGWCUkFPLPLWlRW0YvaPkLPAUevMcQEAK2hKkO2rXo5Eh9yiFgThlCO6Q2Orre3dTXgXXF
	iZYGPwKwiVgJygUJvAereVBaTxzkwiICrAkzye3/ovwvSB2y60ba/cFv4/sumtizlzoM19lp50v
	eBgXlEAwDd0xwHUdrTrBkTDtjElst8PPkX1qZv0sX1gU1flqAITPj3hvHLXx03pII97wmAL7Fnt
	cKpm6j/knaJs+YGlFIxt9UaXquCYE1k38Y06G3cE=
X-Received: by 2002:a05:7300:8d:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38751fc5b63mr4103167eec.3.1796452756579;
        Fri, 04 Dec 2026 22:39:16 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:15 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 00/12] pinctrl: Fix firmware node reference count
 underflows
Date: Fri, 04 Dec 2026 22:38:28 -0800
Message-Id: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGWxE2sC/yWMSwqAMAwFryJZG/BTKngVcaE11YhUaf2BeHejb
 h7Mg5kLAnmmAGV0gaedA89OII0jMEPjekLuhCFLMp3K4MLOrH5Ce7i5I7R8otJK6dzkTdFaEHH
 xJPcXreqfw9aOZNa3BPf9ABoSAQd2AAAA
X-Change-ID: 20261202-pinctrl-fwnode-fix-464463c3a7bf
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

Several pinctrl drivers for MFD or auxiliary sub-devices call
device_set_node() or device_set_of_node_from_dev() during probe to
attach a parent or child firmware node onto their registered device.
Doing so mutates dev->fwnode or dev->of_node concurrently with sysfs
readers such as uevent_show() and causes firmware node reference count
underflows, out-of-sync OF/fwnode pointers (as in pinctrl-max7360, which
also risks secondary software node underflows), or premature software
node teardown when platform_device_release() runs. In addition,
pinctrl-da9062 overwrites an MFD_CELL_OF child DT node without dropping
its reference, and pinctrl-cs42l43 drops an OF "pinctrl" child reference
via devres while the device still holds it (causing a double-put and
potential UAF on dynamic OF nodes) while also falling back to the parent
codec OF node when the optional child is absent.

First factor out DT controller scanning into dt_find_controller() and
fix non-hog DT lookups so sibling devices sharing a controller's DT node
do not try to re-claim hogs via get_pinctrl_dev_from_of_node(). Then,
instead of mutating registered devices in probe, add an optional fwnode
field to struct pinctrl_desc (mirroring struct gpio_chip). Keep the
pinctrl core DT-agnostic by holding firmware node references in
struct pinctrl_dev and struct pinctrl, replacing
get_pinctrl_dev_from_of_node() with get_pinctrl_dev_from_fwnode(), and
releasing both references before freeing them on teardown.

Update all nine affected drivers in drivers/pinctrl/ to pass their
controller or GPIO chip firmware nodes directly via pinctrl_desc.fwnode
and gpio_chip.fwnode, leaving no device_set_node() or
device_set_of_node_from_dev() calls in drivers/pinctrl/. For
pinctrl-cs42l43, restore NULL when an OF parent lacks an optional
"pinctrl" child node, drop the manual fwnode->dev assignment so
gdev->dev manages fw_devlink ownership, and release its firmware node
reference when probe returns instead of via devres.

Dropping pinctrl-cs42l43's probe reference on return relies on the
companion patch "gpiolib: Hold firmware node reference for gpio_device
lifetime" so gdev->dev holds its own reference across device_del() and
for any userspace chardev lifetime (because pinctrl is registered first
in cs42l43, devres teardown keeps the node referenced by pinctrl core
until gpiochip_remove() returns). That gpiolib fix in turn depends on
"driver core: swnode: fix release with shared primary fwnode":
https://lore.kernel.org/lkml/20261202-swnode-shared-primary-fix-v1-0-7ff23caaa1ed@gmail.com/

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
Dmitry Torokhov (12):
      pinctrl: devicetree: Factor out dt_find_controller() helper
      pinctrl: devicetree: Do not re-claim hogs for sibling devices
      pinctrl: Add optional fwnode to struct pinctrl_desc
      pinctrl: da9062: Fix firmware node reference count underflow
      pinctrl: as3722: Fix firmware node reference count underflow
      pinctrl: max77620: Fix firmware node reference count underflow
      pinctrl: madera: Fix firmware node reference count underflow
      pinctrl: rk805: Fix firmware node reference count underflow
      pinctrl: pef2256: Fix firmware node reference count underflow
      pinctrl: cirrus: cs42l43: Fix firmware node reference count underflow
      pinctrl: max7360: Pass parent fwnode via pinctrl_desc
      pinctrl: ep93xx: Pass parent fwnode via pinctrl_desc

 drivers/pinctrl/cirrus/pinctrl-cs42l43.c     | 36 +++++------
 drivers/pinctrl/cirrus/pinctrl-madera-core.c |  3 +-
 drivers/pinctrl/core.c                       | 18 ++++--
 drivers/pinctrl/core.h                       | 10 ++-
 drivers/pinctrl/devicetree.c                 | 91 ++++++++++++++--------------
 drivers/pinctrl/pinctrl-as3722.c             |  4 +-
 drivers/pinctrl/pinctrl-da9062.c             |  3 +-
 drivers/pinctrl/pinctrl-ep93xx.c             |  4 +-
 drivers/pinctrl/pinctrl-max7360.c            |  7 ++-
 drivers/pinctrl/pinctrl-max77620.c           |  3 +-
 drivers/pinctrl/pinctrl-pef2256.c            |  4 +-
 drivers/pinctrl/pinctrl-rk805.c              |  4 +-
 include/linux/pinctrl/pinctrl.h              |  5 ++
 13 files changed, 102 insertions(+), 90 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261202-pinctrl-fwnode-fix-464463c3a7bf

Thanks.

-- 
Dmitry

