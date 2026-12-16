Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440754;
	b=ouifvbmWdfBKitmFFFkaQgVlUV92aqZy9jjohOuj4CavHfP1zaJrdl+mjkBk05BOLNbB
	 hHFIaVGSm4LJf/ju2zoWZXZdoXK+WEZSn17swgdv8FPKG8XZuvWmRm+5smEWWCE9Gp7w5
	 zXs/AbnE/3pK7FcWjL0XLhhAIk8YXZ+sjUlPPtZ2IHtvX8AsegAnPUsmC7wsV/S3EnU6g
	 MIAJb/l1FYkoNCFWSxqob94nXiUPI+UMmcTBdaz9huwjtB3DXgXHfRzPxkLtgk9RjDmm8
	 jcz5vV9Z7NOMJb3ev94OQImSnixurfx+lyQK3I7HqpA+EssASivNxepej8C+s31Ctfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440754;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=X6xvcC60TqizNS4qMFJVMZMqRa5T5NWmpqjONmC6pIg=;
	b=JG1QK992ukjoIYoZb6PO9juEJOEQY+jegjr/kGZz6ZjdF5Gb5Cfz2x1BRtjIEG1D1uhF
	 hoJ4DoWWusAVPXMf1R25PD2wXYAQctuMnD6Twcvr8HT6srhaOrRW691qaxDtJpbWWgGqC
	 Vsj6P/bUKOkHdWjRX8ZoX/jUJNUV210GOMKRU670DkUhSTN4uNhRqhlK8b9D8lbbFZtUs
	 t2Et6yUKJ12i8age10nLGs0YA4y/D9LSwkP89N1oC3g7XOXuYXbP+Hfi2tGL9gq5y/Hu2
	 dVHNHwmaVoAym2u8jpAGmnXG6TwKflbtwjj5JYlbdPBzMSBTbx7Mj/GKjLtmQM9Hjxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k309S01d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F581606A31D;
	Wed, 16 Dec 2026 17:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k309S01d
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797440754;
	b=maPUacqqZ5OJz2amBtf9/jEnggM+qstzu9E/5liTq+qbrr2X49kauWRq6VJN9K9Zh1y1
	 EsM6hyKgy06xJQLtek22fQb/gAKpf6+/VCExJ1VuumVjXDFWPS87se676efjXNbST16YC
	 /JGQN4IajTKc374eB/DyuY52QRhM6jMu+4mRmKjdVekkGhDRhLdJM/cO1bSksUm7k8OYU
	 ShIRKd4H8juJa2gWOOsAA+QYcF0vrgnrfs1LL8G4Y18ens4/Y5SoqK5/sDC0J2kc3vQvM
	 NF2dIJQI78UqWr22Bl7ofJBcV1dCvDrbdvIZlljXqNJfouXyiNpE9KYr27U5xSiKoHA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797440754;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=X6xvcC60TqizNS4qMFJVMZMqRa5T5NWmpqjONmC6pIg=;
	b=KYgF6l2oe3WC8jAkJov1ZjOijGs6XnSjqU+5zJUM/ZC6MejjiASHe+P9Jvo7DtTQQgSL
	 yMIEDBPWV7GQmoOzwlENY9mI2g/asyi5wjuZ5SAmXzmNfCT2iEkAid0fQ9ZI1kl2nzgAP
	 X+0JBxYa/8ZfiyFC2SHhkAgfzx0cwVBx+lfPXEDe5tHTzwP+EiiKPkFAtsZHO9BH3xB58
	 8UVvq/IMySzIPJtpRkwznMhR2SLnukmfEzacjkJG3LPqERhh+T7kNEKgensX0UGkBakJo
	 SOyYaZ4C9xulDDHsyn72dY4vLWJ4Ymi8DQXuZF+3y6LPJLDppUQCF1hAUB3Ax8M+fhQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7192E1F01562;
	Wed, 16 Dec 2026 17:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440753;
	bh=X6xvcC60TqizNS4qMFJVMZMqRa5T5NWmpqjONmC6pIg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=k309S01de71Qkvc93QSFdEPP7X6KavjKlfc8TIYqrIabjgyf8judp0DT2qJ5TxMhN
	 YcAC6KGa8i7CoigiiEUbk0V2TwAtYcuhKycEMdvlxGUVZdOc/ecsvM99z9L84TsTdC
	 a0NVnohQvGEWe8wrWsZQcMfL7uQ5cH2XFf5jWcnXj3+XDi8GH2YwM+BmUdCgAyT8U0
	 boz7G0FuEuTXsNqdjlw2z7OvVWz0s3yMOaDY1sgpYXHAa5te1yoDs85IjxzHsoZmwG
	 GolKOYq8aNjW01qjg6TERsjPkFVWbWGFOz1gxVr7dJyHX3P03yU255dlY7EJp87yjC
	 3k7BATz6PjnDQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6A9C54825;
	Wed, 16 Dec 2026 17:05:52 +0000 (UTC)
From: Brien Oberstein via B4 Relay <devnull+coderbri.gmail.com@kernel.org>
Subject: [PATCH net-next v2 0/2] net: ethernet: mtk_eth_soc: fix the PPE's
 flow accounting setup
Date: Wed, 16 Dec 2026 12:05:52 -0500
Message-Id: <20261216-mtk-ppe-mib-counting-v2-0-9c013ce46845@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQqDMBBFryKz7pQkUpWueo/iQpOJDm0SSVKxi
 Hdv8ABdPh7//R0SRaYE92qHSCsnDr6AulSg58FPhGwKgxKqkUpKdPmFy0LoeEQdPj6zn/Cmu64
 21NrWNFCmSyTL25l9gqeMnrYMfTEzpxzi9/xb5en/p1eJAsmoUQjbWKvrx+QGfl91cNAfx/EDE
 1YB08IAAAA=
X-Change-ID: 20261211-mtk-ppe-mib-counting-5c883de7f7d6
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Brien Oberstein <coderbri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797440752; l=2088;
 i=coderbri@gmail.com; h=from:subject:message-id;
 bh=wqUtqkZN1TvqWFKZbCH4YQGhsN/ddk0RoDUq2iTfWcM=;
 b=Dj2ku4JuuDK33J+cv6uKVnW2irZ8eYdg1KVGIeagtoZuD90FPPLDSDYOMqHjnV8G+ujxOFdCe
 MIO0ykiXp+WAcXTRvTLEqX0K82KIAlQ4ruY9gbrF177dHxpahZEk3sT
X-Developer-Key: i=coderbri@gmail.com; a=ed25519;
 pk=21O24+mkya41Nqc3fL/I1otkl/+rxkd8PN7Bikxqfh0=
X-Endpoint-Received: by B4 Relay for coderbri@gmail.com/default with
 auth_id=1844
X-Original-From: Brien Oberstein <coderbri@gmail.com>
Reply-To: coderbri@gmail.com

Two fixes to how mtk_eth_soc sets up the PPE's per-flow counters (MIB),
both dating from the commit that added them, 3fbe4d8c0e53 ("net:
ethernet: mtk_eth_soc: ppe: add support for flow accounting").

Patch 1 turns on the MIB counter cache, which mtk_ppe_start() means to
enable but leaves off, and turns it off again in mtk_ppe_stop(). On
MT7986 that takes about 150 ns off each packet the PPE forwards.

Patch 2 sets an entry's MIB counting bit before the write that binds the
entry rather than after it, so no packet forwarded by a newly bound
entry goes uncounted. That race has not been seen.

Neither has a user-visible effect beyond patch 1's latency, hence
net-next. Both were found by an AI coding assistant (Claude) comparing
this driver with MediaTek's SDK driver, and the patches and their
messages were written with it. Each patch says how it was tested.

---
Changes in v2:
- Patch 2: set the counting bit in the entry before it is copied into
  the table, so ib2 is found from the new entry's packet type and not
  from the type of the slot's previous entry (Sashiko).
- Patch 1: turn the cache off in mtk_ppe_stop(), waiting for the
  write-back the hardware runs as it turns off, so no count is left in
  it across a stop or over a freed table (Sashiko). It is turned off
  before the PPE is disabled: the write-back finishes only while the PPE
  is enabled.
- Patch 1: drop the MT7629 paragraph. This driver sets up no PPE there,
  so the patch does not reach it (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261211-mtk-ppe-mib-counting-v1-0-ed2b00f6ffc3@gmail.com

---
Brien Oberstein (2):
      net: ethernet: mtk_eth_soc: enable the PPE MIB cache
      net: ethernet: mtk_eth_soc: set MIB counting before a PPE entry binds

 drivers/net/ethernet/mediatek/mtk_ppe.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)
---
base-commit: 1d68037c9a04535d3cd58aec346a2a9bdb680584
change-id: 20261211-mtk-ppe-mib-counting-5c883de7f7d6

Best regards,
-- 
Brien Oberstein <coderbri@gmail.com>


