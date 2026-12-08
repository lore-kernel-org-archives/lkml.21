Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796733257;
	b=TXetX52bYnydqBiMNQO0MHu6CBegdCvKkf78zoK4uKfe58uMkPkBPDARH9ipFs8iWBiT
	 txSFdrp5p0VpHeW9WSNyWggl9ppYA/pTCfQFPNpLW0j8F6dAqUgM5b6Z4fKgnPqhO89AT
	 lWnoCvoCKAYC8kKEJcFHcxE1wu3yjc5f6EPtcCuFtNphd3WnwCJf09HUsBbM9vfUTCawW
	 hX7v3Z8+NgjJ5zd+k4Tmx4uXjjTIecMGdk9XXLaAcDqKVvwUKqoy6WN20sO4xXii0eotn
	 kh22VvAY/HcGdolwksUN2Of7RV8Z5yVxTbGbUGQmxnGiCyxG0FlNxhoPXXHAlZrQDtg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733257;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=i26pfYLltxgHFk6CRlXQiicr9o3qIPEGu7hbBvPW77l5fXxWmjMLuuY0EAgUazCugI/v
	 1sCNEno71gs6uLQxL7n9UdDmYF1VGHHbA5tqZ2A4F6g2IewgWZJYQ9SK3FLcYSA3D0l7J
	 fXodRgEhtuIOKY5FymBQNTLQtFzL8jT7kPO2w2ihzEcs15K4isTagSzFGGrmBj0h/nnxJ
	 1t59cND5Yh3pEdfnICXzpSwE1aLHfch1PCTaFYrBH3+hJLK0PkhTXdxI9w8cvTXe/joay
	 qBSLqqIiKzVpNbpbicqyxidY0jFNHjuZWhV07tLWTp5SrwB+u7YxVLRcRzcVTKnrd/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSvu9kvT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E312606A680;
	Tue,  8 Dec 2026 12:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jSvu9kvT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796733256;
	b=dcX7nLXVfxgyowrOQDxeyEklcGGWmNb4wCTBDtaC6evY1LkPPAfzqni8jSBAt/4hnmmA
	 RPCeu5U4rCMQBRtodfSWu+Sbdqb8UnqFjQctjoDR0Hl6Vv5EU1XNGew9WzHw23pDo0SCM
	 ldC+PAphQDn9DpPS/lGQTB4DyInbRLYUpilsVm8Mrv8um6E9kfet/KzRVUEq8RALvhOrd
	 5kO3iz4/xuJvhMRMjSz67BLgb5dqQ7cwxURtcStrEwXvwW29lLkLQiM+H3+zqqUFbJl+i
	 ZqGF0EzsVw9jx9vl3frwaNbQPox5OqIwYwtX8ibbncAOxggj9jjCDTU+HslJkHV51DA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796733256;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=UusVx3WDO/Qc25PckLGhkkoW3WuwTndh/SJ1N1eaCaqhQCn9jAy7uwfwCFWFFgQW3H8a
	 yolHt3P029hAegnb13Pk2/1dEaaVD9H9UdXYAa7rO6jGpSl7l/Mty+85ateApsnIoQiGK
	 kN2qVjYU+BNH2eydz0K8Exngc7awCgxJt6nFPCgzZOH5TUsCnZSOBEB2l5gWp2fcrA9WT
	 mKivrKJE71dE6tbtzhNXEhGcQVmu66mM842wl+S8AZ2KDI6OgXTYmyK3dyYKWXHkUu/qm
	 gqtDvaHr27LmMHxgub13TiJzY8G98TNMRccZmu+2dZysuWbQyI9XGlJGwM3hLaCvO5Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 30B6A1F00936;
	Tue,  8 Dec 2026 12:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796733256;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=jSvu9kvTcCzctmCjVvTWKa1IJpWXbNrJbDtfiK7G8C4lHgSZLOvg5Dgh54OAaBRNl
	 tILyZEwdgqY05GMZzrV4JeBijN5deXywyW9FlNMtjRXA0WlhASvQD2bRk38S5I1c3X
	 4Girf5wLOmtNoXp/dT81Z/Y1mlae1lndUj/KAhMaN8vGJbsk1d5x0HLR/AzWkfPE4k
	 SKiUYC+AJZe6GwrdBnXZ5q1B3AWM5PIfdBWwo4slfUVLXhoP4l4e5NiC8hv6hUAgxk
	 qWESNgs9v6y72SiTBrxNLgHek5PB96wYddKmq7v4Rt8I+6LjoZn78JqrhDGVw6Oshc
	 qaql/ypwiwh9Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B327D51317;
	Tue,  8 Dec 2026 12:34:15 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 15:34:13 +0300
Subject: [PATCH v13 1/4] mtd: rawnand: Honor controller raw page callbacks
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
Message-Id: <20261208-b4-cs7542-nand-v13-1-d9af48960d05@gmail.com>
References: <20261208-b4-cs7542-nand-v13-0-d9af48960d05@gmail.com>
In-Reply-To: <20261208-b4-cs7542-nand-v13-0-d9af48960d05@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796733252; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=mbGkmUHi2mRO+x/w//eWhwD4KLwlFzLglniyS5dCn+pXuHqK5XNMxlF0iYpnmKjptTKkVUFvs
 7khtG0wDjXYCZ61smy5uhwmRWitelV6ONvJo2wcKkPnZf7Ix9V3G2u0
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


