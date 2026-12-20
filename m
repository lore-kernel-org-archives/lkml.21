Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797782586;
	b=qHMSicDYeYiSjH9gEgxbCwUvOPr0qhBlBKuWEfiXNWleb/lAz76HQc9k2L3fVwkcrMgx
	 Dcds1pyAzaxdzhPdfQjj3aColzew12Zrh3DkCOiqeWqnqSgroAb/NI8rrVgxVD405zJhW
	 jhpqQQZzKc11zIkys/F2g82jV+Aif4A59FWuBJs7cMEmpvg2M2/x3mWRMPKVZINN6vCyf
	 r4dutlAQgDz5Ee05fBRMZnIGglU6PSnwNM/6NCBhUGp9Aplc0w2yIN5XdQ93e/mDtngfR
	 qtBSRzRsCXqLfbJn5UbdJo95IFpBqazuWJ50IsEK3qWBpTHN5KTQGRBgznhqw0+hlfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782586;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0YMWnfuGssHLuC81ItSk8y3FQqNxd8zv3x3WmL31mlc=;
	b=wGZNMhN5bX370ePpARhbvEev5gTH9NWuI6u68kEj60OTfpgf6s2A03hxe93hqErX8S/F
	 jp0u4ngHmtX2VrrgvLzw/MD0B4L49o7GKHGc2VThuV1DXHMpYO+43FfrgArN+5bryKCuK
	 RM54g53u30kY4lOD1T4T8d5451pvutK5ytRwtKthJUEcjx+uR8IjZ8HjN6Hen/UJuOWUF
	 Jod2Mzd+ks5xRkbzppgDwzfgx8CpsUIKeS2W4fUFYWBbWuEoju7FMYy6fcJroZ5vaqEJ9
	 cPPFs3nrSaMZDcVO1U0hmu8erVWCJVzMRhT/c2khKQfq0XvipPShfdAnXZ3uJMjxmUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlINDPS6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D48606A31A;
	Sun, 20 Dec 2026 16:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nlINDPS6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797782586;
	b=nQtTQmE+79L547JxC3BTGqC+aSovfHyYsiWUwB3AZ1tUbsOQgt63UdQxUWd9dr7J1Zpc
	 iFHH83FqqU5RCSsrTC9Z+3jiqyih02GZ0/8EesP9YU1q3gGP6NbWp4cqcpVEYtE2fB/z6
	 PoYSXIDXDOaHvDbcq3xwAwuAPUsPPkyZZt9qVwo3Ow5a0ru7hEAZa+GPfZFxT8dUDP7Kx
	 7PxF5eeXa9HEP5ss9MsnEC/u8rsX0/5Vw+ModLLIE16hui2XJCDzNuwxZMT4xgIbtK37B
	 D9ZyleYK4IMA8D65ysJeKN4D6xmYl/P9AlFDniIF/CJGjs7DvOt2Gq0e8PDuTZNGB9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797782586;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0YMWnfuGssHLuC81ItSk8y3FQqNxd8zv3x3WmL31mlc=;
	b=rUl4MdB+NrBFmGrY11WqtFuCv54LpF7hgQcU6v1kUf4O71yGa/fPuMwSiugUArjfFwob
	 GjAJxFBxezBUZcOl6vhnCnZTgx55GwjjLHajAvdlPVeaWShEwEuFklpxXkKMv5UmX3szE
	 M0QQ96v4SgcQa6hyiS6AVtJPCsZr5YCg9YnTMvSHPP0HWqHLMRR2ql+9/P4cTyOv0K3lJ
	 wcyW2OSC04HZhZDNYRPAZtHisGHPicJvfs6dyt6scrykpF2AD7zsVMQfxsmllmO5nTVjY
	 hqWSHt2MvLmV3BFEXSIAF1c3bVImkWbYlQZcMsMo+ide1Qc+6NdHjBS+OmDamF9ftHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AA7D21F000D9;
	Sun, 20 Dec 2026 16:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782586;
	bh=0YMWnfuGssHLuC81ItSk8y3FQqNxd8zv3x3WmL31mlc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=nlINDPS62dcW006gdhrI62rSW+pjW2BCFzaAmtnVEoDbalMKmbPtsuW0A3hpnOmOw
	 gmjJNhX5v67imruIzXOdoGnW9Kw77uuQF4C7XU28b10Uy89ItUnodaiQIUgaXJNh9e
	 Eyxp5hCEgx5LYGyAEBebqocqXEW1Gyjz57ljebx97+eHlY1Bw4lU6LLfC4b/x2MdFe
	 +2ObCqwyRYrn97XxNLaobgwRnzJ4woCR4xWlEirxBMTW7e/Oi4e7D2f3xq4SJ/OEI8
	 4Sd2J2mhakXbew1dWT8c65rvlwojlkBOrxeKw/Ie5KzayL0lQ/rLwnH1QSMTMklfeo
	 cLl7vIcT6FZfQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0F6B255D4B;
	Sun, 20 Dec 2026 16:03:05 +0000 (UTC)
From: Brien Oberstein via B4 Relay <devnull+coderbri.gmail.com@kernel.org>
Subject: [PATCH net-next 0/2] net: ethernet: mtk_eth_soc: flush the PPE
 cache as MediaTek's driver does
Date: Sun, 20 Dec 2026 11:03:04 -0500
Message-Id: <20261220-mtk-ppe-cache-flush-v1-0-a5451d7e5269@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQrCMBBG4auUWTvgzKJQryIuQvLHDNUYkiiF0
 rs3uPwW7+3UUA2NbtNOFT9r9skDcpnIJ5efYAvDpFedRUX43VcuBeydT+D4+rbECItGCU40zjT
 KUhFt+1/vlNE5Y+v0OI4T+QKLwm8AAAA=
X-Change-ID: 20261211-mtk-ppe-cache-flush-ed92f1da12f6
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Brien Oberstein <coderbri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797782584; l=1684;
 i=coderbri@gmail.com; h=from:subject:message-id;
 bh=aUDCDBpKzxfo3baO1VU75UgaBPn0KivPiNJuAKKLKLQ=;
 b=7Eb/pJL0Bq0eb5nw9rFR8V/GhS1xFGDzMa6wSz+aDAWaaR1SZkjZRbqem0SxUDUo/Mi7MHABC
 YXDfCSCETlGC2pYvvzZf5AfQCilyBCvHXEmy+lGkyd7eNMcpWVVJ4sb
X-Developer-Key: i=coderbri@gmail.com; a=ed25519;
 pk=21O24+mkya41Nqc3fL/I1otkl/+rxkd8PN7Bikxqfh0=
X-Endpoint-Received: by B4 Relay for coderbri@gmail.com/default with
 auth_id=1844
X-Original-From: Brien Oberstein <coderbri@gmail.com>
Reply-To: coderbri@gmail.com

Two changes to when and how mtk_eth_soc flushes the PPE's entry cache,
both bringing it in line with MediaTek's own SDK driver. With flows
binding at a high rate, the current flushing makes the PPE relearn
long-lived bound flows: it starts one over as a new unbound entry and
sends its packets to the CPU until it binds again.

Patch 1 stops flushing after binding an entry. Only an unbound slot is
ever bound, so the cache holds no bound copy to drop.

Patch 2 makes the flushes that remain, after an entry is invalidated,
clear the cache only while the PPE is idle, and lock the cache's
reserved line again afterwards, which needs the cache enabled after
the PPE.

On MT7986 the two together ended the relearns in a test that provoked
them; which of the two does it was not separated. Each patch says how
it was tested. Both were found by an AI coding assistant (Claude)
comparing this driver with MediaTek's SDK driver, and the patches and
their messages were written with it.

Patch 1 relies on commit 6ed628e598a2 ("net: ethernet: mtk_eth_soc: set
MIB counting before a PPE entry binds").

---
Brien Oberstein (2):
      net: ethernet: mtk_eth_soc: do not flush the PPE cache after binding an entry
      net: ethernet: mtk_eth_soc: clear the PPE cache only while the PPE is idle

 drivers/net/ethernet/mediatek/mtk_ppe.c      | 85 +++++++++++++++++++++++++++-
 drivers/net/ethernet/mediatek/mtk_ppe_regs.h | 26 +++++++++
 2 files changed, 108 insertions(+), 3 deletions(-)
---
base-commit: 08e870ac6066dad19bf644aba63d5c8660f02212
change-id: 20261211-mtk-ppe-cache-flush-ed92f1da12f6

Best regards,
-- 
Brien Oberstein <coderbri@gmail.com>


