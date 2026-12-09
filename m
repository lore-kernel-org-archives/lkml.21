Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803607;
	b=FvR6clM5OMu/xRU1WEMN24l1UL6KHU4qZoSFFgbjebldNxO25Cm1HcY+5SIl7s8NAueb
	 imcz1EbSmdPdHhtL4Xyuxl+7JHKg9VV3W3I8tu2aJ5mDrNSUvUMxsHW+Lp6GgF4n9dwZ8
	 /jGtLq1hMBNbR8vOs599mX6Qnn0ZM3D8smMiDwNxYb200YpCXeTuIICsNwbTheaKbqD+M
	 byx3wDllmqcnm2aqN+nHbCrln92xG+zOhzsYb+n3OHiMjQGI7Lsmzf08b/Nslr5b82m58
	 cQvLCf6UBoAROqgjR+OAOv/p9L2JeknUOwhFEOmtEw+PF6KH1mHuz1q/RENtrQMM2Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7NvURvLgqXYTXB9ag9nBjbXJfL4OGT95b6a9FoSpTCU=;
	b=KGeeylgAP83ZpPC7om4BWdP2sdvCEgterSQPm0+jhCLf3i+boeSGxmNaIcRCHk2DG4/U
	 ku7iV6p/+mA5VuQt53LgywDNkWXmVBh+YpGLjx922SfMkt+g8h5wMls2H9r/64WNofTKf
	 z64uanofoHBUrPUsCYTNZVFtqRa9Z+D1Os60KiAt5Oww5hQzff+DXwQkLD1RBs9cvUb/R
	 nQQATKdWapPnN6M0Xc9mrdugEhxHr8AfOhFnkTfF0I2BVR7fBnFxppjWLygPyIJh7tLN+
	 Wk5AK7KBuTRzCEXjLxnb9G1NWRWAfFVrf9ONrdOgfzDXsLYPixcUNeDeCkxs26xxKnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNSIz2TO;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B46606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17B46606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hNSIz2TO
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5587af3de8so98991166b.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803605; x=1797408405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7NvURvLgqXYTXB9ag9nBjbXJfL4OGT95b6a9FoSpTCU=;
        b=hNSIz2TOfjWCszHj7upWjtegwn+iI8jkogOQudvgkXs0TVcqUc2E9g3dWL+o4MAoa/
         aP+DmOo1E31JgQWiUCewwXQ6EytTfiiozzxTPaQTivWW2ZsBJdAiQwIu7QLZrIyrC1q8
         r3+YeFjZyWZMv1oiZg0O7fOEChoqxrB90RboKPNoE4OXDbzILfS0iHG8FDQ98EBk+u6z
         08iWhacpxOzVePFtrlreUtsg7vH+h1sRT20pfer7WgDNMVE2NkGqwt4FRUs6woxlznT7
         vop0UOfbhTEb/N+5kjXKTI9NrH8HJu4VsLvGwUnE4dlztHQqX/aiGajKLTXxdufR758A
         v72w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803605; x=1797408405;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NvURvLgqXYTXB9ag9nBjbXJfL4OGT95b6a9FoSpTCU=;
        b=t8w8aCIk+1ocf+LMXlNsVd+cAjhTaw1DWTv8J8KlB9RFR1dr5BbtxSjxRkkCb5H0fq
         5Zvh82eEL+Zox2GE2sL1nAKtHN1FrwVB/tYzwbcjXlEtF7PjEncRXtdkQqpr/BMTVFHg
         MHWu42k4p6rbM1sB9RAtbOcEflEg9jXgP08LFOs2MFnOUuZEurw8rZSepJPay842g3FB
         i9xQ/eePa30M6s0CDdPqab9g6MaNvsGUyn24vdDQDd23VjLu9fRNHSvcbYN6AKco+zN9
         +mIwSkmBUxH9a7NCMfwdxM44svbP5krXjn0SKcgzxm48Fs0yFIrLRDvgysMqQ3Dbx8bY
         RTBA==
X-Forwarded-Encrypted: i=1; AL+hErFPPnwQg/rPOjLSAXgfNp/OzqC23bACGpCph/WXxFQVZfRGN3N/NT+TOlbd+uTkUk8LfVzvEboAdQk0+tI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwn0mQwCf884nZdhqdkUza3nLFOlR+gwxSROenhRO1B5+YI6Nh
	lRkdWfW+ShGEc6CUHF3PJqw0Oz0m33LikH74hExCOygLxeT9OZu9A+U0
X-Gm-Gg: AZFdTZch28CX9oTjRsLxKu97mjpiBnIGQM0MFyROaDRzhCqu1J/tlxvu+Dv6aPIOrEN
	RnB+Jzo8Xyw1sPaiDseAXoalEvXhznS3srNk09z2Y/09Zf7TCfClZ2nh2En7gGYjzKHGejQ3fJZ
	uPxRWK9559ZLIHHc2l5VrtKE9mdj5R45wwpDzDiWd8Lt1yy8OcVSuCbDywBiG54QOfUj/nEJqc4
	iw4FTG1T/qUifjhMXNLe+qu6qPRlNVhBtNjf7VP06i3H8NBSHNc9x5hbGZ5mfoIoPxH6z9t30Y4
	WtKk7wDY+pX4iruUymwCNdAkfihJcXKkAFeVYnnOLZoVp5iv3YzmVjO9NWWFxTnUOqzud5X6TQ3
	qNg6xPsDJ9B5/0LR1MI9ZZxA0pEzUsB3lvx631u6cPb9+IX/Q7EfyFR/V/vVenHAbYPleV1ijk1
	SgZA5sW+imChYs+1NCbbMVC5UHumwQuZAXsjmTNDLhh7Qvx7KBYtkO65uEjOWxrJ8EZNviC1VAI
	YPyjKRwCqbeaMAhJxSLwIU3TX8VfTZgA6CLiOi6YCGavPy9xmHI/uYcHOlnr1LelI6B8hzIiDtl
	LJDwKi44RWfn2Zp4Hj5hEPgp6Sw=
X-Received: by 2002:a17:906:4348:b0:c55:8c17:3798 with SMTP id a640c23a62f3a-c55965dd926mr106378966b.33.1796803605319;
        Wed, 09 Dec 2026 00:06:45 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf8543sm58164366b.45.2026.12.09.00.06.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:44 -0800 (PST)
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
Subject: [PATCH net-next v3 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Date: Wed,  9 Dec 2026 09:06:40 +0100
Message-ID: <20261209080642.24787-1-wafgo01@gmail.com>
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

v2: https://lore.kernel.org/all/20261206193516.136771-1-wafgo01@gmail.com/

Wadim Mueller (2):
  dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
  net: ethernet: broadcom: Add BCMBCA SYSTEMPORT driver

 .../net/brcm,bcm47622-systemport.yaml         |   75 ++
 MAINTAINERS                                   |    7 +
 drivers/net/ethernet/broadcom/Kconfig         |   13 +
 drivers/net/ethernet/broadcom/Makefile        |    1 +
 .../net/ethernet/broadcom/bcmbca_sysport.c    | 1185 +++++++++++++++++
 5 files changed, 1281 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/brcm,bcm47622-systemport.yaml
 create mode 100644 drivers/net/ethernet/broadcom/bcmbca_sysport.c


base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
-- 
2.56.1

