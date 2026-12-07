Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636576;
	b=Nw2eZBxnDUroZ7HHPJX5WlCOjc2Cey+dsvCYgUu+Qy3QbsSGkZOPz3bGqgsRqlS0bj5i
	 k9AVpiVMZ6iInXsZYU9n/L9CRKcaM7MivQcRXSt8ODo3KlvFX9X4zrz+tVHxauMT8W6Nz
	 VCb7Y0OMYqr+oo7qrb5VfdJ33aEOGqxnEMm2lBUibVcu+TI4HNUOkLy1Jrq3+uFFKYg02
	 1YpcCy6ec2PcKagXERwQkNliDshyCJtslrGc+ggc4SCQiNoh9Aj+hl35JDtVw/cCL7qya
	 uRamehthEtSt6l1z3VNYVN7fKTPFRAcMzC1bRY26otlshBj4UOJBpHlrDs4PRKxwOiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636576;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gBNfBO9ztxEwUrqcpYa7FY9Fdw9URkOlASE1drvnUBg=;
	b=muW9YbAsMxIXiIWLdAsCtG06lKCmqGODEFVao6eG9WL6AdTBV3rHdmW6bkQM5WstxBYi
	 mSADgtpMRL9QCWwwE3UNNTiqkaOrgqdZXcZzURhSaQl9fRp5ccFEjPEyYwKwDTYbJYh9d
	 kMCxvy8h3WlHBYkL22i/LQNvdtsZ/RHTXGc45xORCdLHaL4RItys19sm8SWafQSh2WZUb
	 yIK3HJJvjik2rQtNNEBT0liuGDKYLN7Tcao7lHZt6uc/jY7REs40/Vcl5xPoYLOcHIoXI
	 T3Gws6KxRYtVO2uXYekl8AB59eF+siojiYbXhYAecyTSPARzPuRBZ9fcJEhQEHQ9ykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PnipYXqy;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06DED606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06DED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PnipYXqy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=gB
	NfBO9ztxEwUrqcpYa7FY9Fdw9URkOlASE1drvnUBg=; b=PnipYXqyjl27rXt31e
	7CPDeksFnyUjlMfGtdQCTXikVrBeI5CQLm8se/d16p+P+7Ua6XWHxjUpbHrSEYqw
	7KKG3lQrtz1OCdjyIkqgcdL4x/ZubV4GHD6pE0EoHgi8VU46N6suBhvWmhKeC5Po
	hpgUxLbri5mvscQp4xS+Thlk0=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHQ4FvfxZrtL6_KQ--.17460S2;
	Mon, 07 Dec 2026 17:42:09 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>
Subject: [PATCH v2] nvme: round physical block size down to a power of two
Date: Mon,  7 Dec 2026 17:42:06 +0800
Message-Id: <20261207094206.3060084-1-dayou5941@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:PygvCgDHQ4FvfxZrtL6_KQ--.17460S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr45tr1rWw17KrWDZr13Jwb_yoW5Ar17pF
	s0vF4rWw4UWr1Uu342vF4xZ3Z8tws3Ka4Fva43KrWrXrnIy3yxWFs7Gas8WFZ0qrn8Kw1a
	vFs0yFyFkF17ur7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joGQDUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3RFcC2sWf3GWoQAA3f

From: Li Youhong <liyouhong@kylinos.cn>

NPWG is a preferred write granularity and is not required to produce a
power-of-two byte size. Combined with Atomic Write Unit Power Fail,
nvme_update_disk_info() can therefore set physical_block_size to a
non-power-of-two value such as 1536 when LBA size is 512, NPWG is 2
(3 LBAs) and the atomic unit is larger.

The block layer assumes physical_block_size is a power of two: stacking
checks use bitmask arithmetic, and blk_validate_limits() rejects other
values since commit 1da67b5b1754 ("block: Enforce power-of-2 physical
block size").

Round the derived physical block size down to the nearest power of two.
Guard the NPWG multiplication with check_mul_overflow() and warn when a
bogus Identify value would overflow, falling back to the logical block
size. Leave io_min as the NPWG-derived phys_bs so the preferred write
granularity is still advertised; if that is not a multiple of the
rounded physical block size, blk_stack_limits() will report the
topology as misaligned.

Fixes: 81adb8633491 ("nvme: set physical block size and optimal I/O size")
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
Changes in v2:
- Guard the NPWG size calculation with check_mul_overflow() and warn on
  overflow.
- v1: https://lore.kernel.org/linux-nvme/20261204063559.1044548-1-dayou5941@163.com/

 drivers/nvme/host/core.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f4aa02869b79..9ebdeb14ad51 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2124,7 +2124,13 @@ static bool nvme_update_disk_info(struct nvme_ns *ns, struct nvme_id_ns *id,
 		optperf &= NVME_NS_FEAT_OPTPERF_MASK;
 	if (optperf) {
 		/* NPWG = Namespace Preferred Write Granularity */
-		phys_bs = bs * (1 + le16_to_cpu(id->npwg));
+		if (check_mul_overflow(bs, 1U + le16_to_cpu(id->npwg),
+				       &phys_bs)) {
+			dev_warn(ctrl->device,
+				 "nsid:%u ignoring out-of-range NPWG:%u\n",
+				 ns->head->ns_id, le16_to_cpu(id->npwg));
+			phys_bs = bs;
+		}
 		/* NOWS = Namespace Optimal Write Size */
 		if (id->nows)
 			io_opt = bs * (1 + le16_to_cpu(id->nows));
@@ -2137,6 +2143,14 @@ static bool nvme_update_disk_info(struct nvme_ns *ns, struct nvme_id_ns *id,
 	 */
 	lim->logical_block_size = bs;
 	lim->physical_block_size = min(phys_bs, atomic_bs);
+	/*
+	 * NPWG is only a preferred write granularity and need not yield a
+	 * power-of-two size (e.g. LBA=512, NPWG=2 -> 1536). The block layer
+	 * requires physical_block_size to be a power of two.
+	 */
+	if (!is_power_of_2(lim->physical_block_size))
+		lim->physical_block_size =
+			rounddown_pow_of_two(lim->physical_block_size);
 	lim->io_min = phys_bs;
 	lim->io_opt = io_opt;
 	if ((ctrl->quirks & NVME_QUIRK_DEALLOCATE_ZEROES) &&
-- 
2.25.1

