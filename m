Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528243;
	b=AB4raKdcxMGxQLIlgFFo/+U2FqZVkz6qYZ0HWvYLZ4aferHh4wT19hqwXVNB+KEKdhd9
	 akn9FL7CKUk9/4mKRKgpc5U6CMUmw+GjuEX3bhZuiNdTySBC0y/3y9LBYyGyx+63HS0XM
	 JgnsooGchJlpurRxVoGRKU5N75ohvgoMijqiB2ql2q0zgClSxTNQHU1aZy1vNkup8FwZT
	 iQoQtCy8DJlLoNsPZl6qgnYXc3E4k7bjWv2RDPZmWSplxcoBHErjPp4+atOndYaMZUBgL
	 Ohug3W7g4qVmH0zuHkHETe2ASRGZMmcoRwEFxBfdjYlPv+bfBMekjE5vt0wJbySRJOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=b6lV7Zhmth+kE5S4ae5RHAmaJUu94FlhiiSRSMMr1hU=;
	b=eSPxrDygsAG9zvvKGyUHpi6C6Gn7mlk/PycklqzMInjwVSwmMGXDdON/SBwDBydUm3+t
	 MlCsCXHzWH4eQ1aMHg1gpLYS1ueXeJFn8mz7rjycdw/EYyZ/9wzqDBGZytPxiRU9X95px
	 4G7ShPipZ68tMJS482DhPRH7mJ03QSSO3SaoUBeWm4lvEwUNyqxnJdOee8rhCxQUKGTzr
	 7YhcCvtBw0/2Bvz/G0xctFFL/MoTyHi2s9n4run4MKKoY9t5LFGEPalQXku2/miWbH8oV
	 kzKRzj27sZre6XSe3ioQCZmGWNEJqlohUFMjJzLamS8vmcTz8njRZ+pU9Kgk0fJwtGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="fPejUW/c";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0200A606A682
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0200A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=fPejUW/c
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so5408145e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528241; x=1798133041; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b6lV7Zhmth+kE5S4ae5RHAmaJUu94FlhiiSRSMMr1hU=;
        b=fPejUW/c0najEXTidgmywpXAc4lOV3n8o0WBBbPaXF3C1i4Wi0vJ0TC4vJUzXgZEQ1
         Rp8BeGHhRDb7GeW3pfZ8gipH5FyA3MO6MU+tDsWJHuYT+rOhdsW9yY/6UsjEiJ8TGMNX
         I+t8p0yT6xh6A8jJH/X+03P1kXDJ4aVR8kYIKFRqZO2libTgZqwc/JZvRefyhN7L6dvJ
         eZEFlpKHBRFrDngsO7o8YAZBqdFs1SLY6cGpiE+WjBf2be2kXrJ5YIp1MJPDwyM/AIlB
         4naIgdWrxj2SjKijmMELzpHAldr68iwCgCC8wwj9wCgBHifvDNhldZ/zu2z1SrLS8iFv
         iCsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528241; x=1798133041;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b6lV7Zhmth+kE5S4ae5RHAmaJUu94FlhiiSRSMMr1hU=;
        b=vf1IEuQP8G0NNWxn0RKSKXCATqp4T47p6URXlyUTawykj48LwkMQ9krkitUbu92/Ar
         r9bFZI08F+LsudwnjY0Si/J59M+XcrQsm4asQJFcEPqnxfPsBS3IOqx5ZuGCL/dkK860
         qQ5R9TBwWz0jz2AsACriAEejP0TS7rdvZV91aPqy9wJ9byt68rlbGOJqhOLU+55zKFq5
         9Whtdh6ej/tQmYl0CkQdbibNxFTyMdwNWGs8cgtKDN5Zig8kIVIfxRiJ5zJub+xXldkQ
         oP7naFA9I8/vuhPC2/Jr5TwrRsrdL2nMm/PSo7jGopPSJMXDjh4MzG6yuUcs4w7smar7
         bjHg==
X-Forwarded-Encrypted: i=1; AL+hErGOKtTC4005F+3mvY/Bj3jwFb55AbtVGGG6y3Tk2pvZB3wmCAyVH8tXo5PD07rI1YHxu1ZQmQvS6nVEv3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzDKQ/GnAkrEWDaQxv8bMVNU2mPZ8XKTCQcLL71qdcPfJOQQgV
	Gp4de1fMKImT8tWr7mL0ERyYEUvAOU+4IWhAuuOmBqgsHCu0DdO1JAAmr2d0CjWpuw==
X-Gm-Gg: AZFdTZce3mpgRKTCAnNXU17CYMR7dH2FxeBhBWu3hPP4Uvi9hoCFkVzipoGCbyWjvht
	YO/VCQOKbBVXX/4Geq46H9oQ+fqAbceWELKQI8Uk9oXGIqd2r9mg0oUSpFIsstvPWOcslcQvm7n
	KpVo1aNA9hkM6YfOVkyUpWgeMNFhOZMPbAWRr9j8I/W8s2MqmlIzfBI0EAFRjWlMJPVVnQspZSh
	PLRPxUhDDcnRAgr8+TeAff/AGMWukU2JiC2YBsF/O4PoJ8arGSDQ0d/a2A6uvWnk7AoAHbCs44q
	D1fUpd5cbwh/scGuDfOWWhQPAAb4u5R7v4pWoyKrxvfDiSp3w583Nr7Ldb9ACSABWMdPwUJmJ5J
	5OpOroVFpkmbpE1g4/bHtPbj2bY6gODyRUwswjhMZihhmV2G8XxhvnYTsw9ivRULjifW/o5mjTC
	7dD/0LLrrPsM6OgGoRA/VyhiHZDRY/msvnfdRbEBTR/zo7xYIdVLULezCTaXG/Lw6vDHG506zRy
	kviVLYiPeyEBJgfW1rpyKjBFX4ffmZ/gXk5HQL6nCJFmZ7J1+yZoJjBVSPCVQvqdBodrFHVlwVJ
	SbPkeklOigs4Q/OOODiNU8AQoRLeYkXhHoCkaI7sE9ycd9SF3boboMdVVT3XB73BOD7Om5JHEL4
	uWd/Dbg==
X-Received: by 2002:a05:600c:1988:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bd9e0fbfb0mr42256215e9.34.1797528241328;
        Thu, 17 Dec 2026 09:24:01 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.23.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:01 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Subject: [PATCH net-next v4 0/6] net: add HPE GXP UMAC support
Date: Thu, 17 Dec 2026 18:23:35 +0100
Message-Id: <20261217-umac-v4-0-5b09ed224277@9elements.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23NQQ6CMBAF0KuQrq1pp1DElfcwLkodpEaKaQvBE
 O5uQU3QuPyZ//6MxKMz6Mk+GYnD3njT2hjSTUJ0rewFqTnHTICB5MAy2jVK01IIJWOGFFISq3e
 HlRmWmSOxGKjFIZDT6+K78oo6zCtztzY+tO6xfOz5Ir7He04ZZXkhlZKYcZ0fCrxhgzb4rW6bZ
 baHFeTsDSFCxVKpSwkChP4HxRp+PooId7zIVVVwXVXlL5ym6Qm87NWmKgEAAA==
X-Change-ID: 20261205-umac-b33a66122424
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Po-Yu Chuang <ratbert@faraday-tech.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 Georg Hackel <georg.hackel@9elements.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4234;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=YBWFDQjRRoymD0fXAYC6eWzsVUibKvNi/Y+XA8d+FkE=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqiOBDOlxP96qerKq8UnAkO/APyDmI/cRHvX
 Zs5jVZRCAyJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQaogAKCRBimpLMgN6T
 y6boD/9naD0T5ogA5Ov6VoZA2BdKtUtZkqaPi5SY0iUdB1smJZUjKxhvPtuZ358Rr2q6vmmZAqC
 vCqz7pV2w75H2GJczZby3AethiKG9ltr2paUcvkxxFFrPG7wgZ00oAUy8nPts8rDQmJDE6mKQHQ
 djVYub8wXdSdlH1wfQsTyP5hs/4mfsO1PT2puBniukaJTDl4SeSWdOVI8NnxGaTa7YJ2gUgRJz9
 rBKRqqAKhKVnYyU3jR/2AxpS8f9mN/4TswRwlR7+TGdXcqfJSEGtG9dTA3Wyysv57XBsD6R+5J2
 xLvf2U1TjWYyKedyHeIrAC88cyTWorvUd3uhOGk9c3OPjlI/fy8XE+hQx18XzNI2WDbNieSa6Wg
 jfJdgy0Qp2hqOILiRQuz4ZIW1U5XJ1jtlyobbqcn/5P8Ztq1sJygP6agduYtELr0E5MaTKV62YW
 p/tKdJhTupGmfMUSO9QWaFd17XWGoENAn00LS+3W/CTT1021xuHMI4N/AM3s7nvjQNX0SkqwPal
 ZF7hA5ifHB1jVOL0tLo+TIC0tB4peDeRg3Z9wY5nHsBaYTRuD0l8FNCKaGMMEP9Tsm6uIdXTdu4
 T7evcmSGiufguvgeC5gb0Z5nRHypdJ2tdV2x8hrsSh1MBZTtJKpzJQ8XrJFF76O/siACtjOClWr
 HMGjMIuFg5qVPHA==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add Ethernet driver for the UMAC controller found on HPE GXP SoCs.
The GXP includes two controllers, first is connected to an external
Marvell PHY via an SGMII interface and the second one uses NC-SI
for sideband communication with the host NIC.

The code is based on an implementation written by HPE in a hard-fork
downstream that is available as tarball [1]. The UMAC driver is
currently used on the HPE Proliant Gen11 boards that run OpenBMC [2].
Parts of the code were submitted previously back in 2023 [3].

For stopping the interface while the traffic flows, and for the timeout
handling, also add reset controller, so that we can ensure
that the DMA engine stopped before freeing buffers. It uses the
reset-simple.

Each UMAC block contains its own MDIO controller, however, these are a
bit "weird" on this hardware, i.e. the internal SGMII PCS instances are
both reachable only through the MDIO controller of the second UMAC
block. So the first UMAC uses its external PHY and the PCS from the
second block's bus. This was handled the same in the HPE's downstream
device tree.

Tested the following on DL365 Gen11: multicast, RX/TX integrity,
repeated renegotiation, unbind/rebind, no lockdep reports on a build
with PROVE_LOCKING, NC-SI traffic, 1000/100 full, 100 half and 10 full duplex.

[1] - https://osfci.tech/ci/get_custom_repo
[2] - https://github.com/canopybmc/canopybmc/releases/tag/2026.06
[3] - https://lore.kernel.org/all/20230816215220.114118-1-nick.hawkins@hpe.com/

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
Changes in v4:
- Let phylink handle NC-SI iface as fixed-link.
- Move use-ncsi to ethernet-controller.yaml.
- Move allOf block downwards in UMAC DT bindings.
- Commit message for reset DT bindings.
- MDIO read error note in umac_pcs_link_up (Sashiko)
- Note reset coupling and PCS location in pattern description (Sashiko) 
- Link to v3: https://patch.msgid.link/20261215-umac-v3-0-8197af91cffb@9elements.com

Changes in v3:
- Drop VLAN-tagged frames on NC-SI iface (Sashiko)
- Common exit for TX drop paths (Sashiko)
- Mention MDIO bus coupling in commit desc (Sashiko)
- Link to v2: https://patch.msgid.link/20261210-umac-v2-0-a046cb62323c@9elements.com

Changes in v2:
- Clarify comments on cfg_lock and reset_lock.
- Return error on reset failure.
- Return error code from umac_wait_idle() directly.
- Use dev_err/netdev_err on fatal failures.
- Offset RX buffers by NET_IP_ALIGN (Sashiko)
- Remove redundant umac_free_rings (Sashiko)
- Remove redundant write and mask in umac_set_link() (Sashiko)
- Check for !netif_device_present in umac_tx_timeout_task() (Sashiko) 
- Reword comment in umac_drop_tx (Sashiko) 
- Link to v1: https://patch.msgid.link/20261205-umac-v1-0-0796aa6e51c7@9elements.com

---
Marcello Sylvester Bauer (1):
      dt-bindings: net: add HPE GXP UMAC Ethernet controller

Michal Gorlas (5):
      dt-bindings: reset: add HPE GXP reset controller
      reset: simple: add HPE GXP support
      dt-bindings: net: ethernet-controller: Add use-ncsi
      net: ethernet: add HPE GXP UMAC driver
      MAINTAINERS: Add HPE GXP UMAC entry

 .../bindings/net/ethernet-controller.yaml          |    6 +
 .../devicetree/bindings/net/faraday,ftgmac100.yaml |    7 -
 .../devicetree/bindings/net/hpe,gxp-umac.yaml      |  151 +++
 .../devicetree/bindings/reset/hpe,gxp-reset.yaml   |   40 +
 MAINTAINERS                                        |    9 +
 drivers/net/ethernet/Kconfig                       |    1 +
 drivers/net/ethernet/Makefile                      |    1 +
 drivers/net/ethernet/hpe/Kconfig                   |   37 +
 drivers/net/ethernet/hpe/Makefile                  |    6 +
 drivers/net/ethernet/hpe/gxp_umac.c                | 1409 ++++++++++++++++++++
 drivers/net/ethernet/hpe/gxp_umac.h                |  117 ++
 drivers/reset/Kconfig                              |    3 +-
 drivers/reset/reset-simple.c                       |    1 +
 13 files changed, 1780 insertions(+), 8 deletions(-)
---
base-commit: 06497eda6e95608178ea0fa6a64214e4936ebee2
change-id: 20261205-umac-b33a66122424

Best regards,
--  
Michal Gorlas <michal.gorlas@9elements.com>

