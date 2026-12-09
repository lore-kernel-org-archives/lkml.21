Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796812279;
	b=uEBtq7iuVJrmrUBqvvABN2OJbWzeN8ttnGKrXdWjNb+ZNElD7tZ/7EooVRVTQYlj4dVM
	 BKgNhhDE52OK4A4yhRyUszSudC7OjfPbcVf7yFrn0Y2gDzxB73v76Ehu2mtQyC9MXe1PG
	 ogd3Qs8NJ5NCKCmofsBO+gKckUhn9a1YWww6sQE5a6biZAkS3gP2MbrmKRoCR4KfTjgJg
	 oJpyNMFr1EbsuqYlqUxfnWkJ5YyfD/hc0taTQxPtHRIJgPD7CaVLbEOsFTkFP40si2jFP
	 WAmD8IVw9K3bH28OepGjDKHIKFBu7ag2NKCMGKaM9dxHx2h3JkHmy8EQsmdBsZDxBzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812279;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=df2rHQ7AI/pwJS8V9xg/JYpOe8HHCUUqwH42oCzO3t06fSKrr6fwwDWGLpnYxaiKa5R7
	 5zYQR1i1Wttu6sEKu5MumBhpTQXkeM/zj/jLf9ROCM16wHdyXE5aV6nK6TJ7Zby3+BpqJ
	 EtLy9ytancG+uqwMWuyqsVSEX5SoNdPZN1HWafmUbcmnEllcvyf69ltdypl/PDg0DpQ1q
	 wFaJRoGbKXo2xKwa3sAVTUInfwsdO9EeP9AnCbnL0jt+wl3I0MquMP7nmGwE8mQovkLK1
	 8cRlMtbjLYg1ZnG5VZateajdj9WkxYG9CtU0i/z6iPlLF7dcgHXaIRBXNeJitcGSnZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXFSGY8U;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6058B606A31D;
	Wed,  9 Dec 2026 10:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXFSGY8U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796812278;
	b=KJkiwEObmX+kIwc45Z+y8nwXlCVpli3/KncPZ6IIQiUd90zn2ZZAFSWEWer2BzgxN/0O
	 7UrCYzp3hN/bk2h7Ca4tiq3y6A/ei/lRos2kWQifgbx1AAm8h4D5NBKvJjWkQ4/opBd7c
	 +inXY+SCGmHOz39FfQDBoPaHH0IOPZgv7QQLj59os1izzKNcrccVdjyDXoyFvx7IlAa+6
	 OC1IbeQ8fQdlQ9TY+fLoMeGHUfmdIkST/0qBLe8b1w3zw4qo3fcctNqov/gPI+G7ksPM9
	 2XrAoDEZOK7FUtTLdbxgz7LzDA+HRAAxlfR8jLGg0FV5g7IFXG4yi7SN/rueyccT8Fw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796812278;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=UcftvSHDnjjzyOlWCv89c0Uv8OeoqfSuu1Ha3+grYQShXZQPD38qVElegNUCQpppxkLI
	 YQvhGgYzFGxao0lLNbPatellI93uHvLb3BHVl+Um9qkmgUhUGCuBnSlauW5fkBPip4a2O
	 oOhJ5fufQNKYlFUqat7ObkHx6QWbWRrhLThqgJzX51rOCP5PFtsMvont9yiLN9RZxUqaj
	 yG0L9Fd80q9S2Eqw48y8Jt2iuqVsNeAbOqNsaAWZvk3GGI4CZFt3sXHVCnJku7wa1taiJ
	 +pWo2yxXwOMJxr9gTj7VlyPXfI8h4sn6ZUzmUHuCAey5y3ycrYEdY4nKgtLb6GBIMmw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 61A611F00936;
	Wed,  9 Dec 2026 10:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796812278;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=QXFSGY8UvarqhDaCDLTIaTDnVqGUqt/f6yJ6d8VAQp8OAItG3+9YwJC4UjZVY9ma3
	 GCZKWt59obWWEjBPxjE/5yIY2BVNHstgVXi+I9dMCOcg4GajmVXtegwd5Kgl+GtMwE
	 n2Jop6L83FqpUcYUANHq6JaTJn/XNz6YiR/3glJqpjO2MbOSP15Gk7cY0VzRaz4U3s
	 TnclENPK1qBh4smocpSj3s4AiAzkbP9qOgrTQ2XpGczDPI7bH6LuQjWIBQvFQVCeWO
	 hDyZw6V9JB9/yFN/9zBSurJqMWgXSsNv5J7Kl12Y3Z8S9zx5h5qdZymIHtztxhcVGz
	 wozLu1TcOjgmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E359751851;
	Wed,  9 Dec 2026 10:31:17 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 13:31:17 +0300
Subject: [PATCH v14 1/4] mtd: rawnand: Honor controller raw page callbacks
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
Message-Id: <20261209-b4-cs7542-nand-v14-1-4f422ea36109@gmail.com>
References: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
In-Reply-To: <20261209-b4-cs7542-nand-v14-0-4f422ea36109@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812276; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=AmLV7I0P87PeTzdsAOXCMr57ekQ81eIL2lJb2u/KGegKBsqa0WmI8JHhpNwYIl77x5FXJyI3V
 7rHWAuvwjGRDk+0CR3I+SgrZqpuoTjkfi6aOq9aj6azccWFW393y7kX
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


