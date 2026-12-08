Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743862;
	b=Ee8WP70pmis0zDWUosy98dWhwNhqSPKyT+NAB690+toB6mzvXTuNcisnzJ6OEpk7KiVq
	 7IlT+FJb1fVwOiwp/bvWA16epak1wd3aCFvLvrfrFaCdvfkyCjPoV5L/rl8AMGdNtlfqs
	 BjW+NI0C1CE9ytLWekjGixSRSF4RP5RHPRHWghQU1bAtiNU0LRchf72AI+TLxhMAy6vAr
	 aNTauVVljOIh54T/52GPGewAZ6NHpnZub6lw4lZfvyR6X1L60qkCuQumptqrpC+Fzri6n
	 kZYn7ni2kZriW9sio743END2BpPPYKEuNdvulvGq4DGbWSClaWXR+tGW8iopvlp8KTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743862;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=vv1X2jpgaRxuf8hsZeLNNLdtpg2cimVpZFyEKq06dyY=;
	b=R/cEL5PShdCFLeAqgvLNDvcz1GiMs16FB3KRagtxkIA1hSAyy/m/4a47OBjCJqhOLykV
	 OfgQzBBccjNnBpNXOQeTIJ2EUdcWmqDh4MrRorGV9hRKbYlSfI1PTBbmN3E+uZgSNI8TA
	 m8I8VFdmSBJlJYBj+dwDnVDH8fjyzIAOPZa4zPwC9WlK2gNann02L6pyexOrtuM/J3jNN
	 ciFBMNXzXBL4gLJtJx6g/xJ/vCfcw9+BhR9RJh9uWKI1yGwQxr1CydLetSqXTv9eyhG9J
	 cqBcddZvKtrHUxbmKTqhUsAhoCLzGoJQN0Tf4OjVWVKvuX5KWaWJzUyYJDfdxZw74iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYyZrxYR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890CE606A31D;
	Tue,  8 Dec 2026 15:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XYyZrxYR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796743862;
	b=I1ygnJh5tDkOY/tfhzAxbi0aTrAJ0ROpIT+81fDUIHv74hJk4OlhLjMnaa0URHclf7bU
	 wxU/ypIwLo9t024DIpj3RDdxyG7YzcOZkorZHB1S4QjFwCaDhSRl7tUUpPmBmiatBbVn3
	 e8Pt9FKBsrmOBGOVZ1ORLnToVlljvQ6aqBZ1tihJosvhuVSt7BTyW0jRWiwmiQlEe1u4W
	 pu23Q2MpdQciM9reTe8xjm78KfE8j86aUMMCJksQVA886sTb1Sc/30ExGtJxOmm3BQLuT
	 5d3CTpwVZ4O7KNiJvVPuh9CzbDK0Ye03u5Lq1bd2hutMH+fDMVwrUTwt086jfFQoZfQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796743862;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=vv1X2jpgaRxuf8hsZeLNNLdtpg2cimVpZFyEKq06dyY=;
	b=lu0ddhZUY0pgyoX3pqYz8VBqTTxz4TylURzihZm9LuEBC6rKIHnhbQQk42ukQLZvqAVr
	 YrTcnubrhekterHe/Xa0G6Dex8NOeAuW1cRynG9zwLamWBy9UQecPrPHPyXnFVmwQYzUs
	 Dx77BXME/D3IiXyq8zxSpV7em+8ECvlMy8SapwkRykwpfNgnvE6BRSCdb78ESAW0xdyIl
	 UXPmf0uzm+R5imVZsZPq8iTcMGM167BaqkrXheVFfsi6zAYbEwcx8Q7Iv94yWHfXW3Bc8
	 /ZFfS8yyweqr0+5xVM7+ttfmYiFKPn6mgvCbX5G+AKlcf9FMy8Y0lChTawLGaHTOrjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A3A171F0092B;
	Tue,  8 Dec 2026 15:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743862;
	bh=vv1X2jpgaRxuf8hsZeLNNLdtpg2cimVpZFyEKq06dyY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XYyZrxYRP9b79XdzhBXy//YlubeA0J+vaEKNI6UcFFUKAJ+ka0hHLc5wPV71io4VR
	 GmEon1m73w/s9yV60L4Z3ABwSct2RVJKwQE1DDGDQ7X+ecWmzsdvgNSqjNiDtD+09H
	 JkWP47j7nB4I5c6fvXjTGgFjoFI9sNqulXIbGykko6lKpIinvHb5qNDiLoFMBkKLrm
	 yptGBVlsIwmQErGxws0fNmYuxbm/sa3Ydeng4DDXaidFNtS38dpS5sVZ+aOabYeWQH
	 2x2BdcJhbMco2rsHT8mZ7wWTn/BqCl9WH6ANhEtCrw0X9IqAA6ovtRAiji75Xg24zE
	 jxG0k+jSvIsMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1ADF6513A4;
	Tue,  8 Dec 2026 15:31:01 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH net 0/2] net: ethernet: mtk_eth_soc: fix PDMA transmit DMA
 bookkeeping
Date: Tue, 08 Dec 2026 15:30:33 +0000
Message-Id: <20261208-mt7620-pdma-net-20261208-v1-0-870182e54926@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2MwQ7CIBBEf6XZsxuBxmL9FeNhoavFpNgAmiZN/
 12g0ePMvHkrRA6OI1yaFQJ/XHQvn4M8NGBH8g9GN+QMSqhOKnHGKelOCZyHidBzwv+gJUnqzan
 tjYZ8nwPf3VLVV8gk3PYyvs2TbSrSghmKjCaQt2Opdv2x6uv088O2fQHRnzGArQAAAA==
X-Change-ID: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stefan Roese <sr@denx.de>, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796743860; l=1333;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=UhbLsEaQUHVQmWrYMiilQG6j9zMkbW0M91md2AIbTwk=;
 b=dL1ZZBX0Gfc3jPMJT3QaJ8VZZoyedCSbYLjX+ZCHLkbGS0XE4FFxwInWG3dE3oSkfIJFXn28I
 Nur+dgOGpQXBL8BYTZUnBfhqqdSDig5XkASQLnGlEz0x2y0dsdQT5kP
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

PDMA packs two buffers in one TX descriptor. Keep the skb until its
last descriptor completes, match each DMA mapping with its unmap call,
and clear the saved lengths so ring teardown skips completed mappings.
The first patch also corrects the shared mapping-error unwind, which is
used by QDMA as well.

These issues were identified by code inspection while developing the
MT7620 port. With these two patches applied to net at 06fe740f7bec,
mtk_eth_soc.o builds with W=1 and KCFLAGS=-Werror on little-endian MIPS
and arm64. The standalone pair has not been run on hardware. Earlier
WE826 tests covered a larger MT7620 integration tree, including active
teardown with DMA API debugging. No MT7628 or QDMA hardware reproduction
or DMA mapping failure injection is claimed here.

Codex assisted with analysis, preparation and validation.

---
Gleb Pesin (2):
      net: ethernet: mtk_eth_soc: fix PDMA TX buffer ownership
      net: ethernet: mtk_eth_soc: do not unmap completed PDMA TX buffers twice

 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 32 ++++++++++++++++++++++-------
 1 file changed, 25 insertions(+), 7 deletions(-)
---
base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
change-id: 20261208-mt7620-pdma-net-20261208-71a1a9b539b7

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


