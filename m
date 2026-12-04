Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=42.62.85.75
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370583;
	b=MPy7PSGRYwHyJvnEH7OAHYDK+3Sj7Q+bsOxNddOEY/YJ1t0jDOsletI1YiZ3BVu09aqv
	 SN/3bCjfqb160HMyUS1ri/WaYyqB/Bg2uj7aqOIxc3l+6VezP4VA3muVGZ6ZU64nNEtdk
	 9H0QWdNF2IAnYFLRU/qlXrj+4hsUd6ZoC3DCKWSG/MYrgzsqv808oJNmygjTilYMUoh59
	 swO367TkAz3NAh2fnlSTgbqOICIK3Z4mulf1Q+bwH9a7lkWhF5Tn2myGM89eoyWCpXCmY
	 2E1XZGM2RgP+9hIzZGxYrwkjOQLKw5Po682ch3+z+nR/Birs45hfwugpyaLPsYv7lBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370583;
	h=DMARC-Filter:Received:Received:X-Lms-Return-Path:Content-Type:To:
	 Date:X-Mailer:Content-Transfer-Encoding:CC:From:Subject:Message-ID:
	 MIME-Version:X-Original-From:Received:X-Originating-IP:
	 X-ClientProxiedBy:X-DKIM-Results:X-DNSRBL:X-SPAM-SOURCE-CHECK:X-MAIL:
	 DKIM-Signature;
	bh=UKP22uiopxBNjIQYIcCzpMv0mzM7yA2MhUN1xPWGh3U=;
	b=iElOWLY8ja58mJIVfhqpCU5UHDX77ccTuZ63LVEYctu9YCQWq4OYXDnRbsx4sqa+2I5u
	 cIC5zCvldoxTN1Lx+96c09aJ56RrqUFaik6Mmo/dGJjTgSUFZn9GY7WdFVgrxEguX5yg6
	 vlxPHGsAg6r1h7oHdptu1msJ8WN2BPQk4Mmy6ZDe2JU5hYmdfrgJu8Sr0pYaL3PfR0t4n
	 2GPbjggXHWGgcN7Q2kQvOLwHMrSXAdJICtdp8/fC27nkXvmbyHB5yMuhGVLlvcp76gmIX
	 X7Tk4gCKgeavUDhNB2RSJRHoLxzr7zf6vgWtwKH7FPDACkNG1x8hKoFXZ5KvSeJ0dHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=d-robotics.cc;
	spf=pass smtp.mailfrom=d-robotics.cc;
	dkim=pass header.d=d-robotics.cc header.i=@d-robotics.cc header.a=rsa-sha256 header.s=d-robotics header.b=eNoDQ+LB;
	arc=none smtp.remote-ip=42.62.85.75
Received: from spam01.horizon.auto (spam01.horizon.auto [42.62.85.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91823606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91823606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=d-robotics.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-robotics.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=d-robotics.cc header.i=@d-robotics.cc header.a=rsa-sha256 header.s=d-robotics header.b=eNoDQ+LB
Received: from spam01.horizon.auto (exchange003.hobot.cc [10.69.1.10])
	by spam01.horizon.auto with ESMTPS id 6B47nKV7016735
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NO);
	Fri, 4 Dec 2026 15:49:20 +0800 (+08)
	(envelope-from tao.lan@d-robotics.cc)
Received: from localhost (10.9.0.252) by exchange003.hobot.cc (10.69.1.10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_RSA_WITH_AES_128_CBC_SHA256) id 15.1.2308.27; Fri, 4 Dec 2026
 15:49:20 +0800
X-Lms-Return-Path: <lba+26b12707e+dd8985+lists.infradead.org+tao.lan@d-robotics.cc>
Content-Type: text/plain; charset="UTF-8"
To: <miquel.raynal@bootlin.com>, <linux-mtd@lists.infradead.org>
Date: Fri, 4 Dec 2026 15:48:39 +0800
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 7bit
CC: <richard@nod.at>, <vigneshr@ti.com>, <broonie@kernel.org>,
        <linux-spi@vger.kernel.org>, <vikrantyadav4802@gmail.com>,
        <linux-kernel@vger.kernel.org>
From: =?utf-8?q?=E5=85=B0=E6=B6=9B?= <tao.lan@d-robotics.cc>
Subject: [PATCH] mtd: spinand: Avoid encoding the plane select bit twice
Message-ID: <20261204074839.3822300-1-tao.lan@d-robotics.cc>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Original-From: tao.lan@d-robotics.cc
Received: from server-P1GENOA-D12-ATX.. ([58.250.251.58]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 15:49:17 +0800
X-ClientProxiedBy: exchange001.hobot.cc (10.9.15.110) To exchange003.hobot.cc
 (10.69.1.10)
X-DKIM-Results: exchange003.hobot.cc; dkim=none;
X-DNSRBL: 
X-SPAM-SOURCE-CHECK: pass
X-MAIL:spam01.horizon.auto 6B47nKV7016735
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-robotics.cc;
	s=d-robotics; t=1796370569;
	bh=UKP22uiopxBNjIQYIcCzpMv0mzM7yA2MhUN1xPWGh3U=;
	h=To:Date:CC:From:Subject;
	b=eNoDQ+LB4fUnocHI8kSkgKjecSwb1WPTAZzebXSLsoO6Q98KLq2g9V0Y/lt4sBBYl
	 aTnuZJAnbjil4pIjq1stmMJw7SB6RZ/DKLsOgS3CpHiHPhDn4iyZ/83m2Q+bPm3wcj
	 jWJtnwEQNze7wsXY3ZYsHLAttxg4JnzGqM89d24/6G4dJhY0rBw5Nl1sWrzuV12CuH
	 eCgnrTsSqmPQt+YBlVNhsg1bgnIzofDQ3NAx/ZP1+OolzR27FDm1xQ/jUkleDzfXqV
	 1oWYeayEKnCrun/BTw4hOLv3DrJ7WbcE0ubnd5TR/C3a/cpjGA+JQPF5JFvEN1Y8BR
	 MjLya7a/RTRww==

From: "tao.lan" <tao.lan@d-robotics.cc>

spinand_create_dirmap() already encodes the plane in each descriptor's
base offset. For devices with an explicit plane-select flag, the cache
read or write path also encodes it in the column passed to spi-mem.
The dirmap fallback adds the base and the column, so plane 1 on a device
with 4 KiB pages starts at column 0x4000 instead of 0x2000.

On an FPGA platform with an MX35UF4G24AD, programming odd eraseblocks
completed without an error, but the blocks read back as erased. On the
vendor kernel, removing the extra encoding stopped the whole-block
write loss. The tested device sets SPINAND_HAS_PROG_PLANE_SELECT_BIT
but not SPINAND_HAS_READ_PLANE_SELECT_BIT, so the read-side change was
not tested on hardware.

Keep the plane encoding in the dirmap descriptor only. Pass a column
relative to that descriptor to both dirmap helpers, as required by the
spi-mem API.

Fixes: ca229bdbef29 ("mtd: spinand: Add support for setting plane select bits")
Cc: stable@vger.kernel.org
Signed-off-by: "tao.lan" <tao.lan@d-robotics.cc>
---

Notes:
    OpenAI Codex helped adapt the existing fix for upstream, draft the
    commit message, and run local build checks. No new hardware tests were run.

    The Airoha-only proposal (Message-ID:
    20261130162743.12168-1-vikrantyadav4802@gmail.com) addresses a controller
    that interprets offs as a buffer offset. This patch keeps offs relative
    at the common SPI NAND callsites without changing the spi-mem fallback.

 drivers/mtd/nand/spi/core.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/mtd/nand/spi/core.c b/drivers/mtd/nand/spi/core.c
index e88374529..176fd8bcf 100644
--- a/drivers/mtd/nand/spi/core.c
+++ b/drivers/mtd/nand/spi/core.c
@@ -531,9 +531,6 @@ static int spinand_read_from_cache_op(struct spinand_device *spinand,
 	else
 		rdesc->info.op_tmpl->data.ecc = false;

-	if (spinand->flags & SPINAND_HAS_READ_PLANE_SELECT_BIT)
-		column |= req->pos.plane << fls(nanddev_page_size(nand));
-
 	while (nbytes) {
 		ret = spi_mem_dirmap_read(rdesc, column, nbytes, buf);
 		if (ret < 0)
@@ -625,9 +622,6 @@ static int spinand_write_to_cache_op(struct spinand_device *spinand,
 	else
 		wdesc->info.op_tmpl->data.ecc = false;

-	if (spinand->flags & SPINAND_HAS_PROG_PLANE_SELECT_BIT)
-		column |= req->pos.plane << fls(nanddev_page_size(nand));
-
 	while (nbytes) {
 		ret = spi_mem_dirmap_write(wdesc, column, nbytes, buf);
 		if (ret < 0)

base-commit: 14b6830335eb6d70dec7a235094d66c22d38eb07
--
2.43.0
