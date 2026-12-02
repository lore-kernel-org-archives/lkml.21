Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205611;
	b=a7Qr88zvA/h+myPW1PdCLm/eNF2LoO5X2ywWghjkpuq/kMToBdXzw66273NxVvjzs5Gr
	 2wGBaw272CXNZSHJ3hgx6EwZgMVYwM3lUl1W771hxabVIcHQVqVqXIYmHsRQtR4hQVneP
	 Nft/eTUFKVomqwAowUSkpJtBP0zV8Hxj0P7mlI+awI2UznOhQAGzd4u33bjoqyCVThJWs
	 /0w4ltUtuk9aXNRm6LnbEg5BiJHKA7W2cJQYycXVQBhk08MG8yAWYnHVoH8VBaoM7h9Hi
	 sYYL4OPYw1SwVv47b6/M278ZCrs7Khj3vEBzRs5zpN4T03b/T7BIXns21j+0qoTsS3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IwwbxVt/nRkFp+ayXWJD0jmGOZ+0cOQjasbsZsUBjV8=;
	b=pSBsWEuDsBGxM/1jKkih4a5OngZFE8Y63CeQNSceOJZsvzTRfHtm2QFx42aHSGK9NE7h
	 uzE91jFyJr67Fhz/Xze5VC/pxA7XDDvSatOYDVRIDgpyRyA1OSUxjAdOHSgJ1l01Yor4L
	 Mz1BkmyqsUOk8QzME7gm5cRYXIKnmM+qdSErxzwOIfHlc92814ELr5vQrHfZCGyjyGTKp
	 mMZ69Cy/dCZdNIPOTIg+PJfoQc6ELwOE5HnIUw+oqmPPDHeGbp3CJMn9Fru3V/5U8pITW
	 AeXzF5I/ynz/7Y+hzb8lsKoZr1givh1dutwSGLZmRpXjGDhgkLPLgpWVr6t/tLchMhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFKKjgMQ;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74256606A331
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74256606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFKKjgMQ
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c51bf011392so936388066b.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205609; x=1796810409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IwwbxVt/nRkFp+ayXWJD0jmGOZ+0cOQjasbsZsUBjV8=;
        b=gFKKjgMQiAqT+wWrwPYJZ8mHCwBGmO3q3xwWdUXM+kDv5UvNMX7tga5OzaIH5w4ciE
         dwGx0gq2icyhAbhU00Zwp7iWWgiIMAf+rTcsl/jU76uIQK/PLLJdrl2SCJrpl+fYjecQ
         CH0n//oteyoNemuGgShh3UC7xfmc+TEwHJ8EJTYnm0V8Vp0rLLgwi91Rr6I3L0Y+18ab
         RHT/aN3WFYSYtkHgEhxJuwVjcWSXUXhhAIzcIOU0qZ/G2YR0ei5SfPe4rNkR5euZ4fQx
         0NNLB18ZQzaeIbneJ5JctAdrl3n3X1iTfnROus2pzJxNO1f3jpBwM+HBZrLOTUdEYa+i
         DcyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwwbxVt/nRkFp+ayXWJD0jmGOZ+0cOQjasbsZsUBjV8=;
        b=aydYOUy6FE2vBnZnzTZveKisbT09yzU3GQ4E5fbZYMhCXL/w24HhXRvWMufsavMN8b
         BwHJHTUoY/QrqXpbOd61ml6vWKKl53WZzanltdmJJ0tRrlj0+VP2v44El4KKgxF0M80U
         uKVFeG4T2v2GDfCcIgQb2/ILv67AlixNcx8KcIvRKER5gqnBnnO8nM8bTvLmhl0TNVti
         zCHD+LkPC2SLomkpia9YRGDWHjxflOdT7zuSPlIoxX7o6Ki+LauuzCCkqqH+hLZ2RQvT
         +LNShF40EfUQ5ZWG0pIEAftpqvTT4yg8UGp40PO+uX+tHTikAyp2nytXALA1zJWrgW+8
         +I1w==
X-Forwarded-Encrypted: i=1; AL+hErE7HKAgWtEmPOPFRkQY5Tcyc3/0aiZEOL7UhkpIR8neJZrW15h1T4mGsDOTNKxBlgjRYCFU3NQSYqCiaMc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SMGgqddbK02TGHFi/jqhe81XfS58bYe0YaHBD2gywtc1pMfLS
	8Ybba4bMHa6QywyPYAumSO7/BVcuMxRN7EOZB6qMXnSz0coC7VuPJjXG
X-Gm-Gg: AZFdTZesnfbQJrzD+dpPHOPTHjhRFX2TSvoA3FsU5poTyhG+7EI7mZ4vhUpg3ux2Ugp
	TyheiH1pFf0lXrZC6cGHH1Qx3JnKh4dAsDJj0ydXBq1yBpg79SDkyHJ7gJshP2zgPfvdeg3Ex/g
	ee8HBzqLSXA2WyEtl0U9aE1IoxyzDeRoC+f9xr8EXOCi9ckcthnQoubWjJT9RxLxkj5Au5AsR6a
	dw47rSbGLd+VhiEkKqCtvJ/j2Ny89utIcHj4IyOQQiItosPwdfxPKm9LIEsw62u5J5xcA+zLkq4
	hqbgYDwDOAxbfgrRurRjn4+C6dyvHMG6tzlfItqc89P39x9Fw/0N9iMGqKN/xboFPoGiJDcy1l0
	OPe8ArtBoewNw7yQCSbku1cPiQACFooSCgYVK7QLzma3uXCbIFKYuuHzawPQSJxecKotIa/RHIs
	am2p9StPi+DE5NI2GlEfyWlkwXOqV0C36b+L3BNVkNqMmw5IRf0ryo6sZHthSny0nggGjUGr20k
	4zM2NBqV9dZ2tFfkqg6BbBojXQ+ZW6uuJHOZOSIvHwzshtA8xdLSMVYISeRhawRbF/UpRn9MaTi
	/9pKC4uzc3UhvlUnstnDDMY6qKIPNS0SHiJL6fRc
X-Received: by 2002:a17:907:3e92:b0:c51:f490:cafe with SMTP id a640c23a62f3a-c51f490cc10mr1040885866b.11.1796205608490;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1313240866b.62.2026.12.02.02.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] arm64: dts: broadcom: bcmbca: add TP-Link Archer AX6000 v1
Date: Wed,  2 Dec 2026 11:00:04 +0100
Message-ID: <20261202100006.157858-1-kudzo51@gmail.com>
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

The TP-Link Archer AX6000 v1 is a router with a BCM4908, 1 GiB of RAM and
128 MiB of NAND. Four of its eight LAN sockets are on the SoC's switch and
the other four on a BCM53134S; the 2.5G WAN socket is on a BCM54991E PHY,
and two BCM43684 Wi-Fi chips sit on PCIe.

This series describes what mainline supports today: the buttons, USB,
the four LAN sockets on the SoC's switch, and the bootloader and firmware
partitions of the NAND. The rest needs driver changes first and will
follow with them; the main obstacles are:
- the WAN port: the BCM54991E is on the SerDes, whose route in the
  bcm_sf2 crossbar code is still "if (0) /* FIXME */", and bcm84881 does
  not match the PHY's ID;
- the BCM53134S: it is on the RGMII pins, which the crossbar can connect
  to port 7 of the switch only in place of the SerDes, and b53 does not
  enable its Broadcom tag when its conduit is a user port of another
  Broadcom-tagged switch;
- PCIe: bcm4908.dtsi has no PCIe nodes yet, pcie-brcmstb needs changes
  for inbound DMA and for MSI on the BCM4908, and brcmfmac does not
  support the BCM43684;
- Bluetooth: a BCM20704 on the SoC's high-speed UART, and mainline has
  no driver for that UART;
- the LED controller, which has no driver in Linux.

The LAN labels follow the case: socket 1 is switch port 3, which the
device trees of the Netgear RAXE500 and the TP-Link Archer C2300 v1 also
label lan1.

Port 7 of the switch is not described, so until "net: dsa: bcm_sf2:
don't warn when BCM4908 port 7 is not used" [1], sent to netdev, is
applied, bcm_sf2_crossbar_setup() hits WARN(1, "Invalid port mode") at
probe.

Tested on the router with an OpenWrt build of Linux 6.18.55 that carries
out-of-tree bcm4908 patches (bcm_sf2 and bcm4908_enet among them),
booting a DTB built from these files and the unchanged bcm4908.dtsi (the
same in devicetree-arm64/next and in net), with the bcm_sf2 fix above:
the board boots from NAND with 1 GiB of RAM, the NAND partitions are
found, the four LAN ports register with their PHYs, TCP between the router
and a host on LAN socket 1 ran at 941 Mbit/s in both directions, and the
EHCI, OHCI and xHCI controllers register. Each of the four buttons was
pressed and reported the key code of its node, through OpenWrt's
gpio-button-hotplug, which binds to gpio-keys-polled. A USB 2.0 stick
enumerated at high speed through EHCI, and a USB 3 network adapter at
SuperSpeed through xHCI. dt_binding_check reports nothing for
brcm,bcmbca.yaml and dtbs_check nothing for the new DTB; with W=1, dtc
shows only the unit_address_vs_reg warning on /soc that bcm4908.dtsi
gives every BCM4908 board.

[1] https://lore.kernel.org/netdev/20261202095743.157195-1-kudzo51@gmail.com/

Kordian Chmielewski (2):
  dt-bindings: arm64: bcmbca: Add TP-Link Archer AX6000 v1 based on
    BCM4908
  arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer
    AX6000 v1

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   1 +
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile  |   1 +
 .../bcm4908-tplink-archer-ax6000-v1.dts       | 113 ++++++++++++++++++
 3 files changed, 115 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts

-- 
2.56.1

