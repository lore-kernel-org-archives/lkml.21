Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796109684;
	b=boQxu862ARFvXTjx3Zv6H23eSvV0sfiaMAroBdPjGDP700CFcnKNgjUvm6WoPi/2O75x
	 dbbD+GyDX5NMHp9p6o41JZQNG5jC/+N0dRzSlrQsG+yUt/43MRjFy2hxTdQcNuQ7eEAGI
	 ilIY3/usDIPIP73SpLt3FX23wFIx8w0eRRk0Gei24X95EQ03a3KUQ0vxB60fsPB0At9mC
	 mQwwqsIAeMJTQ1tekkbanoJcT7pXDsvAUSAXrZ0mq63vJC1Ce3O/r4h4V92W1AP9NM9CZ
	 J2OouEfSO6A1YNykSYtHQcErn6k4U67NsO5jceX8CIgks5MZKQ8lJPPKQK+ATwRjFNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796109684;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=IzitqabT4xo8fn0p+sgK+x6+BYhgdHNUAWdDJ8HLQxs=;
	b=VyphAwQco1xj/DRgd/JOcnsiYToOijKgVQXm+uwYzE7Rhkq2La7dMLZDOeovIxzhHuWS
	 9xNoViOSOe0wGnfG30OvQlcp1kUulNfk1cYZ84ROwcvvqFYJnODo0i7qGWktdR47VeamE
	 U2u+LEWnErtFsij00rfnYd93ZCrY0HDIKf6MuDEyBKj9jjTsb6ozPWgChXqNpQXOczX85
	 A9wGnsMghhYK+5YG7ex760psqlkc7cgmP0qEZKJAmyER0hTu1Xk34xkxXdVmGW+YVaRnL
	 QEpUFuEy88RZP8+3Eug+++zAGz1wEYMFbrNK7A1MNGBLF1yE1yH8+JpZLnP74PeFe8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19341606A690
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19341606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4d86f5328so76186797b3.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:21:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796109682; x=1796714482;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IzitqabT4xo8fn0p+sgK+x6+BYhgdHNUAWdDJ8HLQxs=;
        b=z77m6FwATSyM+604IjKMxmsL7UnrA4s9kWEIrWY99y2OcfAskburEdMdsUGiQlyR06
         BE2W9RO3Sd+71RIcvMMeFR2YyosNEkkRi3SxmvtRekvTTB4t/MRdYvxZaKXgpREcVwLS
         lhNJwf3NIVGW1VS5JaiPP5kQSxLM5TIhQZdQ61qWxhjx8vOwvzXR8ZH8rNHXrcC0oyMB
         AD1E4uLLLKAVnonrUcIAsTzIZjtb34TuA/4xmaQTuGCU5sRy2xtQhv/9h9H0bL4QNDR4
         +9sv4NlZ3uCVIQnofItu5RBU2KiG4LQEcvtvQAhwd7Y6djM6DTDMmYFirZvO6F0Ig7j8
         hH8w==
X-Forwarded-Encrypted: i=1; AL+hErEIQIYYwljBIGinS7BNFCFmtv0kporHcyxnM1JBgvUh9OuEjI5tZOP5xTQkMmGnxalN3dXkPzeA4ujK/DM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IpY86v8D5f91O4rVQOd5g0HThmaKzLdaP8+feLkWCeOIgyMmZ
	BszoyNhwZIYOPbeLqFw4LzD3jLr2hZLZjb4SvKlmNV1pN/6mMJLTQa5D
X-Gm-Gg: AZFdTZfI2hL6v5ywgaWeCk2Kq+slnWsLHBky2/LnkFJd3Xd3xWuTvr1fFUqrOynpsbQ
	NW63ENdAXCY3Y/QunwNCUxogbCbfD3286iQWGb3+D0NVPPw8ytL4bEXkDu432GPhvgbi2hPV1JE
	vpU6slRGB+LACnrjMX54jAjc3LAiDXpz6a4RpHuisMhLM9yT0yzIS5bBli1uNvIauaOt9e2nnAV
	vMXEqimAZv6dcwqlllPHy+6KNaKnZNaNPkSdsraqKO0vpt+WVGrA9nO7PZmG4/E5AsgK8F7Fpxe
	Xw7muQnAkyNLY9mIwk03HE3OY8FbbChVCffbN0BAFH/Mv+UDgf6ufzrUGSv0JQZbMC9FA0vWyfH
	rVybZ/8Hun8ro9Siff4NJUNIFBRIerjLN2VAPDOUsm3Dz2TLlydTvvZ+G08P6GdMNc3US974Zji
	gq26adab+b/xAO+1WrT4l5D1sm7drSMkLOmKxySqckvOa1zp6u6qerHyDIdmEor2O8gtGrlq7um
	qJFiR2G6BLckd05vRNA6Sy5DMy27QiKBslYKTTcuetbZ4Dn3crci1wFjbMgctq+m1ArPPSPR1Z9
	enoQHh/mPzyy7i0ysH5LU5I2p3DZ37l/keaLLLOkSBqRaRHvZLIPyCTY8RRb74ZkzkmU1SLgMi1
	0sKG4J0h7Q3rPlqEzju9ecG0uGIfdotfvoaRMrzCXQjw2fXJVfgsqGauzdXUvf/jmpg7wNSX00z
	zCp1zaJDkw6C5sd6IJ7lcfpdE=
X-Received: by 2002:a05:690c:6d87:b0:88f:ccf7:25d9 with SMTP id 00721157ae682-8b520504b49mr194480457b3.60.1796109682090;
        Mon, 30 Nov 2026 23:21:22 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52028c7f5sm141501177b3.12.2026.11.30.23.21.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:21:20 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
Subject: [PATCH iwl-next 0/4] e1000: phylink for the Intel CE4100 GbE
Date: Tue, 01 Dec 2026 02:21:16 -0500
Message-Id: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMwQ6CMBAFf4W8s5t0SSTWXzEeYFlglVTSomII/
 27F42QysyJpNE04FyuivizZI2TgQwEZ6tArWZsZpSsrZq5I2TlH0/AZLdzJt0cR8aem7jxyM0X
 tbNl/F9h7pKDLjOvfpGdzU5l/O2zbF7/KnS97AAAA
X-Change-ID: 20261116-e1000-phylink-9d5ccc98baf9
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Russell King <linux@armlinux.org.uk>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Joseph Telaak <joseph@telaak.dev>
X-Mailer: b4 0.16.0

The GbE of the Intel CE4100 family (PCI 8086:2e6e) has an RGMII interface
and its own MDIO controller. e1000 only handles a PHY it drives itself,
so a MAC wired straight to a switch port fails to probe, and a PHY on the
bus never gets its own driver.

This series lets the device tree describe the link. Patch 1 documents
the node, patch 2 hands a fixed link to phylink, patch 3 attaches a PHY
on the MAC's MDIO bus through phylink, and patch 4 disables EEE, which
the MAC cannot do. Without these properties nothing changes at run time;
E1000 now selects PHYLINK.

Tested on two CE5300 boards, on a backport to 7.3: one with an RTL8211E
(1G and 100M, MTU changes, ifdown/ifup, VLAN filter and offload changes,
pause, autoneg restart, PHY LEDs offloaded to the netdev trigger), and
one wired to a BCM53125 switch with a fixed link (1G through the switch,
STP). Both also ran with lockdep and CONFIG_DEBUG_ATOMIC_SLEEP, without
warnings. Suspend/resume and PCI error recovery were not tested; with
Wake-on-LAN enabled only by the EEPROM default, phylink does not keep
the link up across suspend.

---
Joseph Telaak (4):
      dt-bindings: net: add the Intel CE4100 GbE
      e1000: use phylink for a CE4100 fixed link
      e1000: attach a CE4100 PHY through phylink
      e1000: disable EEE on a CE4100 PHY under phylink

 .../devicetree/bindings/net/intel,ce4100-gbe.yaml  |  90 ++++++
 MAINTAINERS                                        |   1 +
 drivers/net/ethernet/intel/Kconfig                 |   1 +
 drivers/net/ethernet/intel/e1000/e1000.h           |   8 +
 drivers/net/ethernet/intel/e1000/e1000_ethtool.c   |  36 +++
 drivers/net/ethernet/intel/e1000/e1000_hw.c        | 135 ++++++++-
 drivers/net/ethernet/intel/e1000/e1000_hw.h        |   7 +
 drivers/net/ethernet/intel/e1000/e1000_main.c      | 325 ++++++++++++++++++++-
 8 files changed, 591 insertions(+), 12 deletions(-)
---
base-commit: eacacbbea61ffb13e053f9dca732f007b924ef8a
change-id: 20261116-e1000-phylink-9d5ccc98baf9

Best regards,
--  
Joseph Telaak <joseph@telaak.dev>

