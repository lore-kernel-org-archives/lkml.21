Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457228;
	b=UQlWNGzsKUe6Cm/iw8zzrIlS3OiAMyZCZXg+EWdewxJPC0z5GwWozJijZhZQmss/s0Uk
	 jaUFc36tDihJTptNCgv+sXKveAcZ9V08+rcCKcn7S/CLpffUemiG2dDz0dtljK8FFUSDI
	 3crBqxisAcrEyltTHh1ml4KxYER0by6bIt2fdVIVKGsxcTCtt4U5ZlNUDrTIoGVbfPilY
	 gmCA7+cw70Z0gUbXdSA8TTs9cwTCPtVtMEaSLpPAuqoZJIjppmRd9uRLj9M+Ey/N7h+Bl
	 mJM3fqnW0xBaHyh86j7xbjtHLwhREzynDUrc8/LicxnJAG0wj/WQ361R8/Nj4GffYEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sUurxLPe59vqCjRivSWMS+khW+VbrlBJZAvIGLesDc0=;
	b=ej37O5uZN4q1/zKjEMM+0nTn/bEYBQ/xbVA7j/0HfEJ8V8h2UJoSvRt9grtM90uxJE0E
	 /4qoMFRwqE+IQoDqKPIn05azoquIHN4G1ClXyHjKPKKMqoN0O05X3lvvTra8dgRCX3Kh6
	 L5Etg4Yljgv4NxobuT2nbZ8yhCTVfPnRcSG0QRp5Bhbra0KS97vzoBg+iZv14g93ewDTq
	 Y2tRrul0+KB7R/6Ulumq2K2xQr7jZQPcSQmWSnTQRFusbQzIpj5wVHUQHoKvx/UepHvv7
	 yKizfqaIN8S6gy90IXu6coLWlcyPjNFnLvCwgOl0bQbwm22KtagbkpvXwzXeyc0yWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsTKkD0x;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7323606A337
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7323606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NsTKkD0x
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5273da69b9so19099666b.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457213; x=1798062013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sUurxLPe59vqCjRivSWMS+khW+VbrlBJZAvIGLesDc0=;
        b=NsTKkD0xatBsvQhPyYMiCVJs2uvopEg6InMn+XGjDQ3eVt8QKKIUFfBv9Jm+kogGL+
         5AvXHlKyy5r8Df++wqhBiriHIopuTVEMEAfA3h7QH1JxkWYah1SxUfP+O5HSujUWxrcl
         ofGOZbPvWtePO/W5SOSDeX7kACC0o3Q/kmgMJtbgrtWZwGQ0obSvQDT6wAWrPcpCKofH
         hHz8Pnt3UX/Ya9on6ISaP2dPR+WpbvAMVo/IVWwtZvDaq0DTxQ9F5FeBiYagvucxQ6hE
         NxoPYOkE8MtCA8fjtUcw7/czu4SQIjMGWFBpcbgMQzqBxEnptai4GLKsNgFvtRbOiksQ
         E+xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457213; x=1798062013;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUurxLPe59vqCjRivSWMS+khW+VbrlBJZAvIGLesDc0=;
        b=n3UmwKGEDgc1aZLAixsv2D3ZPeW9GiAOVbUkh3kdB9lTM6T6Q33PQWvhWUDmiHrikT
         fl/F2upnIYWxGrEqCta7qClQ189Y/NqKBNUhFQN70nSP07GVDQdl7O1v5HioU2UUXhm2
         1L/SEIK06i6npkwW7srrMTd4qxXEWWfDDHRxFITsAYyrK3i/rxooFugERr2EfN4W4rCH
         DyONW8vCONpSAY3HEIncZvQ0UbSAbtNhzfe/OagDE324JD+crmYpmOcr//SEhtvyNk6x
         gg7M906EjF7GQ1AqzZLI4UG2LASXpleSnFlsKcoMRT1WAu5WxwzP6Yo3Hv5WlBQyz5QC
         uTlg==
X-Forwarded-Encrypted: i=1; AL+hErHmvOvKO2SqbRZTOgtT6CLSdlCxG2dIwd+Rxd9ebopuFB+Rqsiw+Lv2GidMjLqFLiWJwftbB0s0fFhSyH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uELtzh9Q0fNbKQcafkib08JApo9ueRxj9Yy9SkobN4plGO3sSJO
	WAZj+YEDmJlWVzMKr2HxlL5wtEOa+w3sq9jciI8iGR+doXUtsR778Ar/
X-Gm-Gg: AZFdTZfBBDRnpfiL/VaIXNEfA5bAFrkLrkN8seWOoHdwPBJW2gQsD51uzJKobGNfNbL
	XhY71V2JdyWTYEicVp5hOL5m3O4/7mxdCXMlCJgcQnckH+v61LtW0Z2opNq3HpDuuH7AoF6vlG0
	j+fkKysY6XVSoeaQfBGgmEPXlcPfaHtsUGt19QnBWq3ZQEKUWJHeHtz47+IeLilNSj5BOZHElnK
	TQ0AZ/CSr65KwYVmzpOi9BlM+dpL3I12gltdKSbn6nwQn/dNSlDK7fJcDnJ8cr9Lyrpz9LTvbdR
	tAfd/hDDkevHhO0JVqg6seCqGYel95iyvl5vcZQBaQ+YGUQlPl8JUqdVrpOxqnz6TJ5PCw5uxYX
	/urKjt72vF9vOnD6aHmEqtYmgb8Bf/5QRTlDpncU7P3OyQqbr0860+A7D+eXtcw0bwo8rNKDBUG
	Cqw61TIYFURzOWxjsadIg1S32DJ0SnpTiRn0RyovY7EdCUVnHA5KI2gtDkzelrS3UMWOGOwB0r8
	dluzoUWqyU6f69ECvZvFzKWxFQO1lzN8FFBX5umoTjqjng3m5xLAD73h+WYTAaaUI+7YWNdj3S+
	T8iTkSQnSlwUCRERNLZ7PRtQX8rn+Jj0N66R5ZF6mTltCKXa+g==
X-Received: by 2002:a17:907:608d:b0:c55:dfe7:45d5 with SMTP id a640c23a62f3a-c567517d445mr295769466b.41.1797457213300;
        Wed, 16 Dec 2026 13:40:13 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm115115766b.6.2026.12.16.13.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:40:12 -0800 (PST)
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
	Rajashekar Hudumula <rajashekar.hudumula@broadcom.com>,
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
Subject: [PATCH net-next v5 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Wed, 16 Dec 2026 22:40:10 +0100
Message-ID: <20261216214012.273316-1-wafgo01@gmail.com>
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

Tested on RT-AX56U: v4 on the WAN port with iperf3 TCP 940 Mbit/s both
directions. v5 on the LAN SYSTEMPORT (with my local switch patches):
iperf3 TCP with the router as endpoint, RX 909 / TX 620 Mbit/s, a 20 MB
HTTP download with the right sha256, ping up to 1500 bytes, max MTU,
10x link down/up and reboot with the interfaces up.

Changes since v4 (all from Sashiko):
- add a .shutdown callback, so the DMA is stopped before kexec
- open: stop the DMA before the rings are allocated, so a DMA that does
  not stop does not leak the new rings
- when the rings are leaked, orphan the TX skbs
- RX: enable the 2 byte pad after the RSB (RBUF_4B_ALGN), the IP header
  is now 4 byte aligned; RSB mode field is 2 bits
- do not set RXCHK_SKIP_FCS, UniMAC strips the FCS
- do not set the EEE/PM bits in TOPCTRL_PM_CNTL, no EEE support yet
- read-backs before the reset and flush delays with readl()
- probe: use the resource from devm_platform_get_and_ioremap_resource()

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

v4: https://lore.kernel.org/all/20261213104515.2030408-1-wafgo01@gmail.com/
v3: https://lore.kernel.org/all/20261209080642.24787-1-wafgo01@gmail.com/
v2: https://lore.kernel.org/all/20261206193516.136771-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   75 +
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1230 +++++++++++++++++
 5 files changed, 1326 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: b7b7a42a794cd3db87b993dd6ae806271a039263
-- 
2.56.1

