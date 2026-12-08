Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796744784;
	b=VyqrRO8cg+eQeiAKrKUHMkB7gBRoiWXxiUwVJZwMMO76YmUa2ohG3qNEdXNdOAANNrRj
	 RdiGBz9OdrZC+SCDvVyEL5HUAusmcT6BhXM6asznwRNZqgnLwV7yB4U/wut6bDu5I1BZ/
	 KAwk+0KIoKyr4l6kPuSw+h0uotnDX+Oz7GYQXLOmPVjYLx/Odt1Rcdhn5uRLPYD5G9zQ+
	 CBONsag34FKTxobu8ci47kPmroTgVxthwkQOKAkFK0qVuUywnfElwgPADLsQk7RVu1Hxq
	 Er5tgSHgR8ji/Uo+K+0yYO9JbvgZLtX48CkmufyrIF+RYVvnIrWn60fkvfSPq9pQbVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744784;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=4f6BK+w6jT+Xs6MzYnFg2FWLIgPrvNwii7JwZ2Q0pCU=;
	b=k5V0R44a8R/3m2d+ufip2f47BqGSqPNh5aCkV3jVs4e9LAc8+3bYHgmWUUJC3zPu/LSy
	 hUGDtsEQmysM/NsVoVPj+4JepHMJra69H8A+eywOZ260icJLpKxh2dj/vtm0pDzqx0Jq6
	 2u82FaTF3YBmodSIx8auplGQ7s68iCv4bYZN78Srn/4eqctY1ZG50qMi/8z72FFB2qEec
	 1jhuFAGElKk/7ivt+S/tQ1n78mMgQploNgLrbarVN3pK87ivvSi6eozYVvkOIa/TMN9aQ
	 Q4RpAKLYKxb6V3YoxZ1BG4Tfsl0wYf5Lk4Mqc63Pzpd9cCxHHRpVSDtJOdf5nmWa7qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGFm6XLR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D39606A31D;
	Tue,  8 Dec 2026 15:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGFm6XLR
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796744784;
	b=i2Ii8Iln21FVBcwE+T7YuOmyIfuxl2wfu1SVU490mrbpj8N2+wa1DmDlDJwOuU0UDY9+
	 53S+EnoxQPUIXTT2Q2WuP+KEPC4X46tZhvaOpXcpjekOlz3URK/irNaWrRC9jwYviyIAB
	 dzAFnZG7HhDy9sTNsJnPgSpo7qINy2hMwDuhS7v6HYGoMPpV8E8SbRUucfXB2yagEMrr+
	 XZXbUlaSXekppcH8A+yL3A3c5f0gN81uDHkN/xfU7BU1/Rq64WVGP3HBBE00vgLR65bri
	 Nf7fRXYdUBmZFB7NAGSxnG0St5xziH9L8k4NcM/26X8a3jCRM4Du/Qmi+Xns+wQbMug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796744784;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=4f6BK+w6jT+Xs6MzYnFg2FWLIgPrvNwii7JwZ2Q0pCU=;
	b=denA3FYp/azUxQ59+B2G/bN5+K4ri32GvFbM1zLHlS1W/LU9VuKyeuNg2yxCFkOyr/VN
	 X6YrLj5mn99FzIOCsaSSAaU8RLby0J2l/vQjHvoz6e05xnY5k/uuG6iaae0U8Hhn8GUpZ
	 6MwRnQUw0YFD9k8JDJVVAgTbLwa9o1Cb+bdMT1emf9/YKt8S13udtv4rnmdUHKnBJPFPD
	 nSFgAf7qon/gdxca2DMC2enNcRew5WLtKTHHe9NEjAGvJrhSdJu8hYSRxlBr0LFamXtgM
	 tam9pzX7UzY7JmjEz39rLJSc2tSIqWMISQYseOU60YJXJKRsKs2xF095NmBThuQIyRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F174A1F0092B;
	Tue,  8 Dec 2026 15:46:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744784;
	bh=4f6BK+w6jT+Xs6MzYnFg2FWLIgPrvNwii7JwZ2Q0pCU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cGFm6XLR2vTig22LH2VBKOisOvugzfJHyeroep7j9J3gvdQhZYXN3YVgZLUv1kGn/
	 feosEiSqISfZ35wIzK63bXf0KhYdAtvYh/bOS5lMei+b6Jwqiu94MUrxNvMR59276H
	 AmZBlsT+G8n+s/Jqp2Q3pDwjwgYKy5Jc71tgvHw13f+ghGkJS/q1iwMaZHHT5QN7Xm
	 bAHKoYfLVKITQ02Rk0PhkY3FkNXolx+2Ks0Fr/YJWYj5FZIKUD7JwJdcUeYUlW9Zts
	 0q0KOsKYCdQAQ1+vhtuaNe7i0I4vh07Ayd0/pdvD/xNnKzFXZzw9USw2Iemrv/P2hG
	 Ripc8FBwKadyQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 71E5C513BF;
	Tue,  8 Dec 2026 15:46:23 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: [PATCH RFC net-next 0/3] net: ethernet: mtk_eth_soc: add support
 for the MT7620A/N frame engine
Date: Tue, 08 Dec 2026 15:46:06 +0000
Message-Id: <20261208-mt7620-ethernet-rfc-20261208-v1-0-44b4251d6e6d@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NSwrCMBRFt1Le2IdptB+dCi7AqThI4q2NYNQkS
 qF07yYWOrzfM1KAtwi0L0by+Npgny6JclWQ6ZW7ge01aZJC1qUULT9iU0vBiD28Q2TfGV7CVrW
 N2FTbGruK0sXLo7PD//5Mp+Mhe3nkMES6zIXw0XeYmCE51iqAtVfO9NmacesOnKoe77DAaJp+T
 QOdmb4AAAA=
X-Change-ID: 20261208-mt7620-ethernet-rfc-20261208-8a8703546e95
To: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>
Cc: devicetree@vger.kernel.org, Ho Jie Feng <hjf3108@gmail.com>, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796744782; l=2518;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=AJeuFupqG6ht/E3OKjDe/KP810IcY30Q+LKFZTOkhKo=;
 b=qQaRtua4vC17NALG2cptwoI19EuJ5vi2iX5Cm4FNKrf3YLTSE+I+9n/wHO+s4fEstYCHzvFAP
 Lx6esSv5qBpByxlO1QGxil7x15C9mCwhgMTxUXS0UDAMRSYtC8ODdqy
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com

The MT7620A and MT7620N use legacy PDMA descriptors and a single MAC
connected to the integrated switch. The switch owns the MDIO bus.
This series describes the frame engine in DT, adds support to
mtk_eth_soc and exposes the twelve clear-on-read CPU GDM1 counters
through ethtool. The driver enables RX checksum offload. TX checksum
and segmentation offloads depend on the silicon revision and are
deferred, along with switch tagging and PPE support.

Feedback on the fixed internal MAC link in the binding and the split
between software interface statistics and the CPU GDM1 counters would
help shape the next revision.

The series applies to the mt7620/fe-prereqs-20261208 branch at:

  https://github.com/dormancygrace/net-next.git

That branch starts at net-next 32f501970f1d. It includes Ho Jie Feng's
PDMA index reset and clock mask fixes (patches 1 and 7 of the RT3883
series [1]), the two PDMA TX fixes posted to net [2], and three local
changes for RX checksum toggling, probe cleanup and MAC removal. Alex
Guo has posted a fix for the overlapping probe cleanup path [3].
These prerequisites are available on the branch for testing.

The driver object builds on little-endian MIPS and arm64 with W=1 and
KCFLAGS=-Werror. The MediaTek Ethernet directory also builds with W=1
under x86 allmodconfig and allyesconfig. The Ethernet binding passes
dt_binding_check and validates the WE826-T2 DTB from the integration
tree. Previous traffic and interface lifecycle tests on a WE826-T2
used the full integration tree. Hardware testing of this standalone
revision is pending.

OpenAI Codex assisted with the driver changes, series preparation and
validation.

[1] https://patchwork.kernel.org/series/1233007/
[2] https://patchwork.kernel.org/series/1235858/
[3] https://patchwork.kernel.org/series/1234587/

---
Gleb Pesin (3):
      dt-bindings: net: mediatek,net: add the MT7620 frame engine
      net: ethernet: mtk_eth_soc: add the MT7620A/N frame engine
      net: ethernet: mtk_eth_soc: expose the MT7620 CPU GDM1 counters

 .../devicetree/bindings/net/mediatek,net.yaml      |  49 ++-
 drivers/net/ethernet/mediatek/mtk_eth_soc.c        | 346 ++++++++++++++++++++-
 drivers/net/ethernet/mediatek/mtk_eth_soc.h        |   8 +
 3 files changed, 384 insertions(+), 19 deletions(-)
---
base-commit: 16442823c8cff3db0768358c89d0f44bff5f2ea5
change-id: 20261208-mt7620-ethernet-rfc-20261208-8a8703546e95

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


