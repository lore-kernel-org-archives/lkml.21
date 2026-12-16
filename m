Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458743;
	b=XlBmdomRvDak9mfEJmJPbT63uE2M4wFuyear1JJg5v+W3ehcV7NqpTeKNRjspbbyfxRY
	 QbQa8plbZBfp+zK3j8uFiKDABfGoEkepVD8P6AF5WlbRBMYolEKw4xDIowoJv4/K7QJLz
	 DoEV0NnJWrKvrlzKv0D+AQ9qr8jK0AZlmvKdhXeVAZvQuZUqARAhGc+PibvaePWi+9voR
	 t4tLpHiKKYCyxIZNyqVxpxRuHPsd7wcHE3SMyi6G3METir4PKaRt5NcLXHt2d/9ZoIkoV
	 ONUfmf+i2AUAGhH6ePsR50gT0/rwdQ3ESQxqjx41ztJCiEU/ZtgtGDEUXfJd9DUKwUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dK/ThTHoyOP3dUQNmdWHruHdntN15SCeEM0SRiQQCqs=;
	b=iwNxfXao3ggvHvh1IRWx2QYq+nwFMywkTsXqf4N6ho8SRrFBxMYkxBvSf76atwEnPHBT
	 dCXGx3V7NqedlxY8eoV71V6EeTEnQHvLDa8+FGK+MgaOvdFNucTOuP4pJGd7IZtIajUy1
	 8Oc+Y+VEXsw1/jSltQbVYsfgShx4BvvUiXHM52JxZIpJFCtxGr72Ys3njD3SAD07y2AMV
	 NWmXnXymsYI6tTjM7VAcsxKiK4LYBYwIKq7ANrBxyCY1CcLlaFJCljCt7Kz2nodIdcUHO
	 1uF2eJWG8uDBAz8sLyeVqjysnFhMKLJjMXI5BVTeoyrSvtMY4YCfvyiRJ2h+t44JyfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5jUSyO7;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9280606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9280606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5jUSyO7
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so47170a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797458741; x=1798063541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dK/ThTHoyOP3dUQNmdWHruHdntN15SCeEM0SRiQQCqs=;
        b=v5jUSyO7BdYvnRqqnJTtjqxvOGHTP8+FH/vm/5sAbBUCkhq2a0jE1Aw4AE6hCT7nvI
         lFIzcBdsSBfHR9sPlez0WpGtLE/7EZ8YpoGHvjHSNjYk6TyJS3r9DAWeXrJSFrU8NyIL
         TnV0xtYh9dLg3ZiKfmU9EFh/fv/tPhHp73EHesWl/w489paZoEWrR2qYqLSRaBBihOFM
         L64Bh8o0E3XjLESVuu8XLxttk6XfP+AkdNlNNIN9sc0wONioIGrC0GMA/g/LbwaBA/Wt
         wKxbp5XX6HDaV/yWBxJ+Eg94EbLCVGPdjhIzv6PVX1qe6etkdYlJbOUWa8Jire0nmj6X
         rdGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458741; x=1798063541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dK/ThTHoyOP3dUQNmdWHruHdntN15SCeEM0SRiQQCqs=;
        b=MjnSqfY5osLoM4L61w002ItkebeQzse+nXVw9m/D0YFx6ulWTGu8wCfyzfZw+TGHhG
         fBNP92POOXK1tmVdwqI1L1Y1iFnvEK1R+HzE2pdC821bZqkBgqbpTMQ9PEjAqi5YY/FB
         0DxkWPkJowyJTKxuqE/ljYDTxNWpeUYARZkqkO13x21PfzT0I5my6BMDRKjOFzlqZ1Qn
         luzRkDCYnNyqzP2VU0SAAtfKa1GCAn1K1qjvA5j2SsVt6qaCbmkNO0gu81ujcnFap0S0
         h5YvKrMjb7VJjX+Qx2VrqpC6MAOs8+BIZA7pQth3eDtzYArbV5EfSeV4L2AjhIIm4b50
         ImBw==
X-Forwarded-Encrypted: i=1; AL+hErEwBI9uTq58IGXiZtRRuhb4GPa/l5WFzcUxQlXQO3zE4vd8stR1OFaqKq/OfmTrKChCphxh4USqtpz8snA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsRh4wyS0rgOwZlXVDKoh9c1+Eyl/WeOWThwoz3pb+/VndcxOq
	tlV6BRaRBxA2+QS/WeEOd1do7W02ka9JhUHL/9e1v/hSCHytHu7T9BLD
X-Gm-Gg: AZFdTZf8MPSmEzHastuI4gp8b/Mx+smZwUIl0crtvO1mRpPprZj9Wcu+e4pySDZA3I7
	lDbuNjC1BXs2l7MYPqG9yRGjD+C1mFwPqZjgQH80zsXAM3jOaDPVUzYG5h62VF7aLfUWMZJDEqH
	K3eDjINp4RS3V3Lu40/ivHb4ynGjhpae9ILfMLm72gJA6bDk2b8pUgu1Fze1n1c2bLfXFlCNwF5
	lAAy5opd0hs3atB6twPSpjm7bB8zpPtlpM0QBM51Jtub7aKmK26LJGTd952enLfIx1LoKveCO3P
	hzgh7J9ExziC1TtMSrvr1pD5eGsZMkPtdv3eev1s6C5EGur9jVj2zstogRvm3vG6GsNkR9oGeRW
	6D6tirPc08DjdXZaf+q1ZyaF4tEPN6k3mBbssR6RJnwmhs7CxXvizhMLF6kmhlLUjkDJE83KHgJ
	rwhjQgWiHCaZBQxcKgtfk3CSF+WlZuWWubIQMUHtAoAQUqwUFuWGIdJRBeGBh+hiXvVajQpJvz1
	b+gviPGY4svm0wCw6bnVq+g7Ns/+CVjFwsHGVXtSmJnQbSC0ZQfNyGsQVlCh/RxBkt41ZSvDMdu
	P5G8lZ6DDY+04aFI0DDpJ3/lGLt6p/00ehsyw8ECUR26zno=
X-Received: by 2002:a05:6402:a0ca:b0:6ba:4a8b:96ca with SMTP id 4fb4d7f45d1cf-6c96067cceemr2155723a12.8.1797458741255;
        Wed, 16 Dec 2026 14:05:41 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm1531391a12.1.2026.12.16.14.05.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:05:40 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v3 0/4] net: dsa: b53: BCM53134 reset GPIO and 2.5G IMP
Date: Wed, 16 Dec 2026 23:05:32 +0100
Message-ID: <20261216220536.320251-1-wafgo01@gmail.com>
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

On ASUS RT-AX56U (BCM6755) a BCM53134 switch is connected to the SoC
with 2500base-x on the IMP port. The switch reset is a SoC GPIO.

Until now the IMP link only worked because CFE did set up the switch.
With these patches b53 can reset the switch from DT and set up the
IMP SerDes itself, like the vendor driver does.

Patch 2 changes the reset GPIO to logical values. The BCM47xx GPIO is
marked active low, so the behaviour there does not change. I could not
test BCM47xx, I have no such board.

Tested on RT-AX56U after cold and warm boot: switch reset by GPIO,
SerDes PLL locks, 2.5G IMP link, ping (also 1472 bytes) and iperf3
~930 Mbit/s both ways on lan1, link down/up of the SoC side. Without
CONFIG_B53_SERDES there is no traffic after the switch reset. The
board DTS and the SoC side (SYSTEMPORT driver) are sent separately.

Florian, in v2 you asked to move b53_serdes_init() into
b53_switch_register(). I kept it in the MDIO probe, because
B53_SERDES can be a module while b53_common is built in, the same
reason srab calls it from its own probe. If you still prefer it, I
can add an optional callback in b53_io_ops for v4.

Changes in v3:
- patch 1: add Reviewed-by from Florian and Krzysztof
- patch 2: on BCM47xx only -EPROBE_DEFER is fatal again, other GPIO
  request errors mean no reset GPIO, like before (Sashiko)
- patch 3: say 2500base-x instead of SGMII, mention that SPEED_2500
  is now handled for all chips (Sashiko)
- patch 4 (all Sashiko):
  - check the return value of the register reads in the 53134 setup
  - warn if the SerDes can not be set up
  - do not restart the PLL when the SerDes already runs at 2.5G
  - no in-band AN on 53134 (pcs_inband_caps), link state from the
    SGMII status register, poll the PCS on the MDIO host
  - no serdes_link_set on the MDIO host: in in-band mode it powered
    the SerDes down on link down and the link never came back
    (tested with a local in-band DT)

Changes in v2:
- patch 2: use gpiod_set_value_cansleep(), return GPIO lookup errors
  (e.g. -EPROBE_DEFER), BCM47xx returns NULL for an invalid GPIO
- patch 3: add Florian's Reviewed-by
- patch 4: rework as Florian suggested: use the b53_serdes PCS with a
  lane map for the IMP port, port 4 MII page, one lane; only the 53134
  specific setup is new; check PLL_LOCK; DETECT2P5_CTRL as 32-bit
  read-modify-write; no magic values
- needs CONFIG_B53_SERDES for the IMP SerDes setup

v2: https://lore.kernel.org/all/20261209213540.409737-1-wafgo01@gmail.com/
v1: https://lore.kernel.org/all/20261207221352.64396-1-wafgo01@gmail.com/

Wadim Mueller (4):
  dt-bindings: net: dsa: brcm,b53: Add reset-gpios
  net: dsa: b53: Get reset GPIO from device tree
  net: dsa: b53: Allow 2.5G on BCM53134 IMP port
  net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

 .../devicetree/bindings/net/dsa/brcm,b53.yaml |   4 +
 drivers/net/dsa/b53/Kconfig                   |   4 +-
 drivers/net/dsa/b53/b53_common.c              |  27 ++--
 drivers/net/dsa/b53/b53_mdio.c                |  27 ++++
 drivers/net/dsa/b53/b53_priv.h                |  15 +-
 drivers/net/dsa/b53/b53_serdes.c              | 141 +++++++++++++++++-
 drivers/net/dsa/b53/b53_serdes.h              |  24 +++
 7 files changed, 221 insertions(+), 21 deletions(-)


base-commit: b7b7a42a794cd3db87b993dd6ae806271a039263
-- 
2.56.1

