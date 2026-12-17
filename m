Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504084;
	b=01iQNXCpaNL56TBb23CVqJ43rzd9dLNXhIXqKdzszf3XUCat9s4Ivo5LcEnDJSpOsDv5
	 mwlCKv8YqvOBDTO9Lwb3OSRSlcEupov3aKb5VNAIcSNFsMwyIwzDKF7hoTcswnyTjVLhc
	 iEVhiGib14cpQP0Ia3CyOMwpprMIiJel2XUPV8YtyJH0L/8wcsgUHM4qcpWCxNU7NXuxX
	 Zs0gVCc2ofXt3kG15j7px+fFsQ3knDXFGNIh9PtzxWOrAKQBm6fLMyUiwOYszsW85C3ix
	 Cinlqv2Kp4spjDGtCX2IrSdvZKhTEzjwrfu1I88/ImCFIa6IvSNw+vD+misZ4iHznqg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504084;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pCXT0DNxBNAtLaIC+kppml4/J7PDInFA+9GJVLKe9Oc=;
	b=3Q/26qjTS5/VWY5MxhGXV1gGD4UN8UtG+PhnxnZ//vGVbxOCPJQhNsgOFOKVT3tgEIsp
	 TExUCxHBFSIHnYuamjvBE4AGg3ebPtuLiGmUAP/iIkVHleqIzOVI6uyiAPgBT+Hnh7u9s
	 cJlWElw5AtY4FaV2Kdr69RrafJZnQN75v61bS9WNq12snQqz2XoAK4zz0A3dMNspdotxZ
	 qqSLeNng++JGSASYZnEWujOZsKZ6Rw1UYMUahJOReAR73QMStGlG0xfGnlJhh/d4QmSzb
	 GswOkkrYhBBePRqiA9Eu0TbswVAKpafeOrw3qyeoF1WN06z9GrW+7c290rzY01OzdwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2NFfHoo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA15C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2NFfHoo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797504084;
	b=1G8/iz3fD1mXYd45LLA+ZdfkVyZ1P+kPN4FigIQf5FgXPv/2VZsPzrdoqF4KNiLodsnw
	 J+Q0veKvJIsOrQxn7U+823jy091TgHvaFrmxlHJXCqWlvSo+SDJSkN8/PdlXKiRqrzxoB
	 Z83HxZmOcBrC/GFamJBH3Pno//dOVgZvUHnAR0muNojWABoac5ztNbfbsvfiAnq2OuuIe
	 nk7VKxzI+DdtEWQmz159K0EkIPkSOtqRSzNKO6C0m+9IhfKt3H8net6vTld57OzJR46Ee
	 dF4/R/gz7I0Zh/4IRwbXQn7W5eRVWnEkDGKS+Uu5iHvRbjmlwjg+hQoqIRymwWAQJUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797504084;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pCXT0DNxBNAtLaIC+kppml4/J7PDInFA+9GJVLKe9Oc=;
	b=GZL+8Tax1FZI1LXXZB8Wbg+0+D1QMK6So+EVX2/ml3h1BU8xmH3FtnW34/UgKqkeQOHb
	 4nAsNBDJhGynvlzRLyhQAwxohcQq/ahfLmCtVCH0Zka2Vqy8UeV8EKqHlqICqOHorQ0zk
	 oHoqMAN11xIUBndYA9IyisDidfumPMyYDBeEFK+zal0BpCjWYMqEZ8rd/abtpIhWE1NUA
	 Km+Zt/Oyjew9e3r8H84m88A6U42EHMi5ru1dmSAxQ8WqPCfIGBdH8uuvJrOPxdyVMj3XT
	 cjNplBoee1WHg8vb9+0GFXI1s6U+wSyPQvwoCWY6dMzfQ92Qrc2fsSgQnU11QhVah6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DBDDC1F01565;
	Thu, 17 Dec 2026 10:41:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504084;
	bh=pCXT0DNxBNAtLaIC+kppml4/J7PDInFA+9GJVLKe9Oc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=R2NFfHoowId16gJAkFSKiDIDVGzIDQYrwn2OyCxXkQewWDWxQG9j8A1iCFWxrbGpx
	 GcsVKl/ZrGotyC6gyaqEJj8viSNdnu67UvWb06Bwa+f5/Kl+1+R51XBKvMeNC1dYQ6
	 xG2miVvqT5MGtIpM+J0CoG9LQs+l8TXYOJrerD19vhXTl7QnutEXfY4LlschSIGOol
	 9myFDXzgI9feWGXxC2ucKqcQnb2JDAur4+ikzHYJM9L932kkExI6t9RlzpaSZCTnO4
	 haY6fYVSo7sc5rc9QAXsPwgIKmncgKqdS4dh1v1HriP06d54Xr/K+UCuC1EzvYqtkq
	 v6Mf2GmBE4iWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6B32E54BBC;
	Thu, 17 Dec 2026 10:41:23 +0000 (UTC)
From: Eric Yun Lin Chiang via B4 Relay <devnull+ericyunlinchiang.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 18:40:34 +0800
Subject: [PATCH v2 2/3] mtd: spi-nor: sfdp: parse the SCCR multi-chip map
 after the SCCR map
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
Message-Id: <20261217-b4-spinor-dice-v2-v2-2-c3c9f1ade589@gmail.com>
References: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
In-Reply-To: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
To: pratyush@kernel.org, mwalle@kernel.org
Cc: miquel.raynal@bootlin.com, tudor.ambarus@linaro.org, 
 linux-kernel@vger.kernel.org, richard@nod.at, vigneshr@ti.com, 
 linux-mtd@lists.infradead.org, takahiro.kuwano@infineon.com, 
 Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504050; l=3369;
 i=ericyunlinchiang@gmail.com; s=buildserver; h=from:subject:message-id;
 bh=R40x2EZRe15dMwa3UiPdqniWU/8GXEhdWEWPYEnBE1o=;
 b=U7uYeQpunXYN0pWCaV+CzLnPyvd0zmSJmtaN86Qy1HsHmOQTVvGsKgMAx+eIcjk5d0aRiUalK
 iPMjMYP7QGdDpRcYnsMW65NfUwKl0LG6NRZw8BRNt17wWMMhx/om/3d
X-Developer-Key: i=ericyunlinchiang@gmail.com; a=ed25519;
 pk=SLmxL70hUNjRfGszN4A3xVdFdXkbmwKTu3X58JWsH2I=
X-Endpoint-Received: by B4 Relay for ericyunlinchiang@gmail.com/buildserver
 with auth_id=1832
X-Original-From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Reply-To: ericyunlinchiang@gmail.com
Content-Transfer-Encoding: 7bit

From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>

spi_nor_parse_sccr_mc() resizes params->vreg_offset to one entry per die
and fills entries 1 to n_dice - 1. Entry 0, the die 0 offset, comes from
spi_nor_parse_sccr(). When SFDP lists the multi-chip map but no usable
SCCR map (none, or one shorter than 22 DWORDs, which is rejected and
rolled back), vreg_offset is still NULL, devm_krealloc() allocates it
without zeroing, and entry 0 is never written. The Spansion fixups then
use it as the die 0 register address; their check
(!n_dice || !vreg_offset) does not catch it.

The parameter headers can come in any order, and when the multi-chip map
is listed before the SCCR map, spi_nor_parse_sccr() later resets n_dice
to 1 and the offsets of the other dice are lost.

Parse the multi-chip map after all other parameter tables, so it always
extends a parsed SCCR map, and reject it when there is none, so it is
dropped like any other bad optional table.

Found, fixed and tested with an AI coding assistant (Claude); reviewed
and submitted by the author.

Fixes: 7ab8b810757a ("mtd: spi-nor: sfdp: Add support for SCCR map for multi-chip device")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
v1 -> v2:
- Subject was "ignore the SCCR multi-chip map without an SCCR map": the
  multi-chip map is now parsed after all other parameter tables, so a
  map listed before the SCCR map keeps its offsets (v1 left that case as
  it was). A multi-chip map without an SCCR map is still dropped.
---
 drivers/mtd/spi-nor/sfdp.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/spi-nor/sfdp.c b/drivers/mtd/spi-nor/sfdp.c
index 4d77354ee..4baa1285f 100644
--- a/drivers/mtd/spi-nor/sfdp.c
+++ b/drivers/mtd/spi-nor/sfdp.c
@@ -1422,6 +1422,14 @@ static int spi_nor_parse_sccr_mc(struct spi_nor *nor,
 	size_t len;
 	int ret;
 
+	/*
+	 * The table only describes the additional dice. Die 0 comes from the
+	 * SCCR map, so without a parsed SCCR map vreg_offset[0] would be left
+	 * uninitialised.
+	 */
+	if (!params->n_dice || !params->vreg_offset)
+		return -EINVAL;
+
 	len = sccr_mc_header->length * sizeof(*dwords);
 	dwords = kmalloc(len, GFP_KERNEL);
 	if (!dwords)
@@ -1537,6 +1545,7 @@ int spi_nor_check_sfdp_signature(struct spi_nor *nor)
 int spi_nor_parse_sfdp(struct spi_nor *nor)
 {
 	const struct sfdp_parameter_header *param_header, *bfpt_header;
+	const struct sfdp_parameter_header *sccr_mc_header = NULL;
 	struct sfdp_parameter_header *param_headers = NULL;
 	struct spi_nor_flash_parameter *save_params;
 	struct sfdp_header header;
@@ -1695,7 +1704,8 @@ int spi_nor_parse_sfdp(struct spi_nor *nor)
 			break;
 
 		case SFDP_SCCR_MAP_MC_ID:
-			err = spi_nor_parse_sccr_mc(nor, param_header);
+			/* It extends the SCCR map: parse it after the loop. */
+			sccr_mc_header = param_header;
 			break;
 
 		default:
@@ -1716,6 +1726,15 @@ int spi_nor_parse_sfdp(struct spi_nor *nor)
 		}
 	}
 
+	if (sccr_mc_header) {
+		save_params[1] = *nor->params;
+		if (spi_nor_parse_sccr_mc(nor, sccr_mc_header)) {
+			dev_warn(dev, "Failed to parse optional parameter table: %04x\n",
+				 SFDP_PARAM_HEADER_ID(sccr_mc_header));
+			*nor->params = save_params[1];
+		}
+	}
+
 	err = spi_nor_post_sfdp_fixups(nor);
 	if (err)
 		goto clear_sfdp_ptr;

-- 
2.53.0


