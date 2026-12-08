Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796711102;
	b=UQULptEava2+kuOteWHEwSya/uvGZaSyQFXUQd1/m3/5A1XyPu0V44TtQBoK742K7vNv
	 HWotIyLrWuSDsBnUa9D44yw2Iz9q66OXMVs9X5gzPucyCuJ8OVLwtgL5Z7iYK6WV0TYvm
	 7DKBP4Mj4pqbMqo3aW+XFmnniEHlI8jwAiA15eEmW+9R0wZwCDAN636j17FYwW5LYotNd
	 EOm4ZRTFcV854aDP6PA2iRaxYdPSza4t/zmDpmrvncU7V+KTazZGojZo2OlS8iJTm4mBi
	 koRrI6VluoVUIrxAKKDmGhNtqfyu7uy/1h5cfKWaCqVVQ0qcFpU+AtpSkW/GRxMBxrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711102;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=EZDV/XTCndCLgJsP7XotyYXarFLxxQ1PF9dU5dUhNP0CJGkxfMF75hWXFG6OYiVxZUR3
	 rR6UEnTBZ71UMGugGjuCjB1Oa8PmForCY/s5JXeBsKnM1803hBSbpeByqsmWefUcAN2M+
	 JjwaW42vsIPOfprghlvyrt6IJwNrYgEE4iLp5cU+acPghsRo+tNNd7F0c197vzqhZgkag
	 /7FntPNeyBkFtjKkonUmxq/AsEuKvDOGte65U3crQCefH4dzkNmh9LQA5IM8hp3ob8kQk
	 XyaEtwO7GU4vgtHXBTv1mSRfd0YKB+TiJp0w+slSWyWLo5nzTVtIIxX+lPs8m2eGv9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMH9UcPV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC14D606A31D;
	Tue,  8 Dec 2026 06:25:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lMH9UcPV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796711102;
	b=kx55GV6uE60ZfVx4SzyC85wJjF4QF6bUNTJ99zVmxAVMN7WLH/9nhY+nUA6yNHZn+pOq
	 Lk5ksZSeCzvXZsrFfyai/sioo9lf87X03m7KKlgZsNCcefMQ+k37bGRDufeAwx09RBHiN
	 W4DFiLuVk20gV9doZGUcZT+x2uuVdt6cojh8c2QEgJh5uKo48Bep++hxx+Ymyp3w8/QLp
	 PbHdsqn5EYCVUJU+S2/7QbOAb6QpxGMOAOujumXus9bFWFasWNJTE+J2gU84YPNFCkxgL
	 a4AoeKY/fRQ2PqFtZdyG9mO1gX2lBvtgsZFbLX1dTSBgLEdY/16iE/Vis+2IR8PzGjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796711102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=GGfDqE1jLN+EffnJVsfWSmdQ4EPQhMVrQm3ce5iNkoDjN86Hx0TmTUyvr3dkeQQhGfRn
	 ER6xpq+08TO7qT52b4Dz+hJB52BtRzGI+TvNHLK6oYRIdxBmArAIV3Qn7gMgaS/klCAdX
	 3tiDU4c8y6qtZvKpK2BhYmn+lzpeDkeqd8JlpldTR+VtMMFHJELoa7Z5ETdycYXRumdQ+
	 8r6MUWA63spmNM/EO+BiFZsti+Z72xnVf2cjqcgN5LcI6vPlTrK8b4Q9lWG0wBvonJFli
	 U53F+nVurt1ISMGDlHyO5y0zGRQx4weZUWR2RezG/inJhrAEx58BBQeOgU0jR8+kHsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B7C7C1F00A04;
	Tue,  8 Dec 2026 06:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796711102;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lMH9UcPVUsTiV1m9ZdL35IKTLoVv3YdLozPrr6DuAaaAM3R2PYlFjMmHZGblNShP9
	 /2+hcIx6TsE9Sy776W1Xw3fAwEqbxBNq4t7VBJxmF4ZYcPUzsvJ4qU001LimGnwT7O
	 Iq/XQVShJ9XMavFXLa8nM0UuRaMi1Hn6ICiJUDIkmKu2gN895/DyLNmtZS7vX3LwUi
	 2crt0liR33NThO2V725bDp308tqaFQfb53wJFD5jfeBMOgHFV9Mbos6krhtiQgqiMZ
	 KVEfBGJB30QrbwThB7ygPLnUL9FT83qAQC2yeSfnn7gXIsT4jTFWdzVIbPWZltHpQu
	 UG9CzGMr1uRQw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3FCA65118D;
	Tue,  8 Dec 2026 06:25:01 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 09:25:00 +0300
Subject: [PATCH v12 1/4] mtd: rawnand: Honor controller raw page callbacks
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
Message-Id: <20261208-b4-cs7542-nand-v12-1-b28d2a8032e0@gmail.com>
References: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
In-Reply-To: <20261208-b4-cs7542-nand-v12-0-b28d2a8032e0@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796711099; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=lJKQHx6uef0zVEyTX4f7jXh8yrbpFHTQRZBKHRtUeDm6CMx8ur48lHwruqQHxAytTj9aRaop1
 E697VrMfoBiCxVFoWJ6tc5nDnudd14B5JYTUo4SBnsP1nOJRSwUDfZw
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


