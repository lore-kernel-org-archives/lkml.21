Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936231;
	b=hJj0jOccdXTGru/5ngMseCxMxHrRFaAi79g68VjmG5LIUFOBAs+6NQQXMuLQBjSe5Xbw
	 zHfU5Zjd/FyC1g8JrCaPPYlBMOWB75DVLhX6/l86wio/aiknu69w1DEu5a/3f5MMU/sPF
	 tELuMmlritv5zN9lUQz4qxXJ6II8l0YOt8OySFdTW8f/MltVTNmsBTK1ZLHk+YeaRB0Gj
	 sJ9SSAzP9Xkdi3e7QoaHQO010layiR8q5k0o+XmGRUWPH8YnxvKrP4o5jqk1cXn0siBRL
	 T2zymw5+mzbMej48R3E2b3jAYFo9LqRerVIH6yttvSVP4nTC6u0ZllpoUbm2CpVo5+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936231;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tynnXD4lE+LZoEg51ZB5WXBv+SOxbwJhQSa2ydCHctg=;
	b=NuuPDoe8TvRU7xCDsvH+/hQkDda9VtHqk2bywLfDXdMzmRJvNJ/7gUOFyIQkMbhUXzM0
	 GRyu5rp86F5uTBYPjdsiRFmWcNYTUW0YqDnrBVSsc2Tg25m5TkMAVWTpcNndquJZwfGKt
	 2U4wtAT7MSqP+WUmf5mPh5WLyU9gnWbEu2Pg7BNycLtLI46lRbnPQOK8pBKUSPosbO8Am
	 v3PGDuHSft4uvmuNPvjnFSatTB2Q4rNsEltIhZ1qoZ2T9THptgh/29IH1nkAOoUoWn7iz
	 9REMH+ngt1b9hz6n9YdpjHNs+uIvjbnwJmkCYDARl5zqtgumgQo6n5+csD/3t5qrYdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=KCnb0PH6;
	arc=none smtp.remote-ip=115.124.28.2
Received: from out28-2.mail.aliyun.com (out28-2.mail.aliyun.com [115.124.28.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41F5606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D41F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=KCnb0PH6
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797936220; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=tynnXD4lE+LZoEg51ZB5WXBv+SOxbwJhQSa2ydCHctg=;
	b=KCnb0PH6VeZL5pwW5O4t/sDMdELo/VXem5yLDlkVIDFD+fT2rigw/4g5NATSxM3t9RARC/uARJUprMTqYU5i7DQl/QFxOYuo3Z4+T/o36kTceP6HoGAWCEFp2FiTPJUmAjnm8rKlJB7XbiZ0oa/JnvNGxKN9PE3GTi6ZIULOIPs=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1118331|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00744544-0.000401083-0.992153;FP=12420782588260533319|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kTXYkKx_1797936219;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kTXYkKx_1797936219 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:43:40 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Lin Qiaojie <linqj@xiaopeng.com>
Subject: [PATCH v2] mtd: rawnand: nuvoton: only check BCH status of configured ECC steps
Date: Tue, 22 Dec 2026 18:43:38 +0800
Message-ID: <20261222104338.96842-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

The NANDECCESx registers hold four 8-bit status fields each, one per
ECC step.  The number of registers examined (nvtnand->eccstatus) comes
from chip->ecc.steps, so a 2 KiB page with 1024-byte sectors gives
steps = 2 and a single register.  Only two of its four status fields
then belong to configured ECC steps, but the inner loop in
ma35_nfi_ecc_check() examines all four fields unconditionally.

Stop the inner loop once j * 4 + i reaches chip->ecc.steps.  This
skips the unused status fields and is a small performance improvement
for this uncommon configuration.

Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
 drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a285cd8fad6..b8b9314773bb 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -400,6 +400,9 @@ static int ma35_nfi_ecc_check(struct nand_chip *chip, u8 *addr)
 			continue;
 
 		for (i = 0; i < 4; i++) {
+			if (j * 4 + i >= chip->ecc.steps)
+				break;
+
 			if ((status & ECC_STATUS_MASK) == 0x01) {
 				/* Correctable error */
 				cnt = (status >> 2) & ECC_ERR_CNT_MASK;
-- 
2.50.1

