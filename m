Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366239;
	b=n0h6SdfE5onCK29dr6nLybuaLM63K5pe6r8hozi/FW/Tc1AeCJj+Hdfxqfd9OzGinVPR
	 fyO4ruDUVmzjeaWZu+J6o/2Ux7x5VwRQ4ALZ0aXCk5W/BS5MwEeej3SpngNAIcMw1DCLk
	 8FQ9JpRkpN629cuN6eydudZQ40HVKbmzB2Nl0phseaP5ukC4Sj0YVeuf14lDl397ABmC5
	 VqubhDB683b8biyPuqr60h5iz8S6pBhwP2CP8lt5/fEcwTFZWh65chgd6QPVwoeqJpkjm
	 8UfUjMq0makO8UEyOS9PUNpgulGTJEmNG7SW+mqiGV1CrP7XjRS6bLYfmnq6zc7GiMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366239;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=G+FMO85W8zR3COXPfkL+xT5p/mEKUV21NJxaLYjq18c=;
	b=xfqp2tBOHEzvUdwJnhSEEEEXFC7+waQjEM26kMfwsnQ/Gbfv2TmXitFWByVYRUfKjh5s
	 OsRI2rzvX/UGJWLA4iwKHMm1r0Fmdbq5nLhowNQl9m1p1mQNmYiyOS4Gf0zZ+R1qxz4FF
	 05eEujwJXUv3JU4AB7Jd554Fj+W46z6QypEPOK8qD81HTPVYDK0XueHYnw/cmeH6TOT03
	 t4bpUGWOiOuwmSGlaYcZ0Kr+qDqW0o3IZr6ziH0rKFqCx8J19ujMYWtyKVVASV87H5W3M
	 i6BdrOLZe8+PL8ORAsl385FsWg3OF1fCv40uy8cbAVNYvVPHmrXoJlPa7VyszA6lMjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lV8ZzpUV;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2EE606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B2EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lV8ZzpUV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=G+
	FMO85W8zR3COXPfkL+xT5p/mEKUV21NJxaLYjq18c=; b=lV8ZzpUV1/5gMVogqh
	CuUpYnU3vStGJmsa3vYDDS9QToT2rwKvxwUkTYJUdoBajvkfJDmmQEhQfQSEYb4W
	BVYcaAjr3DZH1vqgqEc3AgFwbBQJWl9nmJ9JfD+UVHwJtTYduBNddaBG3rFiXOqd
	NiAvaW7bBCKJj7nYrb/8T4i4s=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgD3X1RSXxJrQqi8Jw--.12982S2;
	Fri, 04 Dec 2026 14:36:03 +0800 (CST)
From: "Li Youhong" <dayou5941@163.com>
To: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Li Youhong <liyouhong@kylinos.cn>
Subject: [PATCH] nvme: round physical block size down to a power of two
Date: Fri,  4 Dec 2026 14:35:59 +0800
Message-Id: <20261204063559.1044548-1-dayou5941@163.com>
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
X-CM-TRANSID:PigvCgD3X1RSXxJrQqi8Jw--.12982S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7WF15JF4UZr4rtrWDJFyfXrb_yoW8CF1rpa
	90vr4rKw4UWFyUua47AFW8Z3Z8tws093Wjva45KrW5Xr9Iq3s7GFsrGay5Xa90qrn8tw1a
	qF4qyFyrA3ZrWr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joGQDUUUUU=
X-CM-SenderInfo: 5gd103ivzuiqqrwthudrp/xtbC3RNL+WsSX1M54AAA3Q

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
Leave io_min as the NPWG-derived phys_bs so the preferred write
granularity is still advertised; if that is not a multiple of the
rounded physical block size, blk_stack_limits() will report the
topology as misaligned.

Fixes: 81adb8633491 ("nvme: set physical block size and optimal I/O size")
Signed-off-by: Li Youhong <liyouhong@kylinos.cn>
---
diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f4aa02869b79..952ecf7ec01a 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2137,6 +2137,14 @@ static bool nvme_update_disk_info(struct nvme_ns *ns, struct nvme_id_ns *id,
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

