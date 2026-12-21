Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891135;
	b=syq64iDC0iA9Q4YMl0kuI8+X4pWZYdd4zgwJ7FFqoN4682/dF2y0yb9Zat3WFVQ2VzEh
	 XN4A1wdkSSUo6cr14wtOz1pguCR7kgxmfQoRefjrIoYmT50zMxAaWx9OGfocIMFQsr+rd
	 FUnDz2si5VvdwRC1+Oh0Y0IYMxsKRo+a+zuhxWJg+ircmuUVKXv0h0yx0vStlkfgUaTZ0
	 iKuEI9gLt0+IRGjzfTCVLxQtovUpO7+AzfF0NdV2c6Z7ZG08zOpSk4IifOicQw4WRyFYw
	 O/Skz45ZTVEkXCJQ3M+Uhulz9VcYTnHr0i4Xxc89/VvpgCnRVhVJc+dguBHtDjeRH1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=K2cIZu8L99MXK6ElWorYfxX/QdNhMphhap0Je5Wdz1I=;
	b=rmTPbAe6EBUDMKEDj6ZjumHxTlNRUqxE6e/nnFvKtF1UxrIW1+F3VG5Erdz68WsKDEKg
	 K13NnDOzuEtLer2vAhdhbPuytS4we623kj8AtmIh/0pJ01sh1R67/86eatLnBAo8wkSmZ
	 xNOE9fnRF9CkvaQH/+k08Ox8WFSYi842NJeweZZ2XglGKQViW3HsKXuHB0GcDl8L4/5oJ
	 zv3mi31rOkMZqzvX6twqiSr+Mkd5TyKOIOiMLvsC/gHg99bO7NU5Vw2IRUIVv1InEQ9Jo
	 hb6ivKOq5XTQdcKAVbbJzZEzue+fcG1JI/MPGUB6OzyIG22vb9bh46fHqG2y6G0/g3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PJbF/Yux";
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CC6606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CC6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJbF/Yux
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b6202bd026so53744c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891134; x=1798495934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K2cIZu8L99MXK6ElWorYfxX/QdNhMphhap0Je5Wdz1I=;
        b=PJbF/YuxErJVDkQXu0KQni3Fb6mK0HvbnIQXT3Q509gUYG55DigKkvFsxQIzt4jm8g
         L5Q9rSpmnHKy1s8aNayO4JAXdr+PSjZJgfd7aGyVwiNG5mcHjXHLY8pCCWrmO/HU3HSv
         JV4BDBFeLXDFggru2UGL8vh1DGFWmQfmFpQD2MLHdlgXvPo3c1bFL/lqWyZ8B4fDEcyU
         NxT9jauP8QmaESR9Uo8PHlw2ESKoJ3yNsiYdWPafmHca+AaBjcshpLTsI9kzztHXvn6h
         Pi/S7Br9WQ05cF9RRRshfQxrjZtc7F03m+C+WnCKc2P6uYb2zYCMu1JeaFkb1/HpxQv5
         8a6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891134; x=1798495934;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K2cIZu8L99MXK6ElWorYfxX/QdNhMphhap0Je5Wdz1I=;
        b=ZfsRJ4GkVDbUmHPIcT0ZtQqOvm8Y6Qmg9yX/EZfwge5LJ4OLuXLjftqtIQIRCsxwIj
         7cdTpw2wVJb/5AbeVk8D4844TdrdZ4sg0rjXtt/vjhJ0ZRmSksUeb1Yy6wMS/9ZVq2ni
         sEsppR4nNJyTpQSFbf+T9gKWQll5jlmYS9lxKbNjheHSheMceP8Fq+4C+J4VOtj8jYTk
         h120+IwIO+ZJxQOzn5zXwivzV3Io+e4b6L7weACz1MuO5hfXFtXu16BRqdqTapx8RhsJ
         rfIWsCmdK7JmeoWfo7exCNRGzNhAR22jkjoG+0V+/W2rn47jIJo6QdFN5gbgUhAW3mWz
         OYPA==
X-Forwarded-Encrypted: i=1; AL+hErGWC7no3neP9veNuF07PiiHnzWaqmi+QcoAPAZ/qkBlgAU/ieyB/xcMqNw1P3YHmTynpa+/m1J6ffeNlJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGA2C3QjVrgAr9jKaPuX908CFbdk6eKLZe8gvHHTIe06QbgK5vo
	RKvMxXtaolebXXJLbrB9tETaq/QG1n4lt0K4sh4IOYA3H8xNKvQyhJ7kMMwFJayG
X-Gm-Gg: AZFdTZf7FYCt/EdFSCIxhNFkeZnvVstJ0SP1L5+0DsGtVQHfXWQ3oci11xyssce4YeI
	Klk4swqg6isPZ4oX3pBLtIMUxImedep5G9oanARxcT24FpXkscPisVtJlyl0ian2BbKyqHxVu6N
	Ev9CLIascet2adoCVuof73Umanpl29p7JAVJPu95/IRyt6r/S5oieN5U3k7HqjW/weYicy7fItO
	q8ClNM4tC02/qsrQz7fTH0BUELjhz6qsV5QLfGSYLa4f1ouMpwG6t8uxGOXG2vFKDIY+DvwsVzH
	4ZkP2jz35qaD8RfjBWEGfgCS6fSBiexBu8XQZAyFXZS0nt+tiKpl6hnS8Bn+faLTCrwaeKrzZxU
	drW40pdmJILedQtYoeyCSTGr7l1fLbK3sobC3aGNGQt0pUAWR0Gn+zkj5HW25Q94wOVbrAGYuvO
	OgWIxv5aK6Xy0yWMAxYj33NZw6ootNWXc46DHQEqSi+QmVonz3Pl78mYr6jryVdR3k3FFK+y94B
	nZco1sPIxfwB4YTx+/AnHgC3FvS9gQy56NfqEFOAHxpK6EOwm+BrkfEl1LEuqnFg7mb62IsN2wq
	y/t2kNEO4WPqr67f7Ang1evPhDjWPJOQi4dUNxD7Hu/2vFj8H/PQIb7/7jmVkDEHJk91O0ynaA8
	KqKfXzD+vvx1jkiJrCCA9kXUSrl4eFO4uj0moWbOjS6m/Wr6Hl9ogUHYpW4UnNAlhTYGSeXsDGh
	uizGw=
X-Received: by 2002:a05:7022:b14e:20b0:1c5:8625:9f81 with SMTP id a92af1059eb24-1c8ae99b3f1mr1266395c88.1.1797891134160;
        Mon, 21 Dec 2026 14:12:14 -0800 (PST)
Received: from lenovo (r186-50-68-169.dialup.adsl.anteldata.net.uy. [186.50.68.169])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm26351677c88.12.2026.12.21.14.12.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:12:13 -0800 (PST)
From: =?UTF-8?q?Luis=20Felipe=20Dom=C3=ADnguez=20Vega?= <ldominguezvega@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] Add Bitland EC driver for Lenovo ThinkBook 16p Gen 2
Date: Mon, 21 Dec 2026 19:10:37 -0300
Message-ID: <cover.1797890969.git.ldominguezvega@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797215076.git.ldominguezvega@gmail.com>
References: <cover.1797215076.git.ldominguezvega@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Lenovo ThinkBook 16p Gen 2 (AMD) keeps its fan and battery charge
control state in Bitland EC RAM that ACPI does not expose. This series
adds a platform driver that sets the battery charge thresholds and
creates an auxiliary device for the fans (patch 1), and a hwmon driver
that binds to it to report fan speed and duty and to switch each fan
between the EC fan curve and full speed (patch 2).

Both drivers bind only to the BIOS and EC firmware release whose EC
firmware was analysed (GXCN50WW, the final release). They share inline
EC RAM access helpers from <linux/platform_data/x86/bitland-ec.h> and no
state: each fan access is a single ec_transaction(), and only the
battery code uses the EC command mailbox, under its own lock.

Changes in v5:
- hwmon: drop <linux/mod_devicetable.h>, <linux/auxiliary_bus.h> already
  provides struct auxiliary_device_id (Uwe Kleine-König)
- platform/x86: drop the duplicated module-name paragraph from the
  BITLAND_EC Kconfig help (Sashiko review of v4)
- Add Guenter's Acked-by to the hwmon patch

Changes in v4:
- Split the hwmon support out of the platform driver into an auxiliary
  device driver in drivers/hwmon/ (Sashiko review of v1 to v3, hwmon
  subsystem policy); the platform driver now only sets the charge
  thresholds and creates the auxiliary device
- Move the EC RAM access helpers to a shared header
- Probe check now reads only the RPM high bytes, so a reading the EC is
  updating cannot fail it
- Add Documentation/hwmon/bitland-ec-hwmon.rst; linux-hwmon added to
  MAINTAINERS for the new files

Changes in v3:
- Reject an out-of-range end threshold read back from the EC before
  deriving a new start threshold from it (Sashiko review of v2)

Changes in v2:
- Clear the mailbox status byte before each command and verify the limit
  flags as well as the thresholds after setting a limit (Sashiko)
- Only clear a user limit, and verify the clear; writing only the start
  threshold without an active limit no longer touches the EC (Sashiko)
- Clamp the end threshold to 50 before deriving the start threshold, so
  end=49 gives 45/50 instead of 44/50 (Sashiko)
- Block pwm_enable writes from shutdown onwards under the hwmon lock, so
  a racing write cannot leave a fan at full speed across a reboot (Sashiko)
- Move the Makefile entry out of the WMI drivers section (Sashiko)

v4: https://lore.kernel.org/all/cover.1797215076.git.ldominguezvega@gmail.com/
v3: https://lore.kernel.org/all/20261213145730.1770845-1-ldominguezvega@gmail.com/
v2: https://lore.kernel.org/all/20261213142924.1736593-1-ldominguezvega@gmail.com/
v1: https://lore.kernel.org/all/20261213014233.901273-1-ldominguezvega@gmail.com/

Luis Felipe Domínguez Vega (2):
  platform/x86: bitland-ec: Add driver for Lenovo ThinkBook 16p Gen 2
  hwmon: Add Bitland EC fan driver for Lenovo ThinkBook 16p Gen 2

 .../admin-guide/laptops/bitland-ec.rst        |  54 +++
 Documentation/admin-guide/laptops/index.rst   |   1 +
 Documentation/hwmon/bitland-ec-hwmon.rst      |  45 ++
 Documentation/hwmon/index.rst                 |   1 +
 MAINTAINERS                                   |  11 +
 drivers/hwmon/Kconfig                         |  12 +
 drivers/hwmon/Makefile                        |   1 +
 drivers/hwmon/bitland-ec-hwmon.c              | 280 ++++++++++++
 drivers/platform/x86/Kconfig                  |  15 +
 drivers/platform/x86/Makefile                 |   3 +
 drivers/platform/x86/bitland-ec.c             | 427 ++++++++++++++++++
 include/linux/platform_data/x86/bitland-ec.h  |  42 ++
 12 files changed, 892 insertions(+)
 create mode 100644 Documentation/admin-guide/laptops/bitland-ec.rst
 create mode 100644 Documentation/hwmon/bitland-ec-hwmon.rst
 create mode 100644 drivers/hwmon/bitland-ec-hwmon.c
 create mode 100644 drivers/platform/x86/bitland-ec.c
 create mode 100644 include/linux/platform_data/x86/bitland-ec.h

-- 
2.56.1

