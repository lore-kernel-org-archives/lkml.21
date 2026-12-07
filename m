Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672178;
	b=H6wMHu7jUAyLGlwkqg2Ps+//Sv+IpLKfL4DTd4ykPcRHCsy2rOU68KkrHJU/SjAgU0s9
	 SZ9zYSQ1LJo9T66XYxIkjy+EtGnhFJlz7gx65dQYY9mvjOSON2WMRZuk6emHA/6ySe2yZ
	 WdNfPm3bic43I3YAlZDIwnyy37uCORvRjz6Pw6lDafcyeMIgsdZXFf7ooiReLPCWGQzh6
	 9ou1vF6lOsIBFyf6vVXy4jqjscuSYE0iAFJP3dzlfF2yoMVCKt0qmNiRa8ByECDMhgsRB
	 UWHcwNH1IWG2e7XOlTa9QO01o51FW4pSgpW8iy4Gb0aChgE0gjyLpIdzm70KakIWNhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672178;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=rOHTC/cAjGL5+AoTKyFhH6AHGRaZ7QIUmTBYFbDkFt+RilzaSOA5wYIKjtHA41bCqjEK
	 qsoaAqtf1WY5IAVqgUGKrj1ebBPUCL+dfTYr+L0gDy7KNqXLLR28Sou5jnv9149C60zfV
	 WtEIKTXoeQ/BJqn/d2VCwuL2RPNksrOKD/pPwTK7sOCGLmUl8hjd9AOr5i9MIfIn9hv+y
	 ppOUmmgh3sNGYfcBJE8Nw8GkRLy4qKSuXyirA6We2VkJYyFjzRrWHS/BEkDb0V6fLL73F
	 Lccjgjw5EDN+kGOZtPTlaunNbT/MMtPnud8qHMTsrUHEpZ/3drgKNT0SEn9yz0F+nkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzPRUMil;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD168606A333;
	Mon,  7 Dec 2026 19:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RzPRUMil
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796672178;
	b=C9xszlU/0kT8UNrjhQoXt5BQC0UVlmRiCiVjo39WtvhJYQp07aLJDsr+S9f+ugHjUmfm
	 r3dS3JvLDfNrQsvLGsKCRpybLFCPe7fIOIqklEDN+5trvfcpRh0sr57QkiuLe6BLt08Oi
	 CTMoG4m7jPc/y4/HiQd/f8ZuXyJIVoZo2gyNrplHomvP7Rl9smj/hnojuYOJE+dLwOtCN
	 o6ojgdxYz6kFI7ZcAiabMKB6ypvFLTCSCtI5SQum2lk3TBDNBatu7Hjy7l1T0fTVoDuG3
	 1ED7O2rzGhiposeKFMzQg2vA/gjKkdUeRnIsAC4OE9YiesNSoDeHag27NaP1irAS0oQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796672178;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	b=BZPSLfd6c11mwG8MMsE4CB0OCvALz4J16RfUmtOXWU9g7ZV7yHP1bLr9t2oPu6yPfYxo
	 2zWZp/9i1azCtrtJy8id1+67rvz7ly6eHj2gRxBeOaJCGcuQIqptZ7xaufq8argQ1xnGL
	 uETJACoPII5jmLfswQlFzwfYcSsCM9lgS+BROvJYq2PUji66hTNrWgGJ2OSEwqMs5T4I4
	 3bxISu/ULVsggqlQ/H5V/B/+HOvB5V1gf8XUOekBpoZpOvp2jH8sbCUcYfAmJX1uU9eSz
	 WMbCqDilUkB610bXjeUnHauCVOEQga2Wfp3JBwikvIw6oc4JhPGxT/qa7jVVU6XG0Aw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C862F1F00A13;
	Mon,  7 Dec 2026 19:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672178;
	bh=ctBIAL/6r16O+4OL5fxVx17ZySGXgUZsIRSJ8TTdfh8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RzPRUMiljEScMZMPK+QI+lgP/9e78Qlwt2Ao1lJyw+LCzpcW7JTv20HC8sAraBxWI
	 7djug5TXYWksTqZe3eVkdajMINsnjSJjOtaBp4O49CIASoh6iLPeUR56QHIu8+n1mK
	 hDmAAlkd+RUB8n4nfU/svCqLSVbvgTiQqtGxoclkaDtuXclAJUNqbU0TtR/FyNTzJg
	 j6peha7zEZvBhqoCJpRqa4C/eneZNQZMXwOtpLLEMwUx+Wvv6uf52P0RpVAZAs47bz
	 qUZWaxzDpldUHxKoTkpkZeeiM1bNrKiD5cIejBvAaRRmmXTo1yK04PiCmF5V7gRKvA
	 xr/5bPochCRfg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 59F2650EAD;
	Mon,  7 Dec 2026 19:36:17 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 22:36:14 +0300
Subject: [PATCH v11 1/4] mtd: rawnand: Honor controller raw page callbacks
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
Message-Id: <20261207-b4-cs7542-nand-v11-1-758666f732ca@gmail.com>
References: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
In-Reply-To: <20261207-b4-cs7542-nand-v11-0-758666f732ca@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796672174; l=1613;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ujzNaiOc03GF0sH3XPLUZLV0ShOIeQ64mxRHiIuT67Y=;
 b=3DW8YyuY7Bg+Hn32mzVUmBYVFfGxPEcVh00EjMYvIgetWEGml/7OzXztQrBuFJwYE+xpNhAes
 2HUdwfHccI0Ao87LGDsgZUyhCRVzTG+VlNBwnN4oyIIzmzK5K+I40VT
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


