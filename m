Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222613;
	b=Hy1Ff3ERwO1CWi/qyDyYzpePVrO7CgEdeo6X47E5VGYeNPWwEX7/TwusrFz80vfBKztc
	 i+xxmzjR42LZd2bcjBURzSXNo+fvp1I+/4sve0h2CFyZWqxgHdS30sIInMSFLh4lFkPG4
	 epNp0X6Tpk4fG434HrIISm9hFBXRaXlNo9j5ZQh0TJneEW/sFJAE391bsKh/8Do4A0Qfm
	 rnpbEe/Gg5GHhGvWTAX6YSABb9nRHnCdeJ64n1cff08oodN34pTdwJR6gliL33vzZNzdl
	 GKctvvgzTbqc+Hdxkg7dkldNeEfyl0j+3gTnJuYukdPnXzQB3n80pmP/m0348actYQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kcFTVbBqMDCtqyA/UyXiRoJgagMSvKfHd/GcD0vSICY=;
	b=LqLNjAOuzvY2o1c95mz+bYOyaVTIiy+u2nU6ynOGUChFAoG7kmDmb8T+fdEgx/POwBpS
	 U8yStVEIzt9ygDlmYftTs4z1TeFhYA9qm+xnvZcBbbVxLHzr2bvWwipPvrZeCobCfQ39O
	 JEyl6uCjizYmrPvu2uZpFzSgWwmoAhGxRS4ELipRcHeUEAdcnLL1na6gcGg3AEdlmIdWZ
	 m8XjjgaOqET+qzGBXwebR2JVnOgAzF460H6yYtXjZRFP1IfiHKEDaBVjf9+XZghh3Bo3h
	 BstPqJb4o5Yx3ktwVDpE+Jwqr7IKvRAU9HpSkUCQMBm9lj6lYJOevyg9NWiZmUquH3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpDl3Xey;
	arc=none smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678BB606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678BB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpDl3Xey
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c08539c827so10390158e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222612; x=1796827412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kcFTVbBqMDCtqyA/UyXiRoJgagMSvKfHd/GcD0vSICY=;
        b=MpDl3XeycEJhlZJLkFjOFuJdzgTIOQVWAxbKKPEHejYW+CLbllAfOAWgWH9VZNFdo0
         isFPmZ/rwCvs3FC+VbRLKJZiMw2EevPHHvc8cC0PGsXrZI9uRS92r8h7AGjy75qtNzQX
         IW7UQPYIMWgYmhrckwt+hJ6hdk4cyiRn3e0vjA+Rxh9IElBG59TOR9E/37RdZCcX7oQq
         3A3Ht5wHxYIrXdRm3NriCRCiWc9uxC2QBVcKvpatSNyJniZmIqWOn3fYdARLk65rU9Cr
         lHFcGnTPq1U5b2Y6Bim3bdCP/0w5AbK3nWqqyuwy07EIm+XYjaiNtV9aqgzWOAltiwYh
         0KfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222612; x=1796827412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kcFTVbBqMDCtqyA/UyXiRoJgagMSvKfHd/GcD0vSICY=;
        b=FrfH7vaAE+E7xhwb2CWacEywGt20zuYvf6z3c2K7Akwj3lN8j6k7fNiq8Uxm1GeS8K
         9mCJuBbiyN06CwXdcmT0HgqG6xkYa/u1ZrdhYpJeQk1cjWq7rMAUq9KD3LZoPYug29Vp
         ta2XrA3rasBtIUtkawDbpWq+SeyiysVb8agfdhLBzG4hI3nZPtKMqRS1PWmdwgpuD03O
         baP5ydbCX3EHWACxbDHLmZzyXG2fUdjvFFXV3GLPZ7ID3FyFaoaP785nTWxJFP2lqmOl
         u0jo0F7D9dXugHTKEcyY/IoInQ2FMgc10LPHE0JozkpdAiVPP4E6mCeWEs+zMpffUeH+
         TFUA==
X-Forwarded-Encrypted: i=1; AL+hErEZzqoAedKzmUf3UdQfqIpFmJv3zL/PbHNf9HleM8e8eF1jhxqTy4H1R9vMwjwce5np1UxfUCRkr3GsMSw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zbk+rhaKm6QlNy4vvvThI4xoVjPoqMbjkuHi244xl5xFrHwRK
	2LZDHXszIil5XVrEBWdDVL/zhZ6kXtkYMsanLkqeRw447+3d7ZoUUEHr
X-Gm-Gg: AZFdTZditSL5OBb5fw7xdy29JgmjGIm6kmk0MAWlEm7CKPA62B4ojwxHfSUG5f4prrj
	bLZQsZE2xLvrNbsG3QnHBWt41k/WD3V+fvX0qohuaCm9AqeERj6lJalebB9UJ4waGyVqpgu4Xqn
	IfFSQi86UsFP2I1m8883USXVVz1MAl8ybsC3ZJwloKSVCY/tDWg7BfTBnooKCjMM6M8th/lGT4j
	L/SDUus6rhQgAORP0PeiEmEYOl5bPCPSc3p823rDqRUclIljweCB/IEKQCs+5iHugQQbXWX0drn
	rLLbP0StnyYlJym+Jo4cvf2DBMG+2EZ9sQmBorACzmTJb+QZVIHdua5l8eNKxunqAcbUtIFcLg0
	Vf13P9paP6Vfo3tuoprKoAUd3Mwqs+b3GWKliUq9yHY3kIOxawM9DvetJe015P1laq5bgMksjIM
	+JR+zU/ptKYR9bS1AMXzSNWe7L0UYJtYFiQ8ZF+9U16ebk8kAkqGUCRNU8bqCiSGXpK3MZVSpd6
	gsXMphFDHWIaG0DbixLVrQhfc2jEpvyFWXfVniXtPt8WOn9vCk6dRpiJYOW7w8zuH9LxI3sH7C/
	7gJ5vCFzqw4D+x1Blm5s/GluX0gvtPWJPRRzQEwXsKtofySp/yjAVE4UnmXTCeIy50MC
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937b with SMTP id 2adb3069b0e04-5c338ba94bamr6746625e87.36.1796222611408;
        Wed, 02 Dec 2026 06:43:31 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd017708sm9585066e87.35.2026.12.02.06.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:43:31 -0800 (PST)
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
Subject: [PATCH net-next v8 0/3] net: phy: dap8211r: add LED control support
Date: Wed,  2 Dec 2026 17:43:23 +0300
Message-ID: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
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
The second patch documents the optional "leds" node in the Device Tree
binding. 
The third patch introduces a small helper to write extended
registers, since the LED registers are accessed indirectly via
EXT_ADD/EXT_DATA and implements the three LED callbacks
required by the PHY library.

$ make dt_binding_check DT_SCHEMA_FILES=Documentation/devicetree/bindings/net/dptel,dap8211r.yaml 
  SCHEMA  Documentation/devicetree/bindings/processed-schema.json
  CHKDT   ./Documentation/devicetree/bindings
  LINT    ./Documentation/devicetree/bindings
  STYLE   ./Documentation/devicetree/bindings
  DTEX    Documentation/devicetree/bindings/net/dptel,dap8211r.example.dts
  DTC [C] Documentation/devicetree/bindings/net/dptel,dap8211r.example.dtb
$ yamllint Documentation/devicetree/bindings/net/dptel,dap8211r.yaml
$ grep -i "dap8211r" Documentation/devicetree/bindings/processed-schema.json
    "http://devicetree.org/schemas/net/dptel,dap8211r.yaml": {
        "$filename": "/home/a-shimko/patchwork/linux/Documentation/devicetree/bindings/net/dptel,dap8211r.yaml",
        "$id": "http://devicetree.org/schemas/net/dptel,dap8211r.yaml#",
        "title": "DAPU Telecom DAP8211R(I) Gigabit Ethernet PHY",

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

--
Best regards,
artem

ChangeLog:
  v8:
    - Reference /schemas/leds/common.yaml#
    - Add unevaluatedProperties: false
    - Drop items under reg in the led@[0-2] subnode of dptel,dap8211r.yaml
    - Link: https://lore.kernel.org/all/20261127063708.3074433-1-a.shimko.dev@gmail.com/T/#t
  v7:
    - Add clear LED_x_CON in the dap8211r_led_brightness_set() function so
    that stale settings do not interfere with clearing the FORCE_EN bit in
    hw_control_set() when switching back to the `netdev` trigger.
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

Artem Shimko (3):
  net: phy: dap8211r: fix kernel-doc comments for extended register
    helpers
  dt-bindings: net: dptel,dap8211r: add LED nodes
  net: phy: dap8211r: add PHY LED control support

 .../bindings/net/dptel,dap8211r.yaml          |  44 +++
 drivers/net/phy/dap8211r.c                    | 272 +++++++++++++++++-
 2 files changed, 314 insertions(+), 2 deletions(-)

-- 
2.43.0

