Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796994761;
	b=LSYZqVnxSTbm7g5DMDpqdjscY84sOeJkfBytmy+FAwBpjxUar/q8YaI0UoRyPUS1JxJ7
	 MLdnkG87q40H4D3qEiDb63Dm6CdCPeefFWh+DwiJ2ydpQeazH3onO4GauX59l2xuPqZvk
	 iANZ/bzabOLMUP+YbVkflTgl8x8eUK3LpBa2bIu3JOmMkWzeDXtxSKUAj83xB5o0PoNqH
	 rQNgLx6nE2ohgN7tBb+ywwuAxoskZPCkTWNu04ZBlWZgXLGdcA2kCbe1ozAvWUX5LS3v6
	 ETJXnraRpYEivfyBevpknigq4DtEuH87YqkpEkQR/N6krTofQrIzX/sWQ9SREycLDGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994761;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ZfiINfnkVnlzwlFSWdedgtTITn5ppvr9A1TmASrELTs=;
	b=wGdgsgVUg0Si7DaDEmOPZrtFVetXMOR3AS0AIy2sLP+j2xwxL4gGPz9D35tantGY1kja
	 RCOyW1xOivxsip6/OhHNUX1M/Bu+n998g+Jcc+GrJc5tSVQq/qJdOBJs+Iq6d7Ha8a48A
	 dBA59tDVL/r8s8Q63Xu4MEe1w9naKxLvsBvJDwBbMvrFRSpvpyfoT9JnTmME0thdH/TAk
	 OJY0Jwd4EgHnQpOYry2sYGecdnHrF0hsoDcFB4/2r9hz18uLCfAO2yPH+8ZcMgjH4h18k
	 9IzVMNWSoudeVA8SIzlPTX41b2gpqi6nz/vYVLKEJ6yZTXTb9NwbCPbpzJFd1HqZIHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gG09UEUk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D5B606A32D;
	Fri, 11 Dec 2026 13:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gG09UEUk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796994761;
	b=IzDvTUxiqVTb4y3DvAJdVANZkgPAf9F/1X55te5qjOzL4WtVjxKpd8on/kDk3IKqhYwH
	 OyQMXldcv6GXNcGX4mOPUFU1p5cqZpFaV2A51jg062lg6W8UYqgl2YJl8jK3JTAelTqpp
	 BmTlDV5fsiA5oQ3wcsXEZ6UjSLSwIt9bmIEDqP5GOFIMGkvtJ+SIdeje0OHmmKUEjPyrE
	 +NIvYXziJiE9M2H4CjdrC3izyU8C//uNJuEXfMUicqObMzF1jPJQIZ+EjZ5KuxXVe16Wu
	 7L7TTIxAzhAh2A7qNOKGt45VRPff9XqH+4Oi6iojt1pHi4kWRuQgAbtNa+ES/XVlRMQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796994761;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ZfiINfnkVnlzwlFSWdedgtTITn5ppvr9A1TmASrELTs=;
	b=ljuQdBG1lXxraaWY9wrd5/2kCXSiXayBK7PeM19nxf3iOcp90flm+eZqt9sD+awKVxfF
	 AVIYVLRk5ekFk/neQTApeKepSvVjWpjtYyqdMSwViPiCjeE5DgFTMGBLyc1Nnr/bc6y0v
	 KnlzLRj78ywYvGupaivpt7RqXS6Q0ozjS2vGzzhNfPjJs2njJd/sbWQej8IrsiZPKIbug
	 j6We2LmhHQqn4uDjOmkgCnSkXqLyZT8OPwevAdYBF5cP1CNbJMEybjMCXOQO9yY1Xtu0C
	 YIcGe/VG/OQhfZlgsDzbaQtiQKTX85Dqka0yQxOCkyNBLCs82JwyjZVVmJKYJru39ww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B007A1F0092B;
	Fri, 11 Dec 2026 13:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994761;
	bh=ZfiINfnkVnlzwlFSWdedgtTITn5ppvr9A1TmASrELTs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=gG09UEUkubYo2EICaFc47BxEmXinVyRvSEnXzSmV3OTH1AVTS4/esKsG8tA+7dss8
	 HnyJmVWOq9CZfDoaLbOauXxHU4HocMbih6JTLjLXRk0Bb4kv1bM1FDYeEYP4eZzT2B
	 Xp6VguUYQxgu0S5SuZMx3Bvzrcz0zW4PPWXpeW/Djx/Zr4EFr94oKQ3UT8O19ZDS0h
	 QwuckEJLKyt0ELRoqaeG/9d2aho0ExQUNWFGpI0a6Rgnc1v1s1H+DGpg/gF46cOLV2
	 h4zIc0adUhb+9KKDUYFM6cFLN2dwfnqX98UrGK7Fyq1PyB4mYh6OLhkZ3CCAsw6u5V
	 sUBmoLm80/s0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 411A85280D;
	Fri, 11 Dec 2026 13:12:40 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Subject: [PATCH net-next v14 0/3] Add Cortina Systems CS7542 network engine
 support
Date: Fri, 11 Dec 2026 16:12:37 +0300
Message-Id: <20261211-b4-cs7542-ethernet-v14-0-2952383cd640@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33S227cIBAG4FdZ+bquOMOsqqjvUfUChiHrKuttj
 GMlivbdi91UpTaqZFmygY+B+d+7TNNAuTuf3ruJliEPt7F8cPXp1OHFj4/UD7H86AQThnMh+6B
 6zFYr0dN8oWmkudeAXMeAlix1ZeHPidLwuqnfunXCSK9z9/33SH4JPwjn1fyYO9HzS9l4/lgQf
 KYeb9frMJ9PAoRHCAZk8gwxaMV9KG80zDvNbHmQpFErdaWc/Vbw+fRlq1cw96fY/JbxNvaL7Vk
 PKqAM2hkw7uvj1Q9Pn8t+D1uFlyHPt+ltu5CFbwX97+gLL16KQZNDETWrvI1bRE3oJiEKERl5i
 YaCtHpPyJowTUIWonRAR2kF8RD3hKoJ2yRUIcir6DAaSvxwEP2XEIw3CV0IhsxCAnSBhz1hakI
 0CVMI75AD05Q8pD1ha6LdEbvdBXiTkg0IZk+4mlBNwhVCBSM0EiRyYk9ATbSbCoVwKSRLUnLlD
 03lrDbaXeVsTYZ1HlBBCQccEF4j7b7yNaHoKTmKXoGXB0TUCLSRNaPSlYwLUIIzfkCqkJbxNrK
 mlAkdUgKjuf0Hud/vvwDX23vEjQQAAA==
X-Change-ID: 20261123-b4-cs7542-ethernet-59c15dbc7e7e
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, 
 Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, Willem de Bruijn <willemb@google.com>, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796994758; l=3339;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=430TRuaDpZKIolTreEjW14iuQe0hvU9k83O07Me3FgQ=;
 b=MOc1SnR+S9gJvBT02icQNEQ9FZzA735kz39v4nIhJIZorylx2G5kmaj8dfMiYiYEvwNC5b0re
 VRc+SuSBx9yAedBxYp50rDue8DgIL94EBY3+VOisEYmHgaYhn1HQvTB
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com

This series adds the three-GMAC network engine used by Cortina CS7542.
It requires the reset IDs and provider from CS7542 global-controls v7.

On Almond+ with the v7 reset provider, unbinding the Ethernet device
asserted all seven engine reset lines. Rebinding released all seven,
as verified by reading the global reset register. Bidirectional TCP on
LAN1 passed payload verification before and after the rebind. NAND
remained read-only during the RAM test.

Changes in v14:
- Drop the RESET_CONTROLLER Kconfig dependency following Philipp
  Zabel's review. Probe continues to require the seven exclusive reset
  controls. The ARM module also builds with reset support disabled.
- Follow DT property order in the binding and example, and separate
  the fixed-link node from the preceding property.
- Expedite an already pending RX refill when the batch budget is
  exhausted. Keep the existing retry when the hardware FIFO is full.
- Preserve the DDR tail settle delay and limit it to once per NAPI
  poll. Repoll before waiting on a second tail.
- Link to v13: https://patch.msgid.link/20261210-b4-cs7542-ethernet-v13-0-025bff965171@gmail.com

Changes in v13:
- Refer to global-controls v7 in the binding and describe hardware.
- Gate the driver on CS7542 or COMPILE_TEST.
- Verify RX buffer ownership before claiming an RX descriptor and
  require rebinding if ownership cannot be established.
- Let phylink handle carrier and fixed-link GPIO. Apply RX-only PAUSE
  to full-duplex asymmetric fixed links in the MAC.
- Preserve the unused QM MTU field and document the XRAM and VOQ setup.
- Recheck the XRAM tail before completing NAPI, batch QM FIFO refills
  and keep RX interrupt coalescing disabled.

Series dependencies: https://patch.msgid.link/20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com
Review: https://lore.kernel.org/netdev/c6ff9d655a384d2d8d0a1932fbf45306656f4f8f.camel@pengutronix.de/

---
Fil Dunsky (3):
      dt-bindings: net: Add Cortina CS7542 network engine
      net: cortina: Add CS7542 CPU network datapath
      MAINTAINERS: Add CS7542 network engine support

 .../bindings/net/cortina,cs7542-ethernet.yaml      |  162 ++
 MAINTAINERS                                        |    7 +
 drivers/net/ethernet/cortina/Kconfig               |   14 +
 drivers/net/ethernet/cortina/Makefile              |    3 +
 drivers/net/ethernet/cortina/cs752x_fe.c           |  475 +++++
 drivers/net/ethernet/cortina/cs752x_ne.c           | 2109 ++++++++++++++++++++
 drivers/net/ethernet/cortina/cs752x_ne.h           |   13 +
 drivers/net/ethernet/cortina/cs752x_sch_tm.c       |  690 +++++++
 8 files changed, 3473 insertions(+)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261123-b4-cs7542-ethernet-59c15dbc7e7e
prerequisite-message-id: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
prerequisite-patch-id: 27fe25055bcadb3c3fbc8b6788f31c2fb791df38
prerequisite-patch-id: 3a72bfb97a8b8d54a532e67116fac24ef8e4cddf
prerequisite-patch-id: ba09f70c0f7c0acf2fe012c5ef8e06a05710657a
prerequisite-patch-id: 66fccae72a8f951ac0ee182490e98543af29bd89
prerequisite-patch-id: 7fbe9405265ef3d1ec62811415a46c0061afd7c8
prerequisite-patch-id: dc663ae1878ed0321a83eb8062ecf4fc379f122b

Best regards,
--  
Fil Dunsky <filipp.dunsky@gmail.com>


