Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343019;
	b=yEsXzc+/+knoDBT77xy1PG7QXbv9j4dSCu4oLeAOA/30H3ZXV15D4Y740jkvIirQH8l5
	 6kZ9UpacdRKpkfEz97yE0+sGn4ypCXBwuayNcKUWNpOcMyA/F3rycvMfldUouUMdCzQzw
	 4QZ0Lc1Mf3JyDBztgs10cPnbFoUusox7NC4YFDp3qCiM1efOxRFlz7AmKicZNfbChhCOw
	 GMrClW0zc2RuN/nquvPOCz2djV1kCZF3FM4LnT7vKg11pFdhtpk1SYYB0AeiOtjgxIzD2
	 eOAo3cbWLvZncstImEO3FNChFnK/FRAP6IovCYfKatAy16wP7v1RfEfdULMYE3irNMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/J23+vkEQLCD6cZ/L80pX88GlobKHZ8gRkMcUi2i10I=;
	b=WZDqZuFIC03xCV5KHKDOGX8+0nQEHrimfsdDTXCCf9UWL2P0PJN13WCC9LRP+SRRgcRR
	 Hc2DjiPQdbt1qvcYREtxyyyt9hhu+cng0SJ7Y6Al4FZ1XfNBmuGBVDnx30dTskBQcxEY8
	 EGIxLbqtXrTjDvM4DOSe9stflBoEO0wL+FjNFRU0nZSPjTs0RNMBa6YB148mQlvI1djtP
	 sdfpbAQPPVBVJEEkDxHtI57cGsU2Rx8OO77zbgWAOfH9GI3zpMjLekCnITyyDyD7HN7sD
	 VkIwGXMG6ersRSaPOJKsZz7fc2jwmhrOuhn4LEikCxDJyNF33VTcvOtQ5813fU+9kug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=IuYYZ6lN;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263D7606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 263D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=IuYYZ6lN
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd86ee2b3cso5070595e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:56:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797343016; x=1797947816; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/J23+vkEQLCD6cZ/L80pX88GlobKHZ8gRkMcUi2i10I=;
        b=IuYYZ6lNnOsX7/VXgQ+j3v5bhLkxSmSFMmDvJyfOT80nxZC5sp4Kn65kRdOAbD4d/H
         Z6JUrkv3gpUz7z8OOphVE954GXOug6auY/+ggSWOBISP5NT9ueR0BoS7xU1/uUWP26n+
         PKGMeB5tZURsye4bXPRD70O2sX7+cSf68pERYJ+ix9/6ic53dXsTYpgYX2MF8inK/1lt
         zlCoZCNzhqrwp9pYBsq+6c5KBnRP+XJPzb3PPfaxJQYfzrngQRIDUNN9d0E06Rz+jDcr
         cLFdJ0DsSFzqSCRsPXrFeLvO2fWys2PTCpoU5754CYB98m0it8uUS1GHJHSCsUw/FJgj
         qYTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343016; x=1797947816;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/J23+vkEQLCD6cZ/L80pX88GlobKHZ8gRkMcUi2i10I=;
        b=d7efUE2B1nl1fg8ymb/Po+LjvXQlLDlc7fGsQl9kDlf1AxhX/5Kz0Nbsq8TopQYsHc
         2YTtp4v+L3sHkRVN3Lh5yxUakjDBxd/RWEONRRvM4UJ/6043YILmCtCeK4lyvSiJ3a6c
         FAbHEU/dQRsHwgD67+UbbpVOgdbqnl/OZbo+lidrSDkrnqC+gxCmo6Ks3DK0uhNybH3O
         TtXC2oq1hDNF2uPPneFLcsdEfGov40i1CnoZnjEmIJrEnDHvXCB0in5rvf+Ikg0ZxPD5
         ZQImSaPnQy8ivu+yQX+G0e7fgUYy8u28knGDUU7pwXhOzmeUmaBZ0i91u0WjsLaa0tAE
         P1qQ==
X-Forwarded-Encrypted: i=1; AL+hErHtf19N94Dr4QPyIC5EyiriwJyvJEQnFA7sznA1/5K4RUeylNYUxBsZOsm7d0Jlu0FyFotB5kIK8zbdhIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxZ0feNPqcLdqJ5fjjNc05eg664/2RdRM1ZI6PMGIw+vwqRJCu
	KIGbqW+vLBjMjLBSFwhA9hmFGoLeBQBZqhGYhaPmUJbNgYNs+D0VUyTpDGCh2vNwpg==
X-Gm-Gg: AZFdTZfPUtxSWHnMRML8KWXYW9Xv9qYY++6vglIZhNc8nyEtwcPhzhTjIGbqTyltEwn
	F2LaV73Q526sWkj7u3y43UDHV8mx1rkEBaixBxdkw22DbjC5BVYuwNlYeamboZuj4vR/oFSaUAw
	fiZ5wy0/pQ7xLaEut88/GzLXJsHrJCoN4wkOpN6GrLs/jOsHUqdGNI2+es/7pe+fMr+/3sejZHE
	OIJPzw4nt7wdwHpr7fRCZhTR/1StnLAcRhFdcFX63QkUmh9U1c/UD8QMPEERAhAzeOqi5MxFxmi
	kpljjCpcG6dprya/XJeujRQAsnl4b8Mu/kywMYRNWwUNc2t9sbBy6bY4NFDvLKQCIkncqCIm70P
	pSPoRAD5BreiTk7vEbvh6fQhiCzhfPqHITnlGspF/1efHmFMRJgcz8uln+4fZrYVbJTRcn3YNvs
	USgaPAU4s/4KVZLgMY4Y4pXOlyUra8LA1vpZtwEwQVF4uMMm1zABQ4ZHy8VeQvHAaJ3fh0GxoJm
	n5T8HteXUbfZ66gmPQ75iCSAz0Yo42kwS5mSvpjaKYlKkz+lO2qlVMVfnl3Y8N6MPJI6s0cHoYV
	DX7BTQYmSJRYcuhhcifbsSmsaDWD1J0T4X2W6b8W19z8C2VY9r9A3kFjjw==
X-Received: by 2002:a05:600c:a45:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bd8c1a3dc4mr40137655e9.14.1797343016540;
        Tue, 15 Dec 2026 05:56:56 -0800 (PST)
Received: from [127.0.0.2] ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm69309285e9.2.2026.12.15.05.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:56:56 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Subject: [PATCH net-next v3 0/5] net: add HPE GXP UMAC support
Date: Tue, 15 Dec 2026 14:56:03 +0100
Message-Id: <20261215-umac-v3-0-8197af91cffb@9elements.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12NQQ7CIBBFr9LMWgwMLY2uvIdxQXG0GEsNUFLT9
 O7S6kJdvsx/byYI5C0F2BcTeEo22N5lkJsCTKvdlZg9ZwbkqATyig2dNqyRUqvMWGIJefrwdLH
 jmjmCo8gcjRFO70sYmhuZuFSWbWtD7P1z/ZjEavzGk2Cc8XqntFZUCVMfdnSnjlwMW9N3azbhl
 yj4R8Qsal4q0yiUKM2/OM/zCx8hl/vxAAAA
X-Change-ID: 20261205-umac-b33a66122424
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 Georg Hackel <georg.hackel@9elements.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3631;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=VhjxU0iBPaDQlC6A2PFLFYVDFUz8EqnbTkHmm4BZzys=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrIUcJa96zNW1FDPV+MxRw4RsY5iUeyKZTkSf50
 rurUS6M1fmJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayFHCQAKCRBimpLMgN6T
 yxUdD/0WXqpLCl1NnOWi7nmsxQxJKExqSZRyFRzBbptiPA2+OIbFLU/hbAFNIY05vTUuOatB7SN
 7+ZQalww3AzyAhCYrQnH/Iz5JIlizDGJJLvIRCwtTHd1XIcRqOcQB4OtOLXKr4fBnLFl203+Ijk
 zJ4MkKpQMpC80wqfit3EW8YT0+XidhlOgjaI+MHIH/W4MIXuAcaxvA390GG3awfuSxjw7+OX8if
 uTvNqQOcv+zIGNFpU5nVtbTm9fAc92j2GvwSBBTggz8JJfZ0HzsMTbKQX0Uh9Ojo64edv7mA0fH
 lVa+ewEBxAyBuqPH8+5R/7U8Nd0BuN2UguxouTr/INEk2/ljXXq6gKgGFDChF1juaXJW7K65gjF
 W7IAIKrVfhJdAkUjXrAcBvpdFbIfVg8rzLzRT9+oaaeRgwoMs9Lyp7IZuJKVqFAtBL33GNRrcWY
 O0Uxhpk1ZLQYRSUq3q/Tkw2CF+WEunHlvmTtFbtIElp1wLkFXJgQjKDW9W4zFn0ukzZfCyZbbPg
 kOC9tYP6cAyBwfZteDf+Zo8yoc26iZyQQ/UI8d7OGFN9BWfAH+D5gXWp8JbZP+0dM8bfS0OrGdg
 wqhZRA9e8osDepPfpyWmqYWm4RHLvsSjKGzYvyuOZAVE+q+IrFS7X93JlP9JcotpOBgYnle6ks4
 j05hH1SfGL7c0Xg==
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

Michal Gorlas (4):
      dt-bindings: reset: add HPE GXP reset controller
      reset: simple: add HPE GXP support
      net: ethernet: add HPE GXP UMAC driver
      MAINTAINERS: Add HPE GXP UMAC entry

 .../devicetree/bindings/net/hpe,gxp-umac.yaml      |  156 +++
 .../devicetree/bindings/reset/hpe,gxp-reset.yaml   |   40 +
 MAINTAINERS                                        |    9 +
 drivers/net/ethernet/Kconfig                       |    1 +
 drivers/net/ethernet/Makefile                      |    1 +
 drivers/net/ethernet/hpe/Kconfig                   |   37 +
 drivers/net/ethernet/hpe/Makefile                  |    6 +
 drivers/net/ethernet/hpe/gxp_umac.c                | 1407 ++++++++++++++++++++
 drivers/net/ethernet/hpe/gxp_umac.h                |  117 ++
 drivers/reset/Kconfig                              |    3 +-
 drivers/reset/reset-simple.c                       |    1 +
 11 files changed, 1777 insertions(+), 1 deletion(-)
---
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
change-id: 20261205-umac-b33a66122424

Best regards,
--  
Michal Gorlas <michal.gorlas@9elements.com>

