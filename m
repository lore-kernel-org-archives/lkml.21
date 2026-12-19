Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797691147;
	b=ZWMo37MUVRNyafCtyGKiJcxm9WQ+Mblr4CK9CwvApiRphbQFy/ht3lsVGg6AKy7ULanj
	 fdPR0dOSkIMBJpMo488svbhFDjEc+uJFkX8F+tqCAItj0X1zV2OaNy4VxigxJ718rWRJG
	 DBTUiTHu5V5JTaMDPH+fqev2UA3TdGc1CxcEHUT6IbULfcz5ycz1h39WR0DdC3zs0VBoj
	 T5+uBNFRFbCvLVQjSo0isOXOHFmnNQWn5iRHgrNQiPrdYXd8vAWhGqg3DoydUOLDvAn4N
	 BTPHtieIiJ2Wv5nPckqqwwjoUGVx5E4tkDqM+GSAOPFNVHSQpA+1cQP9fYxcoGyN2FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691147;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WKRqDTHsbY9dwmLi/jjPbWcJXYRBCPHK8TnFk/U1RRk=;
	b=vacQ5tYhMsUwhlH0tWK4O5gy3bYGCMjLtx1k43ZZWvx+dkUrK+nHumy8ydHyHedsKbgy
	 +rOkiJvcc1tPCAGkjSVW7PiV8fXZCXlcD7MI7NzO/8XjGgZ6DPTjaQYD8Bxih9dDm0Y/C
	 BH2sloCdaXFOgfVQznosLFRcIo+a1xbzjbWYky827+wkMmHwFXUSvUtHuAtHh34oDf/B6
	 a08a0hyLWa0xD5cZt61qymeY3vRX41jUQFfhmhmMy+i3mcbU+CUqa3R50E74oUUHToFGY
	 s/pNSD2rrE4vL2YeoMffY/ET3CtdV9vrW28RQdkqjKJNRO8iZrqcVb9K0GJpq/0Hyhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFwXedG1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF03606A332;
	Sat, 19 Dec 2026 14:39:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WFwXedG1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797691147;
	b=PxL3VXx0EWNsVTDqqDhKlRS0fybWf1RhNNnqI0ga7JtMONxDaxaNayFWyWORfCqjtW8E
	 9/S2G98X3AblWv9N2iu1wCwEnzm1UFfCf2Q+3ROeseb4KMeaJvmDMNnzkZy/xE5NUYtUV
	 m6PsIx45LHiTu7pTPjOEMrbqraYwz1jgl+al9iMTT4zHX2f/c0IIX3PVUl1xdXo92lXoh
	 sP2Do07nq5k5z4tDRi12gX6Ay/RwY29GNKVuApMhvvkZSrsXkPhUytfXvg/O32o4Pp/KG
	 ouzngLxgcIeej4sPvrOs4KCo26POTekasdFWfcCS0g97504BZ+ctF/jbkvhzFOgZJ5Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691147;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WKRqDTHsbY9dwmLi/jjPbWcJXYRBCPHK8TnFk/U1RRk=;
	b=btth4IfwPmr7oK5dScTIBHd1Hye9dVNfCmlnRet2acl56Ec+7gBodWf7INhcTdMcWqqC
	 MJ/1J3LtRxTcYJFl+ZLQRh2aFUcvwrjH2GVoYIdnnCB+HQAmJSJ+qL18ZdJ0I/7GSReFe
	 /rYtc/LJP2NK/+9jVyMdTSGCXqPbVJfgBDbXxw0yHj9evLCZEGyBQb+L3MiY5FqTEkQ17
	 N33AaS2OvCzVkGf8tKta3ATysc8IwqWXtaKFqZQHy8wcDlv0/c0S2JWy2bK9qjaH6ALWk
	 TJYvDp7VUFLtnSLfRa7snQi6dyihkLlhchePX/MNPrLbSCoSmgsV0Sb2HSmFjuTgG8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 81EBE1F000DA;
	Sat, 19 Dec 2026 14:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797691147;
	bh=WKRqDTHsbY9dwmLi/jjPbWcJXYRBCPHK8TnFk/U1RRk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WFwXedG190fFLjBCVRfSFdg0LAFZcG7rfse+VUcCKh7458njCcwx0OfVN0CA36fEe
	 hmxSZNl/YSmOjejPS9uC17Pm3qrMPwYwwqLduRwNHCX7hikN+e7CRHvJp7SR9JsbiM
	 GNxTGO4OOeso5SPYvWzqkVpzQ4QdkPJxSCHvW6ZI3Q7yNYS1UncOLVjOZfVuGlq7uG
	 auvO3s4L8iICM6/7y2JfoqdBKlR6rNn4PQKKKlHrlLtHHcVOS0aHYcZ3XHo6VNZBh6
	 CPRAesfIVZr1hsuCSH8jHd1nzl+1wZlY0ERKASNTY4ufh2xNiS37cFshb1u8G/rjls
	 epwjbM+brC/nA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 11502558B8;
	Sat, 19 Dec 2026 14:39:06 +0000 (UTC)
From: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 17:39:04 +0300
Subject: [PATCH v16 1/7] mtd: rawnand: allow explicit monolithic page I/O
 without ECC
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
Message-Id: <20261219-b4-cs7542-nand-v16-1-76c5fac6bae5@gmail.com>
References: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
In-Reply-To: <20261219-b4-cs7542-nand-v16-0-76c5fac6bae5@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Thomas Gleixner <tglx@inhell4.tec.linutronix.de>, 
 David Woodhouse <dwmw2@infradead.org>, Fil Dunsky <filipp.dunsky@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797691144; l=2053;
 i=filipp.dunsky@gmail.com; s=20260930; h=from:subject:message-id;
 bh=23wEQXrKZgO8FJ4GtiHeBO5qVpTNh7SuFNkgRgSgvd8=;
 b=DJeULG0QY7Ah2KGYiVYxC99LSMCO+LJSk520DrXmqBw5llrF6riGYmpHwE79wvwli0KovmESC
 RC0KV0qLYAeBsmL/g1xw5OxvV1Njddax/TijNGKPjie03h3b7+WJN4G
X-Developer-Key: i=filipp.dunsky@gmail.com; a=ed25519;
 pk=JAYP8e2rJ54DHOmhNtXud8rl1igAaAXoOHxtJmVXI1g=
X-Endpoint-Received: by B4 Relay for filipp.dunsky@gmail.com/20260930 with
 auth_id=1085
X-Original-From: Fil Dunsky <filipp.dunsky@gmail.com>
Reply-To: filipp.dunsky@gmail.com
Content-Transfer-Encoding: 7bit

From: Fil Dunsky <filipp.dunsky@gmail.com>

Some controllers need a combined data and OOB operation even when
ECC is disabled. Let those controllers request the standard
monolithic helpers for normal page I/O. Use the same functions
for raw and normal access in this mode.

A raw callback alone does not imply support for combined transfers
in every configuration. Leave existing controllers that only set
raw callbacks on their current path. When reading directly into
the destination buffer, skip the redundant copy.

Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 drivers/mtd/nand/raw/nand_base.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index fe8c6dcc9c071..6045a85cf9ff4 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -2863,7 +2863,7 @@ int nand_monolithic_read_page_raw(struct nand_chip *chip, u8 *buf,
 	if (ret)
 		return ret;
 
-	if (buf != chip->data_buf)
+	if (buf != read_buf)
 		memcpy(buf, read_buf, mtd->writesize);
 
 	return 0;
@@ -6301,11 +6301,17 @@ static int nand_scan_tail(struct nand_chip *chip)
 
 	case NAND_ECC_ENGINE_TYPE_NONE:
 		pr_warn("NAND_ECC_ENGINE_TYPE_NONE selected by board driver. This is not recommended!\n");
-		ecc->read_page = nand_read_page_raw;
-		ecc->write_page = nand_write_page_raw;
+		/*
+		 * A raw callback alone says nothing about normal page I/O.
+		 * Only use monolithic transfers when explicitly requested.
+		 */
+		if (ecc->read_page != nand_monolithic_read_page_raw)
+			ecc->read_page = nand_read_page_raw;
+		if (ecc->write_page != nand_monolithic_write_page_raw)
+			ecc->write_page = nand_write_page_raw;
+		ecc->read_page_raw = ecc->read_page;
+		ecc->write_page_raw = ecc->write_page;
 		ecc->read_oob = nand_read_oob_std;
-		ecc->read_page_raw = nand_read_page_raw;
-		ecc->write_page_raw = nand_write_page_raw;
 		ecc->write_oob = nand_write_oob_std;
 		ecc->size = mtd->writesize;
 		ecc->bytes = 0;

-- 
2.53.0


