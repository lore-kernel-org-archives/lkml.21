Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951218;
	b=nQUgSwTJys1AC+tDDQXB7qGIF6udC/r6crDeG8cprEl9mivd2wxc6lhNUP2VKaijXJOO
	 j/XqTkX/l9X5xMS84+QYP8+41s2NkP5aIE+wrRRivHznZ51mZPw5mvsEfeOoTOg2a7iBY
	 +o60PWaVRXDSr6RUjjHmoJJwvv7PZCApOYi0hXZBaZNWSTU4TSbCxGVsSx6w58uLW9I/v
	 xgkRybxP5y6cJ7C5O4022HBSUBWS2Go/FX38i8eV8gKXDD9GsYSmGQgUshZOOwdqypWOx
	 Z0Jl6VHj+BRNf62QGE/zojLvbAwbHr1+MQdPWQQdgdYHhEtbNAR2Wt+qfUGBHiIgGyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wNeWkKJ5CsyUpUoqyo2clJWBoDMNPPaxe7wPypvrFic=;
	b=i0TRTC1nb39buqsr6utSSKK4cPfw36SpHZY1qqR3VDIJeBPaWqK8qVnC+rX77Do9Mngn
	 qjB2xVCDlks7T7jrMVrVZ5IozRMlj6Avn9PtKMlu2Zlw23Dh/g2U0plHd5t9cf+kvqJ8O
	 7tsIB0ayiu+6a+/ZrpguLbQEYD+UlvY/tm3kRk7MZ4n6FMC3dfKguN4nWel/dwiZoPDnq
	 +pMWGpC/rrLlYGa6PkqohHAwmYMf+ZY0P3VYVRDYXzTDDMyME4lQNM81Jp3TTS9tZZi14
	 LWqg0/u2BXsn3QFUSE2Zn5Pk+MWtMlA5p+ZhWdKls2wJwEfQFSIGSH6JMEKbWRKxa3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=L4r9nJrU;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7369606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7369606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=L4r9nJrU
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4cd576f2aso3359777b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 17:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796951216; x=1797556016; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wNeWkKJ5CsyUpUoqyo2clJWBoDMNPPaxe7wPypvrFic=;
        b=L4r9nJrU5A1R+ugRBKlMcfECNWSua3kOpHqwNp6PHqyLaPBw9Ddkj3nt9s4pofhLxp
         oIVMmPnlzrEOVbjHjY4Kvc/kTA+wseVE7VPGtgRukizMevQjNMqN78oIFffa7RRbE1Mi
         5aGDXC0bMog2ehro3EqmhTwnS1yYazivpvhLQknDPvH9VkLfJNnXxrzMhT0j3D4s0lDL
         YAkKS/I4ymGe8x5hxhbfTgJgbcwJ5ZmOP8Ait89W9qGPCdXt3rlZGCViRV23Q4rptU9P
         JB7IcvqLN7rAzOQLZjHdiTBb4JC7E4k9PrKZJZbQG1NZA16JEpGWCvD4PdcHDPPqmF0h
         hN+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951216; x=1797556016;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wNeWkKJ5CsyUpUoqyo2clJWBoDMNPPaxe7wPypvrFic=;
        b=z8RmoUAj/dTQ3HJWXNULM/hhl6pP16x4e4SX0EB28ROa4U6eOFRZthWKI+oNFRGdpj
         xG6AOQM9e3PGrYYl7088sorRaK+Mn/td8euYN7ATE9d6vNwlzU8xjt6I+JeHPtoEZ6ZL
         u57q0tpzarvsGQiFUZCT8sBgCrRB7KYOhpHzARWXE5lbvQoPh/L0VmTyS14uYtzv1Ycz
         1sWtP2z8GlPZtuuT0DvgoO7M1pBDIaF49N2mWyVbXsrCyD4xdcc/d/oEZH1NNd7wU86k
         8Ks6Zyn5gLnoU7uZkNjsxCSpi1w6F0Y8YCLJUSDNH6RPTZch8SVsdgC7x1ixOinhb3KT
         hx/A==
X-Forwarded-Encrypted: i=1; AL+hErFZiagHDq5kpgK3esQHwKDKQkdd4EogG5wQoJY0Ey/Q2oypbu3V7tfDmUMS9oLL23y5PJr+/FCpwXmh8uw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8y8lVc1MmZ9zeCZF44uK6981567b5HRGOse+UeLHMc5JgTt0S1
	FogBJ++5JEZce8edqlnYrMcdY1vPuI9y+McgfpoQzdUNgnyXF2IiZcz4+LooMs3/ouQ=
X-Gm-Gg: AZFdTZffeKMyzbaCL74G6+MOHzE5A441w6yDKBv+KIXI718ViPoVIjRFwub7WEDImW/
	6/ILqJ6rOrEh63gg+B7FEHCoy8EmAo1lnnPxgMuzk1IxdCXCkleghf9XsAWi4sUPuCXGDoQK1cI
	FNonfNKvDa/WO79nA2YjpPLyQ7+hNN93r6UjnFp3P84r3dDwFq9uzEWqTMClEF6KgDrGcbLejx/
	6d9fD2gUTybNoSjmt3z4GAkGvam6KJDBW87EiRWNiMKHN9vOp1S4X7ddFPH1K7zwQM4iO9y9G44
	vlCbKbfmp+8OVVJcvzY21gjjK++SbXdl57DOrjgrMDR8aaZa8N1LudN0PoVXLwPKLLr4WR/tMiH
	7y8Lq+DVAhQbZW33E0LkalR9zvmb3XZR0d9SjBh+7Ek8im0buY4mGAs1YTM/+2hYTsCw/VdVzGa
	rL3ftIZ/QXb2qeq1yr85JoE8qTjS4sblji4EwMzd2RXzYpfZVsZnMenb9MyQB19hLLGAPlJhoEw
	YnMUIigROAFz1eWHoDIooWyRYDRt1MoETe22tUefl8KaZ30rs/5dtxgE8zeuKbSUDYOXTw6Mw1T
	jIiaU6mltX5+eWN6EY3DkqlP0zihzK8vDOHYFw49KrZzGHPtYw+6hhbst3cPTvUB5UtVU3CeUBA
	153RNe74HOLZAfRxsDlABOgf6z+hNfpXYHEcQhe0j6G9pB60xijTZaPQ6p0TDeMvGXfifSHI=
X-Received: by 2002:a05:690c:3512:b0:8b4:dba5:f101 with SMTP id 00721157ae682-8b75eb32cd2mr5896097b3.52.1796951216686;
        Thu, 10 Dec 2026 17:06:56 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:83bb:3d9c:7968:6970])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm3744427b3.40.2026.12.10.17.06.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:06:56 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com,
	hch@lst.de
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	brauner@kernel.org,
	linux-xfs@vger.kernel.org,
	Viacheslav Dubeyko <slava@dubeyko.com>
Subject: [PATCH v6 07/11] hfs: don't flush mdb_work from hfs_file_fsync()
Date: Thu, 10 Dec 2026 17:06:29 -0800
Message-ID: <20261211010633.502503-8-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211010633.502503-1-slava@dubeyko.com>
References: <20261211010633.502503-1-slava@dubeyko.com>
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

The xfstests' test-case generic/113 triggers the warning:

workqueue: WQ_MEM_RECLAIM dio/vdb:iomap_dio_complete_work is flushing
!WQ_MEM_RECLAIM events_dfl_long:flush_mdb
WARNING: kernel/workqueue.c:4043 at check_flush_dependency.part.0+0x1e3/0x4a0
Workqueue: dio/vdb iomap_dio_complete_work
Call Trace:
 __flush_work
 flush_delayed_work
 hfs_file_fsync
 vfs_fsync_range
 iomap_dio_complete
 iomap_dio_complete_work
 process_one_work
 worker_thread

The completion of an asynchronous O_DSYNC direct write is deferred
to the superblock's s_dio_done_wq, which is a WQ_MEM_RECLAIM
workqueue. It calls generic_write_sync() and, as a result,
hfs_file_fsync(). The hfs_file_fsync() calls flush_delayed_work() for
mdb_work, which is queued on system_dfl_long_wq (!WQ_MEM_RECLAIM).
A WQ_MEM_RECLAIM worker must not wait for a !WQ_MEM_RECLAIM work,
since that work may never get a worker under memory pressure.

Make hfs_file_fsync() commit the MDB directly under mdb_lock,
in the same way as hfs_sync_fs() does, instead of flushing
mdb_work. If mdb_work is still queued, it runs later and finds
nothing to commit, since hfs_mdb_commit() tests and clears the dirty
flags.

cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
---
 fs/hfs/inode.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index 388fe24bf093..d0a404f05fb9 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -855,9 +855,21 @@ static int hfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 	/* sync the inode to buffers */
 	ret = write_inode_now(inode, 0);
 
-	/* sync the superblock to buffers */
+	/*
+	 * Sync the superblock to buffers. Commit the MDB directly instead of
+	 * flushing mdb_work: fsync can be called from a WQ_MEM_RECLAIM
+	 * workqueue (e.g. the direct I/O completion of an O_DSYNC AIO write),
+	 * which must not flush the !WQ_MEM_RECLAIM work. If mdb_work is still
+	 * queued, it will find nothing to commit.
+	 */
 	sb = inode->i_sb;
-	flush_delayed_work(&HFS_SB(sb)->mdb_work);
+	mutex_lock(&HFS_SB(sb)->mdb_lock);
+	is_hfs_cnid_counts_valid(sb);
+	err = hfs_mdb_commit(sb);
+	mutex_unlock(&HFS_SB(sb)->mdb_lock);
+	if (!ret)
+		ret = err;
+
 	/* .. finally sync the buffers to disk */
 	err = sync_blockdev(sb->s_bdev);
 	if (!ret)
-- 
2.53.0

