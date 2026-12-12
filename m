Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797057275;
	b=WcPR+lgJlRWf7jb7Zd/Ybo7Yz0fRwJNB0payld3hfeewDUHFJkCrrfXFz2xxeHx58NXg
	 QKptZ62Czv/FI38N/bWeA8zRtXJfIjyBcgSyBdF03tNb9celsunJTB823o36KVwo6Opo1
	 hhmFF4+HgXGtEzVvs6pJ2eLBsSnI6sQlj3pz4rBo/wQV8AG7/VzqgDDrosi/7FZvOwoCZ
	 T5niLj5cYLzTLElt9bbj1NZA0x9VDytdXGRgqeMIrRyqEUTfQDsWP7SoTez192e0qlU/3
	 VuMlD+zeEzLmjCmBd3laVxzcnfLoJdBl7Js1BfJgAm8hHFwbntMhjDrised3lo6guRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057275;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xBtJKwksS8OUexzV0/A5wvFabWr0fRp0oVfGCUKlbK4=;
	b=X3GQoNE5NGUOhXX2dWBjjWZH11zMFrV/oNC9njCGAjdpnOzNDlvvmwKU8VkqUZ1hCAyN
	 ehkxSVPQXp8Ua7tmvirX0xxmG4PF95gsCnq33OI+Gv907BnNhYv9Js4OWezxPvZxm8aBq
	 PbCMQ47cOKQ57arVoZY1AktEnrlqldEazWDzIyN47zj5aGIZlmsxTMW3Rv1TcovrHzEql
	 qUlyubD74wcv4EFFXJs7jQggfzyhYgdg9NFw8uH1b2b+7fuXshOIu1kO3CT2c5PJDXfnp
	 QPZLw+4mcYUqUxZQCA93SSSiUJl/YuzQ8eNZaFjSI/1aroPBo6uP+y18wSIeFYcb++g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8GgZP6f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E033C606A31D;
	Sat, 12 Dec 2026 06:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8GgZP6f
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797057274;
	b=H3XBHOspO5ZTSX4f9nQ7c/uuogXQy43T2IDE9+4wdRgO3bVVSTT1flP991KYd31oYfwU
	 nc83RK4WdRBaq29W+80o2h1YoWFA6OYD8s+Gegxb3aG7586eqe8bLSS3lcmoAro9NhlL7
	 Lrw9FvZqpBcPLz0zLjUo7Zmn5ho0qSCMXBD7Us1LH71785Kn7ldQXLCWQ/aly/4X0LMRA
	 +xJbfGbjkLUdHP5NTbDRB6loV7gaxYvtSIRnbJYJMHg3Nng0bwGPJgjIm6ge0CRoi3QUW
	 ENlYh9WD2YKZqTcWNgEErXaEMiDUZr36CJMn3go0CstXdmXIg2+NLHZEok9o9uHW2GA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797057274;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xBtJKwksS8OUexzV0/A5wvFabWr0fRp0oVfGCUKlbK4=;
	b=FYW8vI20SnB398IndYbJtt43ZzGJoclChF9QaWGwbqeqXIEQ9BUzmmQXRawGRvSrg+ed
	 YE5USve4XHZsakJk3w1Nyd5dp3JobSuDUaMlg+Z2DP0dmZBV6mqf1T4l+ATFO6hIZ/2RW
	 f46QU0x2eEx+rwTXCz6GFNackQaYMkNz1T3UYOQE7NuwrpK1vdYkClYdF85U6kEKWNriE
	 FcL9wHbZFeaJL8uNNpfCjDrXkrpqN7DnLRWhdtTwSFemUn/iUuzk0lZcyddTtUG1XTYu0
	 VmZx/mpja/7Ym3hlDAvJz1XLP0q/qWl2caFZ948e5XjqfA0QDsyD9imRHM+cZOybGWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 07A951F01562;
	Sat, 12 Dec 2026 06:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797057274;
	bh=xBtJKwksS8OUexzV0/A5wvFabWr0fRp0oVfGCUKlbK4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R8GgZP6f58qMPXebEJtKQBK4hwLxfjebhmtevRWEcnAz4VLkWaw/9X2nDWGB/TyYN
	 4kFA2FTpj9rZAMX9w9XHVclYMWPRwgyUqWoRzYPJ9CRPpz3QKSm6qWu2quufhYRTmg
	 PeLnFIvlHcHGWQ3NsahXRAHPD1OO02H9ttEHrQ0qJHIAD50GJDo6+y29pCg5zHYnQH
	 uV8bJPG0JA8mbtNODNgBH5E6/mEu8tQg2JoPOGvdnHQQ4rY7kU6mRUmGkOui4i3fX3
	 KfgUt6FLeBrfMemv6W0seGD2j0uz9c9Ikxa2eHjkRaK0ex9xryOsyO4tt+hRJ7cZHq
	 z1wyz2uTSySig==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8FA8D52CCA;
	Sat, 12 Dec 2026 06:34:33 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 09:34:32 +0300
Subject: [PATCH v15 1/4] mtd: rawnand: Honor controller raw page callbacks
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
Message-Id: <20261212-b4-cs7542-nand-v15-1-178a2b9d060e@gmail.com>
References: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
In-Reply-To: <20261212-b4-cs7542-nand-v15-0-178a2b9d060e@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, Markus Elfring <Markus.Elfring@web.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797057272; l=1619;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=ndNMXaNVt0TK7DnNpupiMIoJ+/vj81MtQTfkGEmXoqo=;
 b=tyNdM+fS+WRE6bZoZGOdTsv6pSdAPoFCdoN4gnH7YxOSmWjqFQtkTLZJsZ9Epz6ZVUh2bWyz5
 jatifUJq/6nCJjCiRtMfXaXl7KgdvVPwHksRg4Hy9y9QFogSLhDpmu0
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
index fe8c6dcc9c07..200d507b6889 100644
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


