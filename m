Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796393048;
	b=xOWMtP7nvemjeUTcftBdolix0cjqTgA29nXPLCjIvYqCgVlYDzyhi8rsnYRkuSquyYwe
	 e6LaFQf72aO3e6yBXcWMhY0hXFbuYkfVF6GswDf1osLIPd+NMEV/pJcAQvThj6x9EogdJ
	 /0/xmMxS7N6GvSxhje1RCz/PfvXrSao7epTLYgBWGcm6YG43xe67Re9mfrsx322B8KfrO
	 cpRFqEGszXW7m1tQsUFfRTmTbb03Cxc2ZwUKDxaUMzcbn66trgtx93PY0R4ssDjnlJJav
	 /T8ThX+lNA3e1AuDXHOysz+f57UkIh2akOnQVJzGmKzozBtBIIf/zvbz3lz0Wb4oHEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393048;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=RrZ5AdAr0Gn0av+kGBO4miXW5WnoKteMZK5ER669NjqptOuNKu04X7sBzymfH+UwYv1J
	 UN7bkgOP0eOa4WdVC3dShnqO/MNTo3p67noDAivWZfPEAxSNA2RsfjEXtzIgLcaLvoFvu
	 aRAq/W2DA5WC3bBTCdacfyI8DT7GPTOxk3kdjOGaDQnK1JmCvSb4gVSBERoiZzHhUgWjS
	 SoIu7F6RgVUQEwWkolAbxsZ7MfXN4lTowOUmN/ZQ+nhESAp3kllunpZ/+qOG1QJuUzKrI
	 9h0kFKIpEJN7BDzBHhHMPWSLIlPclzy328IdtYPJp+xW4qeFV2VxsZV8Do1fygqqD/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4OmEznI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21246606A695;
	Fri,  4 Dec 2026 14:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H4OmEznI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796393047;
	b=RMoE0If/NPqApAUJK98Bj5OsP7x5T9iSxRvTBgcGLnWHL2HXgHy94dp04sGdyjOcuf/I
	 lPczPsDfvm7VIZ6hbuMokZHbBBoLmKWicvfYLepXsWCZMbpdlnfsMaA3CMcgU7FjNg3Zw
	 tXNBAqIsjReLMOqP2jxVtvdInFvOIBi1U6yKR28+q3lxswp8n3iiCxdr1z7QWgeq870v8
	 7P2yKqcjShclhI8ijwiAJUIHQ/QTCaxIJUgt6RzwHM7BOnrX8wKGVxi+GrDoqACLTNAkB
	 4cVk4/dkT0IT8o1pWWzR3W1WYmHFecO7TwkCUoUXh0LAWFAAOTAd/AXS0AXjBSuLl5w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796393047;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=HJIF42ZrtA8RvJqztOfdUY/id/0GGHnu6DAMr1myps0bG0xDwWb49NnFtGxa2CHJoaHC
	 KdREZNMTqzBG6VwJV4DqV1o9bcaPbXfyK81IRqbcRgN5TvbxF5Bfzawg+bgmmounubsRL
	 hmf48Cp3OolTXQrNYn/JCuyxEkr1HFrbSAit5ev2muy8y53l++b7yCFTeuvolJDmRTozq
	 uE5XdKsei2CheZpina+zL5LT14Dk4puT8hKeRMiDA3CgGy9ZrOvaFwbRtxYEzJxCDfaj3
	 7TW8mRv9MCZJu1pjzawr25LIEFX87uAtBKrR9wZRKOFSYhE2QMWpqnmfjFRT6f0ctLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5E3871F00934;
	Fri,  4 Dec 2026 14:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393047;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H4OmEznIxugMJFGn7FU1vCa3BLWl1Ld6nRfAglbCUXf6GjYCKtMXHonP00SGi+j0O
	 h9wbteyOpf58zkoVrG6z2c7tyYFPZN3IvoQocxIWWTjM76RXTMI8/pikCBwcH3e0+O
	 7c03yXWLtwfxUazR1yuE0YUDr2YgsiJm73Ebn0e3ZQEhPCvuCk44DiWigf0/TuJrU0
	 obQXTyq//nfuwAgYPaoa/71IGSVkVrQo84CrDr3nNi3/xDJxWB3ffCRxKCzOPjSClU
	 AXjugP7TNtmnAZBw4JUyPuXHdiUOpdPFKy3mSLpzQuDAYt8gn+KxVTfoAMyWk4LhJd
	 YPp9pYAz9DZJA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DEF694DB27;
	Fri,  4 Dec 2026 14:03:53 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 17:03:53 +0300
Subject: [PATCH v8 1/4] mtd: rawnand: Honor controller raw page callbacks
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
Message-Id: <20261204-b4-cs7542-nand-v8-1-bb068644f71f@gmail.com>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
In-Reply-To: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796393032; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=43vdBxwWkot058vyWhNXU9mdvHySBjUfxefl5td0MW1wnNvHHmB5HW0i3NGFSwCHtQmQ4DZ8y
 RoZyOBmBS0zARmOjEWb3XTxX5DUOeOCYgq5F2qRJZSLOJPg8+twNvVj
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


