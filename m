Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429360;
	b=T3epMCf2pN85IqTJHb5Cm0Y81nFBaNKEiOSo1cS4GrA3gNVOR1rJP1oHdo5Ws+73Wf9e
	 OHdnPdpb1kgHj+OQYPXKLBy7bdkRxmXL/5AlkFCMciirzEBXUCD+ZygY+zCi5L1jDHYme
	 qvpI4Ph5yHaAXqps7FzQWY2J1AftYyZPlYZUr2UMiDIXlmcFkZarIGk0PIMp6rAOlNNDs
	 Bj9thGRQVQbiq4gnnUDU5zSHo0f5kk+wvDLn5FTev3p9tlYahoT/QwHXaunvx6WjP9198
	 j6ugBkTdLgsNzFStJ0lxZz30YNnvV0+05oELsd/g9O7pxXNFtgOKgV0wMHYJppQRyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Did7M5YiEAJUUFUKSSvw0quD48Cy+pKEAL8+2iWKrVk=;
	b=G+UXwHID8+xXdBKC6w+1gdpVjo1ux1N9OLncpBFYKa3isvyNB8r/fzIPkOwo8WORE4kY
	 hZVUJ4ayd6oPl/yo1GyAUWbHeXqUOYsEukVIqC/o3fZBWKgkF8YxfU+xxqfD23MI4dRUv
	 F2VaiiH0eczPPPeHYZ1yABQiQooMwr9SDGgPiHmlCOPdNCOH3+oNP2dNXq88T6SyCb+Cx
	 8HQ9nATyfC9O+fU9P+CXzvRyKpOg2KRh7Qcla1Jub8qMlGxBHfoRrwffqRE2F0Vc2BQF6
	 dAK+gf7/dCECkgKuOAVJ3rLoiv6glpgF9TzE71xD5lk/qiQuJ4ziRrKjk/kZvZU+alg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zG/VX+Ym";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88928606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88928606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zG/VX+Ym
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0326b7c07so1745455ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429360; x=1798034160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Did7M5YiEAJUUFUKSSvw0quD48Cy+pKEAL8+2iWKrVk=;
        b=zG/VX+YmyzSfyNW77SnQMFI/DTq4QgVFGCATG6f4fmcX6Ld4KMeI9F+YbhojtOz88U
         dOSXBAnX4rmLTlO4XRGJlwG7diqtxiuSuliNaI3ao6uqVjsVyc919ySI5yHj3KFvKX/C
         +QvoLVr8Iv286nZ2wIx0HZRMdwT41jrQvhiw2ww3QC1NmsICGJR1zlriS6GAhJ9IJDSy
         VQXRkdp/J7Asne3cLO4VVxcR/EZ/fDsxJutr1mKFpEQkmJ0uIuwisZW05bKnzHOads9M
         9r2yEkFR47F1BjC0oRPgbqB+1FUAv3LV5E3EcJGHuMSQZQLDr/vS3L57jaSIrvjAdbnZ
         u/RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429360; x=1798034160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Did7M5YiEAJUUFUKSSvw0quD48Cy+pKEAL8+2iWKrVk=;
        b=tRNnSr4YTDDKCC+eftHfwsMOcWF1WhRbWBmpyFimxR1oD+6nUt6UqtID45qLmD9pn0
         GEEvYM8Sp7XJMfxmr73IQdt5lVVU0q6T6Z8U35kZV5ldKT0ppzjUXq7K9PHhfo4dYtRZ
         qZyubVplOK4aM/Oc//AYA/W605fBu0f2JmLkLNLAcDwO3AH8PHoLB4uuMEDEaLUMR4o3
         cnkae2KKCuNF/nU9RvIX/3Wzg/AWrjAmaoHn31+k43ekbm/29dxgc3BxLicDPo69hhRX
         hNkM6DrG9OUqlbXpqOUQ8NKgX74YyiNdQetEkHTB1jn6MFgSbMjzwhomByOKGUpazwrk
         bpMw==
X-Forwarded-Encrypted: i=1; AL+hErH8SKnMOw0rehU50yPPwo7g8ANUzp0x++bSx7SwCJOMTyPxH4aQc1QrTBdh5un13uZC66tAFW1fIpwg/f8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGX42TBvo0iAKubzyh9c17H7CY9QUWpHNQ4T3ze2GslkzyW8/4V
	go5K8x+Bn3mupsG35+MoUBVojtOWn227OqzMXfHqeRk6spjVs9rc9oo5
X-Gm-Gg: AZFdTZcufpmNWV6Y0cFDhUi9NwiZ0w+//sxVxNMTl6wrGHcUpS5Jje+GszCqw7reXZL
	VvvO2RFoNEl9YCZiomZykBCcIiwFO3m3JJ6xXIivBxmdcxZk3Bq0JQ5Q63F/ZeDi61QrmrwVR90
	aGcJjWEsilarNfN0xVdOHnTvqIR8ocpq4w/VHqVXZBiEbAXi7pXpCGGiV2m7hWRTMHTwHkt9P+l
	QASWXfKXgIkm2wT2/6jryAG6TcmKbi9G8YJeDnx7w5INtRqanX4xjF5r7lLit6I5CAUUIjjFsQe
	h8t+KzX3GqBd80RIlDA9nEv0Jz3i+cFZgXBlNcziCBl1DUkjtWnxBis5KGhOe5PfyT8n6T3fatC
	z9uqFZtmsucxyEg9kD3/KGgzsoWpLqv4RwAPYwx7t3pToBel9iI1ZSZPQBBQIFmagk9T3Pk/7HP
	7RUg6ZVvBvOJi9urhm1F+pwRwut/jITQX29DEklSYCP4pWT6w4Zxl4L4LxRBRWZouK5GUG+zwCp
	dHV4gCrLx4a8fSGaVJar1/E0HPm+uQVgibiqLCOhC7hCYUCzGmkHLQn40VyTFV6bWVKC3LQf4Va
	yZmZByBSreRX2FpmFcxW0qrMDdIvsv1iiQQqTmqa8X8o/jyxGwWp9uzxsayUqOLc2IOnrhXf2OL
	008QnAQ==
X-Received: by 2002:a17:903:2cf:b0:2dd:b95a:e1db with SMTP id d9443c01a7336-2f51f245806mr40250575ad.3.1797429359774;
        Wed, 16 Dec 2026 05:55:59 -0800 (PST)
Received: from lima-ssd.hitronhub.home ([104.28.255.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm48601555ad.26.2026.12.16.05.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:55:59 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jens Axboe <axboe@kernel.dk>,
	Keith Busch <kbusch@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] zram: set dma alignment to page size without partial I/O
Date: Wed, 16 Dec 2026 21:55:48 +0800
Message-ID: <20261216135548.226368-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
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

With 4K pages, zram has no partial I/O: it reads and writes each
bio_vec as a whole page. A write stores all of bv_page, and a read
fills all of it, whatever bv_offset and bv_len are. The queue limits
don't say so. The DMA alignment is the default of 511, so direct I/O
from a buffer that starts 512 bytes into a page passes the block layer
checks and reaches zram as bio_vecs that start or end inside a page.
The write then succeeds and stores the wrong data, and the read
changes memory before and after the buffer.

Set the DMA alignment to the page size when there is no partial I/O,
so that the block layer rejects such buffers.

Fixes: bf8d08532bc1 ("iomap: add support for dma aligned direct-io")
Fixes: b1a000d3b8ec ("block: relax direct io memory alignment")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Reproducer, on a kernel with 4K pages:

  echo 64M > /sys/block/zram0/disksize
  fio --name=zram --filename=/dev/zram0 --rw=write --bs=4k --size=1M \
      --direct=1 --ioengine=psync --verify=crc32c --mem_align=512 \
      --do_verify=0
  fio --name=zram --filename=/dev/zram0 --rw=write --bs=4k --size=1M \
      --direct=1 --ioengine=psync --verify=crc32c --verify_only

Before: the write succeeds, and the check fails on the first block:
"verify: bad magic header 9f3c, wanted acca at file /dev/zram0
offset 0, length 4096". After: the write fails with EINVAL.

Tested on arm64 with 4K pages, in a virtme-ng guest, on Linus' master:

- zram0 reports a dma_alignment of 511 before and 4095 after.
- The fio test above with psync, libaio and io_uring: wrong data
  before, EINVAL after.
- O_DIRECT of 64 KiB from buffers 0, 4, 512 and 2048 bytes into a
  page, written and read back. Before: 512 and 2048 write wrong data,
  and a read into such a buffer also changes the bytes before the
  buffer and right after it. After: 512 and 2048 get EINVAL. 0 works
  and 4 gets EINVAL, before and after.
- ext4 on zram: a 32 MiB buffered copy and 32 MiB of page-aligned
  O_DIRECT read back the same, before and after.

io_uring with registered buffers still gets through:
__blkdev_direct_IO_async() sets a bvec iterator on the bio without
the alignment check that bio_iov_iter_get_pages() does. That is a
block layer issue and not part of this patch.

With 64K pages ZRAM_PARTIAL_IO is defined, and the new initializer
is compiled out (checked in the preprocessed zram_drv.c).

Mike Snitzer posted a patch that makes zram handle such bio_vecs
itself [1]. This one only declares the limit zram has today, as
commit 0d92a3eaa672 ("null_blk: set dma alignment to logical block
size") did for null_blk.

[1] https://lore.kernel.org/r/20260908163448.30841-3-snitzer@kernel.org

W=1 builds of drivers/block/zram/zram_drv.o with gcc for arm64 (4K
and 64K pages) and with clang for x86_64 have no warnings.

Claude Code (Claude Opus 5.5, an AI coding assistant) found this
while looking into an nvmet bug for me, wrote this patch and this
changelog, and ran the tests above. I reviewed them.

 drivers/block/zram/zram_drv.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index ab064c84b092..d8ac7c1489d7 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -3069,6 +3069,13 @@ static int zram_add(void)
 		.physical_block_size		= PAGE_SIZE,
 		.io_min				= PAGE_SIZE,
 		.io_opt				= PAGE_SIZE,
+#ifndef ZRAM_PARTIAL_IO
+		/*
+		 * Without partial I/O, zram reads and writes each bio_vec as a
+		 * whole page, so its memory has to be page aligned.
+		 */
+		.dma_alignment			= PAGE_SIZE - 1,
+#endif
 		.max_hw_discard_sectors		= UINT_MAX,
 		/*
 		 * zram_bio_discard() will clear all logical blocks if logical

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.53.0

