Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462318;
	b=vhjx9Xh4D6+f/zn/KjMpOyyuLaAzi25DAIpXIrQyEl9wOl9iPsfxl8wsFgLiixU9skHO
	 lzm7rUzJ2Ee8B+7HH6elI2+i+VLJFoYcQg2TUvCQNJT+LWJ4nENJibQ8QVNFmAUE0Oieu
	 U5K+OriUNIUCEVxICfJgLpQSXsmuYuMurCQaVJ95o8pqmwUsyHeof1umM3Jsb+b1F3M06
	 fVriVLNADVXWBBLDbFSrRPGmx9JygtPXQok4aLAJZMAcgwxhRx+CA2OxO2HxGbEffbtT9
	 dlt8iKjm0ZQZoPsGiziLtR/uvoUKEh8C4iCBCSg/wJb4IvmCBDUBLmRApM4SYx+XnmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462318;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x3Sv+iUzayV9teKutMBWnit+Fx7CYM4SNtgJYDfYTF4=;
	b=HAn2yEuObwBdscmMh+9ebdk+HTvs1pTE3rtG5BHLfmzu+3Pzn4vdj4/WHvQD7cr4KTtf
	 xrJAfZ+hClv5hNu2rQKJW8j5Dq/oFXDBe2g2hMKy0PNfnYp1cKiL77sQ5FKtGV1WmtW/F
	 fv4r+2H0eNBDYhdtajAuudbQwXYRnAEA1uhYRiUQRAl5zkvI7xaRorKeW3XKM7G3UtI2p
	 fxoZBKGNCcH+YXr2UAHywfTOYvhfApJQnpvhhbOTP2oLKmyuzxHvtzg7rCVdZ5prLyA8c
	 xVf9jg7xfbPW/YY8Fu20k834QHZMk61smHMTZm3ng9LM0L15hEXE9q6WEWsLfbhD8iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi38a0WW;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99BF6606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 09:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99BF6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vi38a0WW
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ae1fd4252fso18498621fa.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 01:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462316; x=1797067116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x3Sv+iUzayV9teKutMBWnit+Fx7CYM4SNtgJYDfYTF4=;
        b=vi38a0WWyACrlY4t0/MSYNSIZJkgv3iHtJupEZ3rbTXlIdw8OyhEF3qScKtvYIknkH
         ihTfhLIR9hmY0pOSz3u2+8FuWI/XnuEYFMgQSdvN0kEiK5ffuKhaLcaKyKT239FObtvn
         torrj8skzQa5+OaajsC/cRZAv+NvRcLXH8bnHd4layjiqcZAQTvgwE8vEjCfR7cpQ01U
         XT1CqoboSAHAA7IkOlFbWgD8wECC1uM8k0NyUzzqqPQYTxexhE1Dcv00xgIZkUnojdiA
         TivH8mjZjBC1QpwTPGzZxdRTC9/MNOFqyScJ6o9GkSqx8sOBB56TMe24yabPgmNIeJFz
         54Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462316; x=1797067116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x3Sv+iUzayV9teKutMBWnit+Fx7CYM4SNtgJYDfYTF4=;
        b=LRu3/tARrIaBc18iL6R2/d8IvNWGmow3ZVoUM1qe7ie2ptvsr9nwqCL51i6Pok8jxh
         mkw/ICobnQjvxXfBQUA5C+llg6brQ03WJGfzmq/XKE+sXDgocOJqXQJ1vdIb5cIAy8X8
         1WY/Zwu1Lg4KFcZ/lPnEtNLVkDL8oX2X8UvTaQpRQMC7Li3Jdrrfq5clu9dO5vZT2iST
         Tueff2oPrl1bI2HjY0uFpjJ4hAT++lm/WIJXQYqa8Vyzdgjms8qPkkaUbNHzn3+NlqaI
         cvSDV2LBmEnye3s1iZnYYdul81SScxtgCK+8EKOiueazt84p2iv0HhTQ8GMoV1YzkBCS
         16ag==
X-Forwarded-Encrypted: i=1; AL+hErHkkdgFO30HnpQEht73emEMuASoUYlnxtyWANyEGaa3+zqlgJ+OfYirTkUEHxYwvN2KWRDoOz10ZqEcDPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYhF9JloRS8yIwgOHN+1IprdQ6iVSNPfC0Y0KIDQ4bPQOSS003
	W6qFf9GQzp+l9GMJ9nyi9Z5ADZL7Wd60JW3y2RfPT3h4oisdeo2T/y1m
X-Gm-Gg: AZFdTZez/9kj1i43oC4Fuu6v49Z6jqE5FkW/9txYYIQBkojUKhxEMZAPCUTw8TM9wQp
	6xDnrUSY8gvgZJpEAiW8GMF9H7jspXORoCsIpbEzXY5jU85J07uE7MZ07tLX+Sz4xBCMVKoTIVz
	7gnSJOmKsZY3BFnEHQhKvry74zFVYdk75PlwFtDnm08zb6DvEtg1wuHDJ0dNunXJZ/GXLIv1DSo
	D9VFgPSokz7qppv4KmdXxkSq1hzLRMxJr4pjGMfbqUO/LBQThF3ROk5l8lSSmX9XBf+jECOY7ir
	WoNPJuYbZMcmPOQHWX29dixkbhjPo7I07xP36ZfZw46fAkuspC1yIJmcDh+5UfvxEJOGmNGqfZC
	bLtSJRCmJysHPLJdrXCmBszkWn9i0t772F4Yn2aHHwelJuXUoEoYG8gVfZHBCLOfO1g6Bz81ETw
	g6Doc5tlgFFHFxIhKVHBijZkuyotAALMWIcghIRhO6hMtMIqVC1qnA6nNqEFZ5JMUg6oAF7GRaB
	FitQGarPe0ruNG+ivkCj4/zMkm93n2DdK3ceMpInnicXOKPZwGYe4iZ2EqhvLn66Mo+aph0gN7A
	H6geOtAq6nu9Xaf5UvPrpkqIm2/t2tjDK4fD+3EG0s299+hjxzt2FxZtHVIfAV+qNSue
X-Received: by 2002:a05:6512:23a4:b0:5bf:f7e7:85eb with SMTP id 2adb3069b0e04-5c386161487mr1171671e87.21.1796462315668;
        Sat, 05 Dec 2026 01:18:35 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384abc5c5sm1316234e87.81.2026.12.05.01.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:18:35 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v10 0/2] net: phy: dap8211r: add LED control support
Date: Sat,  5 Dec 2026 12:18:27 +0300
Message-ID: <20261205091830.3244923-1-a.shimko.dev@gmail.com>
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

Hello,

This series adds support for LEDs on the DAP8211R
Gigabit Ethernet PHY.

The first patch fixes mistakes in function comments about locking mdio.
The second patch introduces a small helper to write extended
registers, since the LED registers are accessed indirectly via
EXT_ADD/EXT_DATA and implements the four LED callbacks
required by the PHY library.

Hardware verification notes:
Bit 13 (DAP8211R_LED_ACT_BLINK) in LED_x_CON enables blinking strictly
for the enabled TX/RX direction bits (bits 10/9) rather than blinking
unconditionally on any activity; without bit 13 set, the LED does not
blink on traffic.

Both genphy_soft_reset() and the device mode software reset
SW_RST_MODE in PHY_CON 0xA001) preserve LED_COMCON and LED_x_CON.

Required:
CONFIG_NEW_LEDS=y
    CONFIG_LEDS_CLASS=y
    CONFIG_LEDS_TRIGGERS=y
        CONFIG_LEDS_TRIGGER_NETDEV=y

Testing:
$ ip link set eth1 up
$ ls /sys/class/leds/
stmmac-1:01:amber:lan  stmmac-1:01:green:lan
$ echo netdev > /sys/class/leds/stmmac-1:01:green:lan/trigger
$ echo eth1 > /sys/class/leds/stmmac-1:01:green:lan/device_name
$ echo 1 > /sys/class/leds/stmmac-1:01:green:lan/link_1000
$ cat /sys/class/leds/stmmac-1:01:green:lan/offloaded
$ ip addr add 192.168.5.100/24 dev eth1
$ ping -I eth1 192.168.5.1

$ echo netdev > /sys/class/leds/stmmac-1:01:amber:lan/trigger
$ echo eth1 > /sys/class/leds/stmmac-1:01:amber:lan/device_name
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/tx
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/rx
$ cat /sys/class/leds/stmmac-1:01:amber:lan/offloaded

$ echo none > /sys/class/leds/stmmac-1:01:amber:lan/trigger
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/brightness

$ echo netdev > /sys/class/leds/stmmac-1:01:amber:lan/trigger
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/tx
$ echo 1 > /sys/class/leds/stmmac-1:01:amber:lan/rx
$ ip addr add 192.168.5.100/24 dev eth1
$ ping -I eth1 192.168.5.1

Best regards,
artem

ChangeLog:
  v10:
    - Check DAP8211R_LED_FORCE_EN(index) in dap8211r_led_hw_control_get()
      and return -EOPNOTSUPP when force mode is active, as suggested by
      Sashiko AI review.
  v9:
    - Drop the dt-bindings patch, as ethernet-phy.yaml already covers it.
  v8:
    - Reference /schemas/leds/common.yaml#
    - Add unevaluatedProperties: false
    - Drop items under reg in the led@[0-2] subnode of dptel,dap8211r.yaml
    - Link: https://lore.kernel.org/all/CAOPX744wYc7JLrjcePWWpAyU_Uzbd37hsxBfjwAmUYRwu1nWow@mail.gmail.com/T/#u
  v7:
    - Add clear LED_x_CON in the dap8211r_led_brightness_set() function so
    that stale settings do not interfere with clearing the FORCE_EN bit in
    hw_control_set() when switching back to the `netdev` trigger.
    - Link: https://lore.kernel.org/all/20261127063708.3074433-1-a.shimko.dev@gmail.com/T/#t
  v6:
    - Return -EOPNOTSUPP in dap8211r_led_hw_control_get() if DAP8211R_LED_ACT_BLINK
    does not match the presence of DAP8211R_LED_RX or DAP8211R_LED_TX,
    preventing incomplete rule reporting and register clobbering.
    - Link: https://lore.kernel.org/all/CAOPX747OUSNbg2vqba3LL8r0chrTdpz6hOg1yf-n_wMX+fpQag@mail.gmail.com/T/#u
  v5:
    - Drop redundant $ref to common.yaml and inner unevaluatedProperties: false
    from the led@[0-2] subnode, as they are already inherited from
    ethernet-phy.yaml.
    - Move write of LED_x_CON first and clear FORCE_EN afterwards in
    dap8211r_led_hw_control_set().
    - Report TRIGGER_NETDEV_LINK instead of individual speed flags in
    dap8211r_led_hw_control_get() when all three link speed bits are set, as
    netdev trigger rejects reporting them together. Based on [1].
    - Add checking of DAP8211R_LED_ACT_BLINK alongside TX/RX bits in
    dap8211r_led_hw_control_get().
    - Add -EOPNOTSUPP in dap8211r_led_hw_control_get() if unsupported
    hardware bits are set in LED_x_CON.
    - Link: [1] https://lists.infradead.org/pipermail/linux-arm-kernel/2026-September/1172246.html
    - Link: https://lore.kernel.org/all/179560033613.3135.13122318439070700886@kernel.org/T/#u
  v4:
    - squash extended register write helper into the LED control patch to
    fix netdev/build_32bit, netdev/build_allmodconfig_warn, netdev/build_clang
    fails (patchwork.kernel.org)
    - add andrew+netdev@lunn.ch to Cc of dt-bindings patch to fix
    netdev/cc_maintainers warning (patchwork.kernel.org)
  v3:
    - fix kernel-doc comment for DAP8211R_LED_FORCE_MODE_ON and
    DAP8211R_LED_FORCE_MODE_MASK
    - use FIELD_PREP() for DAP8211R_LED_FORCE_MODE_ON 
    - Link: https://lore.kernel.org/all/20261120081106.2919010-1-a.shimko.dev@gmail.com/T/#t
  v2:
    - add a commit fixing kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
    - move LED child node down below tx-internal-delay-ps in dptel,dap8211r.yaml
    - add blank lines in dptel,dap8211r.yaml
    - restrict LED reg index to 0..2 and fix schema properties in dptel,dap8211r.yaml
    - fix kernel-doc comment for dap8211r_write_ext()
    - add LED brightness (force mode) support to driver
    - remove rules == 0 statement
    - add TRIGGER_NETDEV_LINK to DAP8211R_LED_SUPPORTED_TRG for dap8211r_led_hw_is_supported()
    - clean up switch (index) statements
    - Link: https://lore.kernel.org/all/CAOPX74709XiLXLoioDJStTSzzhstC2sHpM4GieAO=3-37E18pw@mail.gmail.com/T/#u
  v1:
    - Link: https://lore.kernel.org/all/20261113110546.173624-1-a.shimko.dev@gmail.com/T/#t

Artem Shimko (2):
  net: phy: dap8211r: fix kernel-doc comments for extended register
    helpers
  net: phy: dap8211r: add PHY LED control support

 drivers/net/phy/dap8211r.c | 279 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 277 insertions(+), 2 deletions(-)

-- 
2.43.0

