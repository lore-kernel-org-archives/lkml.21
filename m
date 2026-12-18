Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608546;
	b=s/Q5rKPSVkPCR53eB8H9ORgBVV/kxh0AY+yje8gOhwKw1v8WjiSYEzsWpn+6pXqWhg6F
	 I7Hl8jnmXwkc8hKPr7wsaLUURpR0vy/wkhjsEjalPSjmjCdxx3EbWxbrInRde6sBmNo44
	 AaWKa0RNlnie+PhiQgwyLjpMXAJiSViQoqxCe8ylDmm83fDpdvm0N8SSgUahnxRInrs9Z
	 7asr8/QgdVGPwaVpUobtrcl3IkIkcXkpeE5Lh8+DA9RTUvgfu01V/RUOVtfmAzpzBeAC4
	 u+RBj+3paVrgyMo7twCQT2mdun//BfII0TpU0RSryvzUHqmaAkNI9Yt7ovgaSqHRrjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8b9Ufo8qBKHZCe1/18299j3OJp6FMTeOCi7MvSx4VG4=;
	b=C95r6O3c6Ge4C63Ow7Rl7StHR9xxB7wlUmOQAqO63+ThJRU3Y3Ug8qj7A/h7+fp7pdS3
	 1zp2RVS2ZJtwyBsigXLb7mzZ6GqIXuKXo42+DhSQSHRFeGNJ4MIeVQckcxYPXpyiiLZoT
	 WiQjWMrOtBsIDaWPxvJQNnQIdc0ThmL4HGSEhMLYGP27tBvetEAtz8Y+fAVPb10YQItmg
	 E5LAtE59FPlA72kOfisAhm9DGxa96B0yuHkEo9OmAtJb0YaaIH78WF8U50XJmvKao0d2e
	 ycwRTEtft5x3ppdMfJDFFLHNHyS/rrd98NvzdcbeJdMZNixAovJ9WKa9wS51Gn3mJ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlQYt8wo;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB1F8606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB1F8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xlQYt8wo
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso369419266b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608544; x=1798213344; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8b9Ufo8qBKHZCe1/18299j3OJp6FMTeOCi7MvSx4VG4=;
        b=xlQYt8wolKz/G/5GfHJFa8wp4UHHTYKV7nLAReRjaFjVt0qRyYSMd2QsSF+TPD8AOE
         JuzeZsYRZG7x+O4GkDMYgjhhGHxF6inE9IkMUTyDO5ypz6otDebh/taE63jzMNw6bIDa
         XizsR4hfTs8ffF0cZ/zJk2wLZZlVsSnoOUi87qxvmlYovWOKPZJKUf4paIQwqe6FG+QF
         HWuRAp4C78vTLY0NsEbXcwPD11R4VFjpgf1LIb1gAbyvFp8SSU2AeM6XV6Vmbpz6yU1X
         BoT8QBkv9+8Eq1KgM7oiIs8RgaA2nEt1OJdMkssKZBLqM7EqrtVWXvT8MZwosdXacxzz
         Mj9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608544; x=1798213344;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8b9Ufo8qBKHZCe1/18299j3OJp6FMTeOCi7MvSx4VG4=;
        b=DlN3I/LmMiVfOJHVhEspQ4earqyXQAwYV7Pt+rnW1Xp7XRRgjFFxQol3iVnxGuvjkZ
         W0AKd7sv1xah4xyUennOcUg/5agpvX6l00AeKMumSD9LZPmPaPlUIZem4l4bL3TwyrqZ
         cxEhdDmkXq7AkNWSD44z0/R4j/AfBStgbpBgL7iZWVDCFCqwGHaX4kk8nBujbasuiSf0
         m+lxiyCpOTXRHqxOpielWiIsG8Rax6xYqwr8YEV3DyzTE0NFjJyFk2pSS1igJDq6mN58
         m2Yx1MDLXZHCBEakPPSD0ROn1McILyrztRTsy5QZ1+7jD7BPGk37aVDyz0L/VGu1H5cA
         4SqQ==
X-Forwarded-Encrypted: i=1; AL+hErF5UpROMOfrxFUiqUtBUF4NrNsADr25/Mev3cL02eV4kFvh76jdc28JfPq7VPlrqyTEFIHpflRTayF74ZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4Tz8IEXe7OnxC4Qk2IbnDZGR2QPn4Xyv8hurz02xoXQiBLcDN
	vFm97J8X5ZSQkh+Zqwvql9wZHi2R1sNI328LrWmUM6J3EySZscLkufP4
X-Gm-Gg: AZFdTZdhmFQj0kbg1lY1tCAPQcbrCq3IsS3fRh1oj2xoBDA1LSFdlfyvOLGrwTRiGC7
	2i9FaIY4i7yoHoKIUxl1jhefPcxOZ18F3NEVbOe0kfeuppoxGt0mmxTLSEujVKzHFHWlNwrY8RX
	CH7lFSxpQ4qKHhrrpbtS9MQQk5lxQIqfMmKzBRDa1i8sDN3lUUE/eQTZwLKQp0YJsbwvFHBNqYx
	SWJtwdztrZTQMLBVhRQS3fv/sGvIP16w2jtG3dC3NKVM3yLpqkSU0htOMAVZas+zlhF66L71DM4
	mvGYY4uJdQVE3KN80r1zAzCtsUKOA5H5jvDs0zU8Agb68Hhvs3Iw1IUmqlTqVjQQUphLq7xE88d
	06aZTHC51XRw+iIataJKT/hPYL6fgCxaySecjD5V2/UkoXh7Ou+6dS2me1AC9WCOx2yxVdnF6iP
	9xKlMZ/m8q2eo9yIOVEi169PCgQATWRQf115ZkWnVqnZC+VmjAH0POgjkBgVIBWOfQMVV92+plq
	ByjH+Uonm9w+mnhoa1yrHxVf81+T0ha719rTdHnE7oOIYjBc4sevaiFVTXmJVk+NF4n2nLbjqmm
	MY7Dvu5jVJmTiS+mcOlGobyGSHT8yGYaXKZ/7c4efLiHteL5ODth0kBJsqmcGHOH5V5UhrUHLPV
	Y
X-Received: by 2002:a17:906:d555:b0:c51:24a7:deb7 with SMTP id a640c23a62f3a-c56a3273134mr439746266b.3.1797608543862;
        Fri, 18 Dec 2026 07:42:23 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm47778066b.32.2026.12.18.07.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:23 -0800 (PST)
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
Subject: [PATCH 0/2] arm64: dts: broadcom: bcmbca: add TP-Link Archer AX11000 v1
Date: Fri, 18 Dec 2026 16:42:15 +0100
Message-ID: <20261218154217.559880-1-kudzo51@gmail.com>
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

The TP-Link Archer AX11000 v1 is a router with a BCM4908, 1 GiB of RAM,
512 MiB of NAND, three BCM43684 Wi-Fi chips on PCIe and an LP55231 LED
controller on I2C. As on the Archer AX6000 v1 [1], four of its eight LAN
sockets are on the SoC's switch and the other four on a BCM53134, and the
2.5G WAN socket is on a BCM54991E PHY.

This series describes the same parts as the AX6000 v1 series: the
buttons, USB, the four LAN sockets on the SoC's switch, and the bootloader
and firmware partitions of the NAND. The WAN port, the BCM53134, PCIe and
Bluetooth need the same driver changes as on the AX6000 v1 and will follow
with them. The LP55231 has a driver, but which LED each of its nine
channels drives on this board is not known yet.

The LAN labels follow the case, as on the AX6000 v1: socket 1 is switch
port 3.

Port 7 of the switch is not described; with commit acd017c2d4b7 ("net:
dsa: bcm_sf2: don't warn when BCM4908 port 7 is not used") in net-next,
bcm_sf2 probes without a warning.

Tested on the router with an OpenWrt build of Linux 6.18.67 that carries
out-of-tree bcm4908 patches (bcm_sf2 and bcm4908_enet among them, and the
port 7 fix above), booting a DTB built from these files and the
bcm4908.dtsi of devicetree-arm64/next, byte for byte the DTB that
dtbs_check builds: the board boots from NAND, the NAND partitions are
found, the four LAN ports register as lan1 to lan4 on switch ports 3 to 0,
TCP between the router and a host on one of its LAN ports ran at 941
Mbit/s from the router and 889 Mbit/s to it (one iperf3 stream each way,
with the router as one end), and the EHCI, OHCI and xHCI controllers
register. Each of the four buttons was pressed and reported the key code
of its node, through OpenWrt's gpio-button-hotplug, which binds to gpio-
keys-polled. A USB 2.0 stick enumerated at high speed through EHCI in the
Type-A socket; in the Type-C socket it did so with the DTB of the OpenWrt
port, which has the same USB nodes. dt_binding_check reports nothing for
brcm,bcmbca.yaml and dtbs_check nothing for the new DTB; with W=1, dtc
shows only the unit_address_vs_reg warning on /soc that bcm4908.dtsi gives
every BCM4908 board.

[1] https://lore.kernel.org/all/20261202100006.157858-1-kudzo51@gmail.com/

Kordian Chmielewski (2):
  dt-bindings: arm64: bcmbca: Add TP-Link Archer AX11000 v1 based on
    BCM4908
  arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer
    AX11000 v1

 .../bindings/arm/bcm/brcm,bcmbca.yaml         |   1 +
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile  |   1 +
 .../bcm4908-tplink-archer-ax11000-v1.dts      | 113 ++++++++++++++++++
 3 files changed, 115 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax11000-v1.dts


base-commit: 5922e72ae0d52c4776094ec1068993d1f1647697
-- 
2.56.1

