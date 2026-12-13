Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158724;
	b=36cdIt8GGIHBRs6bH2BY18xhRXs1/0Ju3FgqK1YmCJJle/IfbyFRAwrNxVQ4xRJVcyq2
	 YI6qrV9TbeNtBWgXw+Mg+P3tVMP8nnu+sU/CxkxitFlFdBsbiKidDr1wpV/gIBQzbgHA/
	 WzAZZyCpDt1l/VTfOccwdeGEOJBIXjM1Laam8rN1uNAyMGtdN1O1gqBKsPQ5XebtAIpKY
	 9FPMFynowTrbAoc4veRWYd8Vmq9uuvUWmYP0Kb57FDauN1D2idchEqI5cPIZUdK/UMfZo
	 aJHGUUh23DcHWGEs1SrGUkch3CiWpq5Gz4cPzwzoCAS394gIrIqkYacaGXemDW/DzaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dnyZ8eTG7CdJp9w0DHVuArmhj0cADZLl6dYeDi2uVLs=;
	b=dk5FaNUJFDr3dCEGNpxJpNjz1wMi8UuR7PKc3PlNgHRRm+QKV2FPyXHipkqUQ/FPBywO
	 eNe89lgAkIrQgY4rdHEDwyJTrmF3pEjqQyaSt5qph24GiKMSAniWT7oUanA9Eu50AqCj4
	 gSRTaTtHkl3OAIdnNAhremHfynQWCQfxAFHO680QPbiLEurE2t+IZYAPeWMVkk4nTZ9oA
	 foerwOFeJBQlqgsECT2EIQKvuCFXG6QW3CRLKj9+BdDrxI91PVFDj6eExGQGLvH5blMC8
	 CiWKt8UxCmKAYyDA4QOqMYPNNIzwBDMaWV3RiI7k8y0XVULmm3rmwtbfHD/66flx+zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVVLVfwb;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24149606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24149606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVVLVfwb
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55abbe80d3so409316466b.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797158722; x=1797763522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dnyZ8eTG7CdJp9w0DHVuArmhj0cADZLl6dYeDi2uVLs=;
        b=GVVLVfwb5lN+ttpnpGYjyc3Kr+2gvzLvW9I2rK+B8y5HYh5k8pBATqkB+qoSU5zF/c
         Gy+jXki32moNGUvQY69d3Ve2MgCqQxLhYYioF6Rp0qeRLvD1wrH69ShNv5mfRUvHgCfm
         rrTbdcIhDzOYXC0RW5cvmVzLRlYqG6WKbKAn+t8KSIi2o2bPUuQX02WI3Ah7+/LJta+E
         f35sdhmarhxbGP5zLTU7WZ9CbbuqhWEigV3kWjE59unmzoSkosquN4Fs3JfYRJOsUfs1
         TXc4m88SlYXa78wJY1gsz8XbbNI4qmfAt6zSheBmCoB8TdzlNchB8z92GgRP8NuU/aHj
         zcKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797158722; x=1797763522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnyZ8eTG7CdJp9w0DHVuArmhj0cADZLl6dYeDi2uVLs=;
        b=oljkFav2Xmw+pqGWunDJtq2N1LFxEyIHd5U45f5ye3eJ2XMdIBWvU1I4FrE90jFtfc
         Fp43fEW93Gpt10cW/BbrDu27QtYKPxswHds/p5IFS/XKPPT8K4M5er/DKge4M6CGYYoC
         zXE2wcDuxG1v3+dw26KkXpr4b+a5YIdS11DkawZzdqmt/KZ8zurllm4Er3GTVaBJSCym
         qIB0tcXQh0npsW9AXv9SG6RYMkZBtU3bIcxrq9NIdozHCIQKepZd5fbBXhV476Rjn7xU
         yls+7wVdKQur2ieIpjOxRd4n222gt+1De1uGeChX0XhVdw2OczPXKBQsFPzr5EGkaepw
         ZIcA==
X-Forwarded-Encrypted: i=1; AL+hErEVIpLuLgFZfn6Li+syIezV6FYHslMbkKzbvG6Htf36qW5+uiCpq28M9OzuHdb7tkkYiPeOUvRkJvORQT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYxjYfdSkozU0iqrHh9CyoQxyI0ynZ268SwTPkms2g6C7+SBpT
	V7D03aEAL3GdBukfq6WHGeT8jm2JigtaCcH0Es4aPZeAbvlAsJy73jrK
X-Gm-Gg: AZFdTZfFyCVqI9C5C3rFlRsaR4l3OgI7RDt7uXgzozJJXdtxxTEbqGy0qH0kO3NlMmR
	4S3Y44VfHzXIA+tbqEgh7nhnSAcnfPULDmNB6NQiDNoDB/FqlvROvX0N1GQR9gEanFT7kDqiJC+
	BiwL5UOdU7I5SYbBHz+vCZOwPTkZkhj0Cyw3zwYWOLoHMk8flY5etVh+4jrOgzfCxi0ulxZgfhR
	ZB54A+yu3kx5BT1JQrLbxAhQEnQUvNsAniMj4oCRt8q+bQ8sPaW6+KEseD3nwvZGURqgUOQtOUE
	uRi+alaCtgf15tzFLkSFQt1cKpTqWD1iOGs2pqs/4ffMG/HnxCfAAuKF63S2awIQleS4coipjBW
	WlkkgZvzvqxI/xvOG13Ll/xPu7h/R20KnE/Juz2cfy7M2ziCBDi4chInnnyc3wWffxeLF9COmIx
	EPqxn/EQ0M5d+AGONxHwO3cxDyBzQZ0SyhtACh9Is2D1KCI1js8zdvs/C11NbKHR2IMDJsuFwMp
	ysdHlXc4mWhtoMgQjlhHBbjiJc2m8yKb4F50CIk4j1r4S1qjbW7xLtbpGBIRVu2PuFEDKQ/mF3O
	VbP76oJabhm/8wH1ARRjZWaNiw==
X-Received: by 2002:a17:907:e8d:b0:c55:88f8:755 with SMTP id a640c23a62f3a-c55eddffb48mr241724166b.42.1797158721888;
        Sun, 13 Dec 2026 02:45:21 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b6d35sm56115666b.52.2026.12.13.02.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:45:21 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next v4 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Sun, 13 Dec 2026 11:45:13 +0100
Message-ID: <20261213104515.2030408-1-wafgo01@gmail.com>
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

This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
(BCM6755 on ASUS RT-AX56U). UniMAC is like in bcmsysport, but the DMA
engine is different, so it is a new driver.

Tested on RT-AX56U WAN port: iperf3 TCP 940 Mbit/s both directions,
ping up to 1500 bytes, MTU change, link down/up. With my local LAN
patches I also tested routing and NAT between WAN and LAN at about 1G
line rate.

Changes since v3:
- stop: if the DMA does not stop, do not free the rings (leak them)
- stop: disable TX queue again after TX NAPI is off, stop it before
  register_netdev()
- RX: read RDMA_PINDEX with readl() for ordering, reset the descriptor
  status when the old buffer is reused
- UniMAC reset: do not keep an old SW_RESET bit, read back before the
  delay, same for the TOPCTRL flush
- stats: use u64_stats_t
- Kconfig: fix the name of the SYSTEMPORT driver in the help text
- all from Sashiko; add Conor's Ack on 1/2

Changes since v2:
- RX: do not drop frames with RSB byte 0x0e bit 0 set. It is not an
  error bit, v2 dropped all TCP frames (ping still worked)
- probe: stop the DMA left running by CFE after a network boot
- RX/TX NAPI: ack the interrupt before the last ring check (Sashiko)
- TX: fix tx_cons ordering with smp_store_release/load_acquire, drop
  too long skbs, try_stop on a full ring (Sashiko)
- lock UMAC_CMD read-modify-write (Sashiko)
- set max_mtu, RSB and frame must fit into one RX buffer
- name the IRQs <ifname>-rx/-tx
- binding: describe the interrupt router, drop the mdio node from the
  example, BCM6755 uses the BCM47622 compatible (Conor Dooley)

v3: https://lore.kernel.org/all/20261209080642.24787-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193516.136771-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   75 +
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1212 +++++++++++++++++
 5 files changed, 1308 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: 82560a7ce5dd73a01856b11124e81fd868e7bf54
-- 
2.56.1

