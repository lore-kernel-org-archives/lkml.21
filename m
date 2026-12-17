Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485089;
	b=r5H0G7/EjxeTlONIe+9R0VuysUDQYyxgm/rKvNnYmWiMUuxDIY05OLFLqCIjYaVzc8t/
	 As6cU7RbO+f2crrvMCZXWSoV8G/RejhLlAFBw196d1dAfOZKSS5Upbgd+oMbQDg58r83v
	 4MTKKvA4FFg9OmZPQOzeeLPlIZneoUUM2+DX5LJi0LKb7DEvYZcnc9jd4AMsma8WR0AT9
	 /wDwerso/X5xi2fQ8KhO+BnNGlsG/pT9yEXW55FyhqAVEfpMnkxhEcnrGZ8OKH7y6gwP7
	 KE57Ix9/ziaoAvJOvDEqn2eTus6XqV0T9ZelfXnRIPxq88LvAILWlMAI10gyFgnnmuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OzM8Lj2w+7t3T/YvJjBXxmdzDgXxiVua1duTNwT0HBA=;
	b=n3cSoPBSPkQDPVKHSE/PjejdULMaSi87Eimbr7QPjZDhOU9n+PJvhXVgwwlWgfwCVFBS
	 057y3wA2fofNynq7oizlINwYTzLViip7TNWIBJSx1rB68R1ofm7UZKixyBr8PR2sW/8l4
	 xhc0oOa1Wv3KBMTph8NAJshVwX9dybQ9w3kqsVcMz/gm+4oneVEm0kmV2FE0wAur6BGjb
	 zpbLlQEqYl15Qp5AAjcJbUZBND5RP6YKofRFkZdj86Le3r5X2jrl8AIkGh65F8KnDWr8B
	 tvbFVL9KLrIGP8nMQG1Zu9kBL1+P/09E9Pr6QjyZbts7zA8tu3x8GaX4ACuVIg3DqAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcXzyU1h;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC69606A324
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC69606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcXzyU1h
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1b5e3f5d364so30096c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797485088; x=1798089888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OzM8Lj2w+7t3T/YvJjBXxmdzDgXxiVua1duTNwT0HBA=;
        b=qcXzyU1hA1E2yTBo1lvBi6bFoiT02HxsmlhrUeSzCKdgcfEc7XPtVLLam16Bj51fR8
         f9peKoDY3awTrxHAUdIYdPkkWoDPlzvwZ8pgBnIe/z2OIBly2Q0wCQ8xseFOKtPBu4Hx
         C9s9w6rsCenQGODpRgrAY0AFJUJiQzyVGzD9EAwpWdG8PF5P8vOxrIzI4S5LsvOtyecS
         XDYy5hf4Xo3UuDH99JTta0uMKzj9bdi3hKu0N/8SVSibx8ZxIGCyjOJpD7EA0VBtwUou
         RA+XTjIasGkg4MvvovRzAZ8PbabZUfkOLum39RQPDzATrf6MU5X6RIgHZNg/tRcbiL5D
         ZWfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485088; x=1798089888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OzM8Lj2w+7t3T/YvJjBXxmdzDgXxiVua1duTNwT0HBA=;
        b=1n3T2v8f+vAYbkv/K2qin9+2p5r890JJoNUDejMWBOm5+yThl05OOH9jLMNJepUmSP
         cQsSJtJ82+Pus+1EkqS5ispfaFbrpBTAfL4gljbri4tRERTWjfVguCDjWQDprbjB+tAz
         cMOVI/rXlO/bg3+cPHAY+2x7uPshVITulUAJh5QsKPbf8+kLuBdHHGqccyeLER2FP5ZR
         sw4DLl60/cEBe+OhkoUPztRSCftDAnskNxpKwtPRMa48ZK3/Bnl9K6TZL+r5KBywAegy
         rh86H+VR6R166MiIEEOtFF1f9aXcBN85+lkySX0s24QnVzi3g+A4uIdzg95qtRm1QkQx
         dBCQ==
X-Forwarded-Encrypted: i=1; AL+hErH/E/M/LLyIFhd8Xj+E2nFCdR8Js4S/c0qmcs6/EqIwCyW+e9qYLr+5DS46riYuxefzUNLpfoGxI5g+TrA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP9HVIMFVyEovV8X0DdPPNEfolTKK6OxTWF9waavaUG0rQA9du
	jHNEc6w+MMASsnUL9i3TnX4BpUYRT9RmWPFmORgf08FpRZEbl9cX6HK7
X-Gm-Gg: AZFdTZeER0GBpmxJ7RM4U5P/SBwOa01HTH9hYc2/idRvoHZWeYQ0INB0/wInFS6wTjP
	rderpFU3IOixEFNlk0LHF6GBicRXVlMOag/lf9a/tm2bjErJuUSgKy9jy6FvD8qRNS/Zpzp6q2W
	xblJgDf15ykZvRZvNM7vaM12OE9Q1M8nvV9iHOlA2AV9ZZ91DQ4pYbI0ENwOFxKl7Fwm3bcVTjo
	QsgVlHjWVYS++YFaVhHFQVDrCSFIpvlsIsnJQNVD0nYLU8zSsVA/MitEfoX+Rm5jvztQ4pkf3wx
	qZ+39zDW+ERmi94J87KNBbQfjdxfwixnlwLBjXUdEwEjdQvo65HHt9T0m/pYQ1WGPBX4MtNSsVq
	VUOmHK3KObXJ9qSOkNwYEq1nfknhX7z5dZKPmtD24rD3nG6g0iyCeVzB3Fb+18s0w5KhPaiqmfR
	KeCinvnfnefv3d+1sNNAJchDnJeEpQE2KsjRoPerqIxUA41omcKR7p8y92u/3d8WsJ1MC2qqIPi
	FMLer+dFBTvqtp1G8gnxcA9pHqw0q4aawE8KOry+dPwCNIof57S56eA7mRJA4q1FAr+wvddJTcw
	Sid2f9FkyitUyUPjol4BhNfWll8QmcImvuWEZvDB4oiiW05XGHqF6OA+zv3AtA==
X-Received: by 2002:a05:701b:54:10b0:1bb:4ee3:95d2 with SMTP id a92af1059eb24-1bc0948e6e6mr704629c88.21.1797485087841;
        Wed, 16 Dec 2026 21:24:47 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm15636140c88.13.2026.12.16.21.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:24:47 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Brian Geffon <bgeffon@google.com>,
	Richard Chang <richardycc@google.com>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] zram: fix bitmap size truncation for large backing devices
Date: Thu, 17 Dec 2026 13:24:42 +0800
Message-ID: <20261217052442.223608-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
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

backing_dev_store() computes the size of the writeback bitmap in an
unsigned int, but keeps the full page count in zram->nr_pages, which
zram_reserve_bdev_block() later passes to find_next_zero_bit().

With 4 KiB pages, a backing device of about 128 TiB or more needs a
bitmap of 4 GiB or more, so bitmap_sz wraps and a much smaller bitmap
can be allocated.  Once the bits that fit in the allocation are used
up, find_next_zero_bit() scans past its end and set_bit() can then
write there.  With a 128 TiB + 1 MiB null_blk device as the backing
device the bitmap is 32 bytes, and writing back 2048 pages triggers:

  BUG: KASAN: slab-out-of-bounds in _find_next_zero_bit+0xe4/0x110
  Read of size 8 at addr ffff8880100871a0 by task zram_bitmap_tes/310
  Call Trace:
   _find_next_zero_bit+0xe4/0x110
   zram_writeback_slots+0x5e0/0xee0
   writeback_store+0x785/0xdf0
   dev_attr_store+0x58/0x80
   ...
  The buggy address is located 0 bytes to the right of
   allocated 32-byte region [ffff888010087180, ffff8880100871a0)

On 32-bit, BITS_TO_LONGS(nr_pages) itself overflows when nr_pages is
above ULONG_MAX - 31, for example with a 16 TiB - 4 KiB backing device,
and the computed size is 0.  When the size is 0 (also a 128 TiB device
on 64-bit), kvzalloc() returns ZERO_SIZE_PTR, which is accepted as the
bitmap and dereferenced on writeback.

Compute the size in 64-bit arithmetic and keep it in a size_t.  On
64-bit such a bitmap exceeds INT_MAX, which kvmalloc() refuses with a
WARN_ON_ONCE().  The size depends only on the backing device chosen by
the administrator, so pass __GFP_NOWARN and let the store fail with
-ENOMEM when the bitmap cannot be allocated.  This also removes the
warning already hit by devices between 64 TiB and 128 TiB, whose
bitmap size fits in an unsigned int but exceeds INT_MAX.

Fixes: 1363d4662a0d ("zram: add free space management in backing device")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Tested on mainline db76e4b3b62c (v7.4-rc7+), before and after this
patch, in QEMU.  Each case writes 8 MiB to zram0 and writes back pages
0-2047.

x86_64 with KASAN, null_blk devices created through configfs:

  backing device         before                       after
  64 MiB, memory_backed  writeback, read-back match   same
  4 TiB                  writeback of 2048 pages      same
  64 TiB + 1 MiB         -ENOMEM, WARN in kvmalloc    -ENOMEM, no warning
  128 TiB                GPF on ZERO_SIZE_PTR bitmap  -ENOMEM, no warning
  128 TiB + 1 MiB        KASAN slab-out-of-bounds     -ENOMEM, no warning

i386, loop devices on sparse tmpfs files:

  64 MiB                 writeback, read-back match   same
  16 TiB - 4 KiB         NULL dereference at 0x10     -ENOMEM, no warning

The (u64) cast does not change the x86_64 code of backing_dev_store().
The patch also applies to mm-stable and mm-unstable, on top of "zram:
fix quadratic writeback bitmap search", with line offsets only.

 drivers/block/zram/zram_drv.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index ab064c84b092..743234176b9a 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -729,7 +729,7 @@ static ssize_t backing_dev_store(struct device *dev,
 	size_t sz;
 	struct file *backing_dev = NULL;
 	struct inode *inode;
-	unsigned int bitmap_sz;
+	size_t bitmap_sz;
 	unsigned long nr_pages, *bitmap = NULL;
 	int err;
 	struct zram *zram = dev_to_zram(dev);
@@ -773,8 +773,8 @@ static ssize_t backing_dev_store(struct device *dev,
 		goto out;
 	}
 
-	bitmap_sz = BITS_TO_LONGS(nr_pages) * sizeof(long);
-	bitmap = kvzalloc(bitmap_sz, GFP_KERNEL);
+	bitmap_sz = BITS_TO_LONGS((u64)nr_pages) * sizeof(long);
+	bitmap = kvzalloc(bitmap_sz, GFP_KERNEL | __GFP_NOWARN);
 	if (!bitmap) {
 		err = -ENOMEM;
 		goto out;

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

