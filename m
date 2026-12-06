Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796567251;
	b=2jfhr67fXXvboxWqpsbPmQWpzBXB3OLUFj1pp92ZR8PWdk94Dt8LSM32ZMZd0WTi1szO
	 ATrPiBUl38iInMEajNqkUApb5Bh4ospKSXrkYvzabOtR/gTESLc2bjw8ZO3VfiFn21HiK
	 Fszom0gPgrWuzIKXntXcZuHUJ7eKQoRmrQqH+jSk2bnv0ZS5++NRwB7jH5TPSow104AMg
	 oN+SGw6u7mZRH3XQWP4yQhgmonNMU+IfLFftX699r1K4AjJ/SL9zrfLLM999VBvAq0Vmt
	 mSywXjXKz2MOe3qQ58+en72ZyFYPaMzKoR1EDul5XBfY1AoCI7ycBkGGGR5/KcrddPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796567251;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=n1avZpb9DIui09DVFnn2CYWSSWMbmmuguCWBIWxATkIRhFqe9rd/WKLTI9JNzuyoDFzX
	 3YTjxRcFLVQYQtUsINunRR9hPEjaHh9fVP+Mj0VvxiV698UxNBgVjoJKaBl78+VcMXa1n
	 8Wpj3AuliRmP5eixJzF/B12VpSh31Kdy/KatymjJiMF4agcB/k2pKcZL49p9JDFT6eVac
	 Ffe1oxtJLBPdRkWfeMZoBt9af5bsqXNvWa0dTjILOYYlPGW6tAGxlLh2OKRTGS2Mo7Ha3
	 U0rU1c8rwtDyOthTMh+kpKGQ3eoDYPSL/KGiO2hu0wO3US92KMFdNrtyJqSw9cmdazg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdYUj5M0;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADCB606A31F;
	Sun,  6 Dec 2026 14:27:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdYUj5M0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796567251;
	b=u2OIOpmi36ATb6fhyscIbpfiXPrKnmidyC60lfOCCrzbjLLHxbyvBcInXM6jvhvxtmHi
	 Dz5+M7TGf0frAgfOwC9e/zDRwWZFdxgXxl9vBlEaSSESNqB2uwKkeDmQ8gcTMQ9/i9fXC
	 hhf0z4qGGlb4GZBekQlaq/T0W4NRwxZB/Yo93ANqoOEFNH5P0FuMcMBykk0wZyyq6dch4
	 70nGAGKphDSjSqvkU3+UIeAxVuprnxaqZB2Ofq87q24k3nGYU0aA4zWiQRRhIsHQJ1cfy
	 ToZYV/ozxtUQSf4TQ6HWqMdy+LGmXbCNM8pM0lllIeYM8708F9dDZdOFjLSqZmaDO1A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796567251;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=Tl+rqAum21BWxR6qHsxKzdlU8rFXQW9IxqXz7zS7cxjKYpTE9LnPdUqCOAXlfrUgBuMs
	 pQ6sHbXktG1UqeHyKKDQTe+4soggSSpYbTUAzBJVkC0o5tW0sCl4QRpZrBGgSxDylVAWg
	 WHky9VaIdyhOzNJgn2ASNk4MPnq/SBjOTfwoTMhqJ+Xa6kr20S/l+OaFzpqb13TfuFw4h
	 jF/Ku9WhZLZy5teVEkF2jw2hvZma8+LEBOF1JFUHSCKOETRSbsz6KzRvVJP0uoSZMh0nE
	 rYZQrKZl95Z0SEQ0+3MSsbdalzRaUXSKt712rO78VL1nS3nxVcRMIc8SNri5c2wmusg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8C851F0093B;
	Sun,  6 Dec 2026 14:27:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796567251;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BdYUj5M0v/DtCzfEWEowuVUUvSUvA06T/iUZJz6uasIHgv9lKMm4y05rw7gfbEpDr
	 jFGT+cTXbGSMjPpoLOaxTwd7Yzr5KIs25QTC7Jll51cEjHSAHmZdNQldwMf9y3jfKH
	 rZlW9vfY7jIT60nDzEUkBO6R8nCqU2pPa7cVsqtSYqwsoZopaEbfz7SafCeLKxFTrS
	 HhjjrqdlaP1dAg2bMDJ2X2Cbu0xlzfcl9OE+LEg6ZNgCBr0NuB41eDOZKyKQz2/Hcd
	 CGnT5oAPeIFBh/z6fyMWJmy45TRjmxQ2l3hOgASvDfkO78E5m0JyMpR/REBwNBSQV5
	 KMoNFjq+Taw0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 69A235077C;
	Sun,  6 Dec 2026 14:27:30 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 17:27:21 +0300
Subject: [PATCH v9 1/4] mtd: rawnand: Honor controller raw page callbacks
 in ECC_NONE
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
Message-Id: <20261206-b4-cs7542-nand-v9-1-b79bd1478bec@gmail.com>
References: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
In-Reply-To: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796567247; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=dtCVIHinGzUkSiHYuJwOmJIrA6oFm7B3gQ1iXE+enVqDYW5Dhu5pH0c/6gD2Lnc55DFcMwPBy
 zpXLWTuDHQNCDSk1Ay8YkE2ujZcNAEjFvhRWyP84KxWOZ+wL3W17sGW
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

The ECC_NONE path installs the generic raw page helpers unconditionally.
These helpers split main and OOB accesses and split the program
transaction. Controllers which require a single transaction provide
monolithic raw callbacks, but the ECC_NONE path discards them.

Keep the controller callbacks when supplied and install the normal
generic fallbacks otherwise. Use those same raw callbacks for page I/O
when ECC is disabled. Preserve the existing OOB helpers and geometry.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index fe8c6dcc9..200d507b6 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -6301,11 +6301,13 @@ static int nand_scan_tail(struct nand_chip *chip)
 
 	case NAND_ECC_ENGINE_TYPE_NONE:
 		pr_warn("NAND_ECC_ENGINE_TYPE_NONE selected by board driver. This is not recommended!\n");
-		ecc->read_page = nand_read_page_raw;
-		ecc->write_page = nand_write_page_raw;
+		if (!ecc->read_page_raw)
+			ecc->read_page_raw = nand_read_page_raw;
+		if (!ecc->write_page_raw)
+			ecc->write_page_raw = nand_write_page_raw;
+		ecc->read_page = ecc->read_page_raw;
+		ecc->write_page = ecc->write_page_raw;
 		ecc->read_oob = nand_read_oob_std;
-		ecc->read_page_raw = nand_read_page_raw;
-		ecc->write_page_raw = nand_write_page_raw;
 		ecc->write_oob = nand_write_oob_std;
 		ecc->size = mtd->writesize;
 		ecc->bytes = 0;

-- 
2.53.0


