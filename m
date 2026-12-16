Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797434755;
	b=Ffjh4AVu0M0znn5mYz1MG7/tdJLOlYA1xszxeYsQyBVICr5RdL1qXH3DIwNEpqEqsfdB
	 hJX/QL0KWpBOaWvn5fjXyCymx5rd486ULkHRzhl10KTLqqhZIKq59w4AedFzx497V8jxa
	 zFUj2cThtXce7smxrRJXbyFyTVyfdwW14FhCxPXYviUrBR4THxWUqP6+o08f3nQIJWcpl
	 j97wLznvhF6ZBTmkNPDs0+l4Aj5rDAQFekjGgQnqRUmm9cF8r+4jWtjKqPL/eayv0vZb/
	 vh4/hbiXZWds8cj0FvwstttUSE03/eIFUa+NkaE3cm/uP0F4sRGl5k+QCIQLmFe0HSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434755;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z8oYpbmD4njJpEv5Et2mnf2Mu30nODN/yikAlg+3Qc4=;
	b=G1UxTsdqwTybgCsPsxJEN+eXqqwrdyAM5X8bmPe2uyEUizMgFpNTOKg4eFeH+8PTI22h
	 Bp2JqVbRp/D1vOO5ZhdKu/2Cx0jgIHlKzcmHYuH/KgjS6c+s/TZqI6N7QtEV5VjrdaiQe
	 rMzkfYOYW5mVUhhqQu2NOhShAwc7+gyKkXhq7cMZqoZ6MzX9F1jJXMq5OWnUiDbYsTDyK
	 RWzekXxvkMphEYDBKK4TgahCuZhnPzpKdwCbgTH5Elvn0D6EuTIECoxnU/AaSTh37qjDd
	 Tht3y5cnWDHdu6ts9hKm7Z9YYym+KVJAIhRekU7Oyu/fQRBZwBOSifldTK4mZCb37ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a/D8+KIM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E786606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a/D8+KIM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797434755;
	b=DDyxCMMCcbGVRPvq8bHY1XYhxw8tb8PfR15hr5ebzupRg7VgsjOtJJ7tn75XJgVLjBY9
	 CmFqYXqJGadTKxEZBwUVEQAbf7uE4KT+xFc7x+1Kfdkni0oi4oSXDocSh2GM5984XJz4S
	 kQJ5XDkB4EWM6XPsRtSPpP2kGPwA92+qVXokfYa7aj4Nsia/gqza99XxnyPEoIQCjzqte
	 be068Ip+nc79sGYZiUrnBYLyyJRQBvVnqWoNGcz2KLMr8kf3/EqOze8wiHLSAuj9cSMKl
	 vCpZj0bynaxxPS3WA80esWgr1npl5h5h647OQhaGU3iEKhrleb7b1d9LkoZTSTROAUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797434755;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z8oYpbmD4njJpEv5Et2mnf2Mu30nODN/yikAlg+3Qc4=;
	b=Lb675cWAdW4+0oqf3hDT0NEUZMB0uz/lWxmdSviJ7Av576JlFAb1GiTK+eSbB9/NLGq9
	 +FPABKIjJBIFxm6Y1h0ENUup7fu+HOqGQA40/kKq/pd4/W68od+0U3HonfeRJlpcrKtbF
	 S4TL0W1Ra0w+aYQ4kw5lAp27dCxrr6+4JnjMzgQVDBHfqbOQiXMNlt2mN9SqjkVjdNzBh
	 ny8uBVG5aBYzczmSEAFeZwaBt6trN7YW0kmbbQN1weEHsMPP7hfih8zGjpQhz3fYjMrGv
	 v3eLLpiruVyn7pB0S1rTRw1QMsFXSP8I3NdbhXRIveRmoyXT1V3q6oloqEjKyKKFgBw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EAF3A1F01562;
	Wed, 16 Dec 2026 15:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434755;
	bh=z8oYpbmD4njJpEv5Et2mnf2Mu30nODN/yikAlg+3Qc4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=a/D8+KIMSkMXs2wKglqDsOcHLn+z84iXsPUZaj70jQN+CsiAMAsYLb8mcxrQUchig
	 mk2eVzwTWYZ8SD6CCyzm6WMXCINNDn+iN+p3kFbPBc13Y6dbcJj39KtqbrE52OSK0r
	 rJf9Q6kkaKX7JJ10vSwkI2BWds/A92YPNeQyTDR75BubiBZlCxl07MBs1sIO0wq5Zb
	 LwYzMIY6guR8W8MaNJgB0625+YJzWNDoGzhC16puOMiVO0iwfc/ikOo+oAgCd4uJCn
	 Xei3Pp4JNao95HX9ehVvbcmdIu9ZAyrjG4muqDKlpBqOMwtPEiF1M3rm5koaEiMixi
	 FqgxyhURTNkcA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B37554795;
	Wed, 16 Dec 2026 15:25:54 +0000 (UTC)
From: Alan Yeh via B4 Relay <devnull+me.haeimalan.com@kernel.org>
Date: Wed, 16 Dec 2026 23:25:52 +0800
Subject: [PATCH v2] mtd: spinand: foresee: add support for F35UQA512M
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
Message-Id: <20261216-f35uqa512m-v2-1-66eb4f44d35a@haeimalan.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/22NQQ6CQAxFr0K6dgytGYmuvIdhUUqRGgGdAaIh3
 F3ArcuXvP/+BFGDaYRzMkHQ0aJ17QK0S0Bqbm/qrFwYKKUjEnpXHfzwYo/UuIIoFaYsxSqDZfA
 MWtl7i13zH8ehuKv0a2E1aot9Fz7b24ir9zc8okPnS8kYRU6C/lKzWsMPbvfSNZDP8/wFe2DQY
 roAAAA=
X-Change-ID: 20261215-f35uqa512m-b220ca2701f7
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Alan Yeh <me@haeimalan.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2069; i=me@haeimalan.com;
 s=default; h=from:subject:message-id;
 bh=0Z0OdDtaWh6kBmUColYF396MrEI31hVW5v/61v6dw4Q=;
 b=owGbwMvMwCX2VAkCGE+rJTFkK61tNJ13O3prGNu3WukM3bBj3tazXX8suTG/8HPPcYFO+ZmCp
 zomsjCIcTFYiimyeEm+CL78/+d+Ts+pr2HmsDKBDJEWaWAAAhYGvtzEvFIjHSM9U21DPUMjHQMd
 YwYuTgGYar1Whn/6TBqc6Qet7a4m/GCKrX9T/ejmPSntJ0nqJva8Sx3/9Oow/A8Me/W0gn96gVT
 hm/sbeU/E3k6xm1513fxBQYzuUZX5fXwA
X-Developer-Key: i=me@haeimalan.com; a=openpgp;
 fpr=4A19E853D3FFF9BF094995EBE522222222222222
X-Endpoint-Received: by B4 Relay for me@haeimalan.com/default with
 auth_id=1883
X-Original-From: Alan Yeh <me@haeimalan.com>
Reply-To: me@haeimalan.com
Content-Transfer-Encoding: 8bit

From: Alan Yeh <me@haeimalan.com>

Add the FORESEE F35UQA512M, a 512 Mbit 1.8 V SPI NAND used in the Xiaomi
AX3000E router. It is a smaller F35SQA001G: 2048 + 64 byte pages, 64
pages per block, 512 blocks of which at most 10 are bad, and 1-bit
on-die ECC per sector with the same status bits and spare layout. It
supports the same x1, x2 and x4 cache read and program load commands.

The entry and this description were drafted with an AI coding assistant
(Claude). The values were checked against the datasheet, and the ID
against the chip on the board.

Link: https://www.lcsc.com/datasheet/C5126825.pdf
Signed-off-by: Alan Yeh <me@haeimalan.com>
---
Changes in v2:
- Use my real name for authorship and Signed-off-by, as requested by
  Miquèl. No code changes.
- Link to v1: https://lore.kernel.org/r/20261215-f35uqa512m-v1-1-5dc7a1cc9c15@haeimalan.com
---
 drivers/mtd/nand/spi/foresee.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/mtd/nand/spi/foresee.c b/drivers/mtd/nand/spi/foresee.c
index c12591395..a342f2d37 100644
--- a/drivers/mtd/nand/spi/foresee.c
+++ b/drivers/mtd/nand/spi/foresee.c
@@ -123,6 +123,16 @@ static const struct spinand_info foresee_spinand_table[] = {
 		     SPINAND_HAS_QE_BIT,
 		     SPINAND_ECCINFO(&f35sqa002g_ooblayout,
 				     f35sqa002g_ecc_get_status)),
+	SPINAND_INFO("F35UQA512M",
+		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x60, 0x60),
+		     NAND_MEMORG(1, 2048, 64, 64, 512, 10, 1, 1, 1),
+		     NAND_ECCREQ(1, 512),
+		     SPINAND_INFO_OP_VARIANTS(&read_cache_variants,
+					      &write_cache_variants,
+					      &update_cache_variants),
+		     SPINAND_HAS_QE_BIT,
+		     SPINAND_ECCINFO(&f35sqa002g_ooblayout,
+				     f35sqa002g_ecc_get_status)),
 	SPINAND_INFO("F35SQB002G",
 		     SPINAND_ID(SPINAND_READID_METHOD_OPCODE_DUMMY, 0x52, 0x52),
 		     NAND_MEMORG(1, 2048, 128, 64, 2048, 40, 1, 1, 1),

---
base-commit: 91d67e9cb907c85ad19e23bbb5657f467833c532
change-id: 20261215-f35uqa512m-b220ca2701f7

Best regards,
--  
Alan Yeh <me@haeimalan.com>


