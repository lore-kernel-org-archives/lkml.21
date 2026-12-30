Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.77.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671806;
	b=eM+nsJWI0C8f9bxxQb4hOOgNktV8JguXpEiyAnK4KenN6uOF/1vTVhJrO4Pvatmwr5Jd
	 zF3FHLzCS1ZLwq0rMDwdG3JdHNRsGqJBFJ1zJO7FIZ9Co1Bb9COIRJ/FkwjxGCQ3H/GUW
	 kRTxaC0gJb1ZvWAMzWEhBR2mfcBpfab4Ef/4xvy0Z+O3TF+os8b8ZCfgXgxHuWk6ZdlhO
	 FrtlMzjJse7IeHcB33RF80tSrqJF/78l7L9+/74fSxJJ7QxWu0EGGlPYWPgJYAIn4w8kd
	 /OFjSQIk2pdInFu4BhbFChJQ8MDi+ylvtwOZyBWlz9LMq8Z1DILoXbEWnViVy0emzfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671806;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ZvEs93iB7o3y0HCd2xtbS5dU7JH4mAuqQ8HlR3OlU6s=;
	b=Tkqv/oSWZQkVoaqJeFOEzQJO04d+rPKi6H78dy2vhtlQszEDXSi94RfBjsJiL53boyEH
	 eYK3RJXILduLa2TasezPGSA6RDj275fy31FWEha07ZWbsrDzdz6O7YXQaBKoceSvrOVjm
	 SPtlQcemBFhmZQbbD9AIV2j0Phh9PyGgC1cJEho2WVqYlJ4hmTi0fcZP7QtcTkDVnLhYg
	 6Efi5dL37AuI4vnSm3atwLXbhI2bBnMUM6n8mEdAykQtoGpTvHKdPADlXMoagqE1KeahL
	 dvIjkNw68LozaybfdB2+pUKvcv7y4FyRE+IyrlO5ieEZT75BmOc7i484nOYOOUIkSWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cqZUWIUZ;
	arc=none smtp.remote-ip=44.246.77.92
Received: from pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.77.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84FAF606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84FAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=cqZUWIUZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798671806; x=1830207806;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=ZvEs93iB7o3y0HCd2xtbS5dU7JH4mAuqQ8HlR3OlU6s=;
  b=cqZUWIUZPXHhld5hGF5RcYBTfP5baNf3OCzIlQS6Lro5CLzr0QJhZ3tc
   YPpi6shk+d9sGcrlzQAoQU5WiWBUru/qrEP2m2M9TmAFjEGyKUjz91+tZ
   kLJVkhBxAKjl6Tzd3WDygkOYaWS01v5XgnLenlBUefBTXmgbbf6StEzMt
   DpBNhUVAyYuBjNadM1popSAOrMbWs7nRFgJcz+WWiQnvtUBL+ffrFB0FF
   /4OF2kWV2GlLqLqiDtaKJ/BgKuKendWayYGLDyMppj63ceZ5GnOKXwxvs
   dbsSb5NCrM3Hja/AWiP/RLDb6kFPNsV2ZKE63+ZN17MZcFR1qTaIaDk1s
   A==;
X-CSE-ConnectionGUID: q3af16qfRaaMIxCh/pKtoA==
X-CSE-MsgGUID: xrejl9bZRdiq9oHlEJriEw==
X-IronPort-AV: E=Sophos;i="6.29,136,1794873600"; 
   d="scan'208";a="38436165"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-004.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 23:03:26 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:22111]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.45.217:2525] with esmtp (Farcaster)
 id 454d0562-2455-4583-a3c7-8c999f3e392b; Wed, 30 Dec 2026 23:03:25 +0000 (UTC)
X-Farcaster-Flow-ID: 454d0562-2455-4583-a3c7-8c999f3e392b
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 23:03:25 +0000
Received: from dev-dsk-wanjay-2c-d25651b4.us-west-2.amazon.com (172.19.198.4)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Wed, 30 Dec 2026 23:03:25 +0000
From: Jay Wang <wanjay@amazon.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger
	<richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
	<linux-mtd@lists.infradead.org>
CC: <linux-kernel@vger.kernel.org>
Subject: [PATCH] mtd: mtdswap: parse a copy of the partitions parameter
Date: Wed, 30 Dec 2026 23:03:23 +0000
Message-ID: <20261230230323.3316-1-wanjay@amazon.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The partitions module parameter lists the MTD devices that mtdswap
should use, for example partitions="1,3,5" as the parameter description
suggests. mtdswap_add_mtd() runs once for every MTD device and parses
the list with strsep() directly on the parameter buffer. strsep()
replaces each ',' it passes with a NUL, so after the first call the
buffer holds only its first entry and every later device is compared
against that entry alone.

As a result mtdswap attaches to at most the first device in the list.
With nandsim parts=64,64,64,64 and partitions=1,2,3 only /dev/mtdswap1
is created; the swap devices for mtd2 and mtd3 are silently missing.

Copy the parameter into a local buffer and parse the copy, so that
every call sees the full list. With the change the same setup creates
/dev/mtdswap1, /dev/mtdswap2 and /dev/mtdswap3.

Fixes: a32159024620 ("mtd: Add mtdswap block driver")
Signed-off-by: Jay Wang <wanjay@amazon.com>
---
 drivers/mtd/mtdswap.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/mtdswap.c b/drivers/mtd/mtdswap.c
index 92e38ece8931..282707953d6c 100644
--- a/drivers/mtd/mtdswap.c
+++ b/drivers/mtd/mtdswap.c
@@ -1335,6 +1335,7 @@ static void mtdswap_add_mtd(struct mtd_blktrans_ops *tr, struct mtd_info *mtd)
 {
 	struct mtdswap_dev *d;
 	struct mtd_blktrans_dev *mbd_dev;
+	char buf[sizeof(partitions)];
 	char *parts;
 	char *this_opt;
 	unsigned long part;
@@ -1342,10 +1343,16 @@ static void mtdswap_add_mtd(struct mtd_blktrans_ops *tr, struct mtd_info *mtd)
 	uint64_t swap_size, use_size, size_limit;
 	int ret;
 
-	parts = &partitions[0];
-	if (!*parts)
+	if (!partitions[0])
 		return;
 
+	/*
+	 * strsep() writes into the string it parses, and this function runs
+	 * once for every MTD device, so parse a copy of the parameter.
+	 */
+	strscpy(buf, partitions);
+	parts = buf;
+
 	while ((this_opt = strsep(&parts, ",")) != NULL) {
 		if (kstrtoul(this_opt, 0, &part) < 0)
 			return;

base-commit: d9b68b04256078f8918d9f6bfeabcc85f98aa83c
-- 
2.47.3

