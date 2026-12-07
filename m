Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796631161;
	b=rl4tIrBgGj68yXY7LmNOP9kaL8s+jmlVpWL7YTw2FLYZIykSzcEvlqemxXDOEkrkMYk1
	 7+p7nCtcRd3Evp20SjlfcTzYOBD2rkLvQQ9pbh/1O5BQcVNyubbu1jZiRBlA2iSIoSFVi
	 M51eJWDsD4KrT+j8xPa60x7+Cw5WdLzKhWd9AAhz+iodeAlRKqdQFM4wizvwrPGvkWD26
	 9RJ5p2lGc4UlI9x0VmI33EEJV5fM6iLV89CDjgT/liodd3FxnXqUFCRtzVrclltyEAPOC
	 uSMeEJZ8R0awpj2xLrKfSTs5CwIFWZM5k65nim5T3jpRWsurAz7rhhKsDtMzsUfHd/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631161;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=zKpi4L+DEqY402pHp510ry/xAyV+Oj2YuBjIzVDX0rJVSdqasdci9zxSv9D0Arf6YiAe
	 SNokrPFnaBRcaXDk1zOGVGbNW8Z9mr4GnCoplRdoqAIHz/ebL83QpFUDPq70nrOgaRcBR
	 n69/aDC+6jnnFsYFnFVt1gaXyw6V+H6bkFyq4w6RWPU14FIOOxb6VBUgeqO4ZmAUpaLam
	 rp83KteDyCKdyqSdBDMq7PGHPXQVBKYKfSyaBFleRWoTkpulKt8w4DhMBr38+etaxYRdW
	 3xkuVJ0q+UEMaQBtx88Nk0DUKRHHYj5KrhUtvsK8kZKcsXU94YskDDpTi7Ft/ZxiQ5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I57Pkt7a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A1B606A339;
	Mon,  7 Dec 2026 08:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I57Pkt7a
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796631161;
	b=oO2y4UKXUnR6XXmEk/LUc68EPrwyQemWDQxuuYkiKxZ5L7h8AUsNa6GzyzOLBtZKaeY7
	 wfnzJ0WbWBdGpLuhDnJUq9/nEOF2gcKupBW3vMjFMv6p3lFTUip9crNwnmqHgMxGDjoRb
	 l1hkhqw79klKFGVlAyv7pQOIH2NhVyy5pXsaHmUKbPLKJf+aicam2iPzbtk5uibLg8CZo
	 3kwoTIARuLNKSM4nzAy7VK8UrMRYGp+goivIntyDYKgbYxxmnTGOio76IU/2Sio2Zak+U
	 RNbRY3eI/1EvO+xQSE9JEocvOoBCi8GfCOJPu62hN/aNyC44b502haD9ySk+htl8Iug==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796631161;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=mf/mkJO08hPNYpOND+7AGohQZ2fQlIwx+/4URrC6WIT20vLn3fjBKG52aUGyJ6YQZV5j
	 E4x61UnMj0y4bv7HUD7Dx5z3KYUHbULGikfXmDJHFihd7V4/l9nN/9FYxyDVOwIeXRutD
	 498JxjYzkbm0jJcsKfBkXv2PjjUSwmck2btnLWhL799PFHmer6C5VZCTdQ2tjinNTogum
	 rmxNZmuoMMgH5XSyWlcB/BfrbNlPkP5b+G22ARDLUmBRttCq3RTq2GfJsaVJVASYtRzPB
	 Jmad0OjGO5Rcqb6h/e9bUzTPFNqvZAHTTwtq1QirNqHhspr5wz2SjyQ/CUsKP1UvY5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 695EC1F00A11;
	Mon,  7 Dec 2026 08:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796631160;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=I57Pkt7arF6l/puQ16qHBTadARG0D3gM/eHF7WcXdPlfvehuszg0pmr1zLVTF1VAA
	 4EAtIWJ6SKnCcj+lUlDkrjYO8C8/MFWKR3hyqDFRXZ64XTBJjPr+uWoRbcDM61tRTW
	 1hmo6l/UMt+OQs3Ip91lIwGA5XGVjuRWopI4NTFHFsVMT/vBrf1SfhYcPBmUmBibtn
	 51SY3jektHaZyGcqPvK9yNv9w5ejk6U5T/FvEGKvRCEyA1Rw2MEBUNxDpJs77XpD/o
	 Wa2mV6VFSGa48xSJB7A7YJj0gIeiHCkCqqE4RdFcY4dNe5FEcAo5zVv1+tqyoE3XA1
	 ibM4wOk2OkpWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8E8650BB0;
	Mon,  7 Dec 2026 08:12:39 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 11:12:39 +0300
Subject: [PATCH v10 1/4] mtd: rawnand: Honor controller raw page callbacks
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
Message-Id: <20261207-b4-cs7542-nand-v10-1-cf1eeb051708@gmail.com>
References: <20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com>
In-Reply-To: <20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796631158; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=V/Eu7PQy/rm4m/Dv+d5mDZd1oq1Ah5yL1sJQX4ZRwnKTT65FbzPUOeD5wgvdhxgggT7/rKNkK
 TqLPyi6cfHmCwrMqfUWoTKwfUXhYhwHE2CllqjwqWUoyC+/i7FleltB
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


