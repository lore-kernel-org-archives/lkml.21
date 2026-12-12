Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073557;
	b=j3s0t4PCRzxNATBAMXqwZ64oA/vgFwaXXg+MuozP1be8zohilwaXrj0iDhUcSwSm1FCz
	 wWcFaK2Ik716tbYD1onZ8X4ESYck785FzIiiu0q86F0SU0Lxf6Bb8ERC3lfgc9d7/0JtQ
	 mw2K7z0YoIz+14J2f4nTLcxb4r48U11FW53jBTZF1OmhE9ZutWq/l/HHbqmrmhkJxbRUl
	 Mo8tGjvG/fuSzKxuvSCkEBYoT8JJHc939rTe/IGTxEFSUrYG3M3wfwCygyZtROHOPSmOJ
	 iNVscIiOu9M9DXdOXeiIWO3XR0unV+OsVTJbCi3CJbp8u7rWMmbjfrMB+Ptu6/ek8GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t8iP2qAw+rD5TuQLVNdo4l9tKeHjroZde7fISiLfqJo=;
	b=0SsXdlXZBKxv25Ju/1MVd+N3SU4cAFAVnBnCtUbdp1Hq0XoEfIl/5sLea7NYIbizwXrM
	 SxfyGGclAc5uQdMjNE4m8znJ5e1S0PMzZPf8TNXuMy8+BQmfIP28o7nNeSdO9vM9Zaz+L
	 GdBH+Lp9ilsTuG/NZ3Ilnh5oHD5s+6C117WXm1w40ISitqVN+JMQaPE/HX6Bz2rdAuz4Y
	 waXQR/KD1Py279TG//HNciWJNg4t+S4EoeGzvjieJwpeT4SiZgXF3IKEulkLZBvXhsPzu
	 0ojDonxNglRe3FjIvlVi3lcex3UpmisGcbecsHX1qJtCfBOIXR0r7FI16WwLyOzbazQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+9+l+xw;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47DFA606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:05:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47DFA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P+9+l+xw
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso7901475ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073556; x=1797678356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t8iP2qAw+rD5TuQLVNdo4l9tKeHjroZde7fISiLfqJo=;
        b=P+9+l+xwY1FRYM6uERPymmMitGKdDBpiEJuN2yCGavG7Fy9n4zqJIeAlanJHI3HuqA
         FGzEq6zLHUQsKzq2ksrbTv8e5i5tnUm9KZgBbN7VBfdlOaSx8GVvgzHgIQkKWj9+Eddk
         q0ybyh5wmM1KlDykDeYk+h9QVMVzD8hJW94hSnCoILaF/PSTY2gitbVeoD363VGP++ir
         PFEps/LlMAUq5qqy0/m0UulBt5R0ZloXoLjyJSWajltR2kQtfhcTeH2HdNy1bz5BV5J2
         scYF80c8XOULUCv8IIPrBc+nttzRV7MFOCK5sPGBp586NZz9RxVG5+34Wr/3oEHx82mV
         VffA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073556; x=1797678356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8iP2qAw+rD5TuQLVNdo4l9tKeHjroZde7fISiLfqJo=;
        b=xR9YuQrRIlFNMQ5wx7TgNET/2bEKxDWPbdFQljmSOtS15v98avqBXF7CtUMVPNQnrE
         zbnkmE01+gBqZk0XoR9I378QTVM60EUayTUHrVmI33M4xQac1Vfn5DUDyZ+qtlmlQ0vj
         814QJjny0hWO2kJtQhW2L6UWPp25/ne7MqhtZNKU50fblkOLKGtWExfmxVNhrGgrXUSr
         tke0WFSeh66k87O4vWz3FvOhN2IOaciLm3ociRFldl4ae2GF5bCPxkh2Mo+yv1HXJk21
         hMgJrAwr2r4dMi8MoPSW4t/lPwYxaJNIwUwT8cFBTFwV+lq6MW04BxQWGmy+fDPR0F8g
         91qQ==
X-Forwarded-Encrypted: i=1; AL+hErGyCDo8MSXs8GqrrZ2znaWisb3C8LlfuZQkMKQr8pK5mCNNRCbj2O9630u8xKA6ZEXItYb5ga4B4kh603c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0OvnhBf5I7J2uaEt0+uLhstRxIKRRtEYXSijIkw3ijC3lENM2
	AUtMnAcHEGvuqL9Vhrcb61prEJ/ws1JqLdbPAsTBOAchuyCxMyJnIgK9
X-Gm-Gg: AZFdTZcJyNHSiLYSxzLL/mt3+v7j/TDxcg2S2n31RGMHKZWU4K41VYPTpAuJg6X1pGX
	ApVs4sz1IS4X+aFDPaCfg7pJ+6Kg7z4XB7Igquxy3/FOhqM77VzVvzMqN8wU0qmIL2Z837U0f3U
	OwOkK05/On858A+Lxhv9EeQb+tXJSznsm4ABKecCmUZ+vidWB8VEW+HZmhWBw+eCwWapdsf/KDC
	xupRwlbNz2AJKPkC0tuBau7l1+zIGa3AzMI1YtQk6w9/fmbrDmXzxmZhMCh3Yqj8TetPPqNnO0N
	VfFVFuzYrfQ6OZhm2/0qKK/PmjVcoebGA5YQQdcKi1+GIa5Fx61/WmALXMfVFnMJatqEd3LCc8H
	fR9xVG5xmn/a9zP6n3TUczmET3fXKBtVLdnUzkkrEL3yYH+iOVwLZy7LL2Ho76Zuget7vnM9MW2
	gVJdG7zqrVd2VKNtaJr21Ke77P8/xp/FMZo8SCJJtUXIFqb4HbnxSTOvkuLqznx32YKcZgZtWt+
	gJDEFTD5bmBiveGLpyldtz2Y9u4o1y4qEFIO9HYHa58QrUBHlhXoNFl6sxBaslQ7vfs2O4/UDjf
	8MDk7KRBgK7Zn/VmteX7Y7dTN3CtiYnlkfChbXwtDmwZSygKOqUu8immqqd0x9jdiVtY
X-Received: by 2002:a17:903:38c3:b0:2e8:6ae2:75db with SMTP id d9443c01a7336-2f4a92d005bmr5231665ad.41.1797073556461;
        Sat, 12 Dec 2026 03:05:56 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm964145ad.51.2026.12.12.03.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:05:55 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RFC PATCH v6 0/4] zram/zsmalloc: multi-page compression for large folios
Date: Sat, 12 Dec 2026 19:05:44 +0800
Message-ID: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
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

From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>

When large folios are compressed at a larger granularity, we observe
a notable reduction in CPU usage and a significant improvement in
compression ratios.

mTHP's ability to be swapped out without splitting and swapped back in
as a whole allows compression and decompression at larger granularities.

This patchset enhances zsmalloc and zram by adding support for dividing
large folios into multi-page blocks, typically configured with a
2-order granularity. Without this patchset, a large folio is always
divided into nr_pages 4KiB blocks.

The granularity can be set using the ZSMALLOC_MULTI_PAGES_ORDER
setting, where the default of 2 allows all anonymous THP to benefit.

Examples include:
* A 16KiB large folio will be compressed and stored as a single 16KiB
  block.
* A 64KiB large folio will be compressed and stored as four 16KiB
  blocks.

This patchset introduces a new compound slot, formed by
ZCOMP_MULTI_PAGES_NR (default 4) naturally aligned consecutive slots,
which we refer to as a multi-page group. The head slot owns the bit-lock
and the object handle in zsmalloc, while member slots carry the
ZRAM_COMP_MULTI_PAGES flag.

We captured anonymous pages from four Android applications on a Pixel 6.
To evaluate throughput, we allocate a buffer via mmap(MAP_PRIVATE |
MAP_ANONYMOUS), populate it with the captured pages, and invoke
madvise(MADV_PAGEOUT) to swap the buffer out to zram, measuring the
pageout duration. We then sequentially touch every 4 KiB page to fault
them back in from zram, measuring the swapin duration.

For example, testing the 143 MiB WeChat corpus (times in seconds;
w/o: without the patch, w/: with the patch):

Algorithm  pageout w/o (s)  pageout w/            swapin w/o (s)  swapin w/
lz4        0.247            0.210 (-14.8%)        0.137           0.113 (-17.6%)
lzo-rle    0.240            0.207 (-13.7%)        0.149           0.123 (-17.5%)
zstd       0.567            0.452 (-20.4%)        0.258           0.192 (-25.6%)

In v4 [2], we discussed and tested the two design issues left from v3:

The first issue is internal fragmentation in zsmalloc. Multi-page
compression increases the class gap between adjacent size classes,
and unused memory in partially filled zspages grows by ~1.8 to 2.4 MiB
across our tested apps. However, because the object count drops by
~74%, combined with better compression ratios, total memory
consumption actually decreases. For a synthetic extreme case
constructed to maximize class padding, memory overhead can increase
by up to 5.0% under the default chain size.

The second issue is partial read. When order-2 swapin allocation fails
under memory pressure, falling back to order-0 requires decompressing
the entire 16 KiB block for a single 4 KiB fault. Allowing reclaim
(__GFP_RECLAIM) for order-2 swapin eliminated over 99.9% of
partial decompressions (from 235k down to 218 in our stress test),
speeding up swapin by 8.3% without observable stall regression.

In v5 [3], we discussed the compatibility of multi-page compression with
zram recompression and backing-device writeback. Currently, zram
recompression and backing-device writeback assume that every slot
corresponds to an independent PAGE_SIZE object. In v5, we temporarily
enforced mutual exclusion via Kconfig. We would like to continue
discussing the preferred architectural direction for full compatibility.

Regarding architecture support, on MIPS with D-cache aliasing,
flush_dcache_page() only flushes a single page. However, MIPS does not
support THP_SWAP, so multi-page swap-in cannot occur there.

This series only supports swap; non-swap usages (raw block device or
filesystem) are not supported.

Changes since v5:
* Patch 1 (zsmalloc):
  - Documentation update: clarify higher order allocation behavior and
    describe multi-page classes in zsmalloc.rst.
* Patch 2 (zram):
  - Adopted the aligned-head lock model: every slot operation unconditionally
    resolves @index to the naturally aligned head (index & ~(ZCOMP_MULTI_PAGES_NR - 1))
    and serializes on that head slot's bit-lock.
  - Rewrote the bio read and write loops: check the multi-page flag
    inside the bio loop to dynamically dispatch each segment to either
    the group path or the single-page path.
  - Fix write-path lock-holding regressions: compress single pages
    outside slot_lock, and allocate the temporary high-order page and
    acquire the compression stream before taking the lock in partial writes.
  - Make overwrites in write_compressed_page() and write_incompressible_page()
    atomic: store into a temporary handle first so a failed zs_store()
    preserves the existing object.
  - Disable REQ_OP_WRITE_ZEROES support when multi-page compression is enabled.
* Patch 4 (swap):
  - Allow reclaim up to PAGE_ALLOC_COSTLY_ORDER instead of
    hard-coding order-2, and leave shmem unchanged.

[1] v3: https://lore.kernel.org/all/20241121222521.83458-1-21cnbao@gmail.com/
[2] v4: https://lore.kernel.org/all/20261115024455.1465726-1-zhaonanzhe@xiaomi.com/
[3] v5: https://lore.kernel.org/all/20261205023024.3718932-1-zhaonanzhe@xiaomi.com/

Barry Song (1):
  zram: backend_zstd: use multi-page size for zstd parameter setup

Nanzhe Zhao (1):
  mm: swap: allow reclaim for synchronous multi-page swapin

Tangquan Zheng (2):
  mm: zsmalloc: support objects compressed based on multiple pages
  zram: support compression at the granularity of multi-pages

 Documentation/ABI/testing/sysfs-block-zram  |  13 +
 Documentation/admin-guide/blockdev/zram.rst |   8 +
 Documentation/mm/zsmalloc.rst               | 161 +++--
 drivers/block/zram/Kconfig                  |  14 +
 drivers/block/zram/backend_zstd.c           |   4 +-
 drivers/block/zram/zcomp.c                  |  40 +-
 drivers/block/zram/zcomp.h                  |  18 +-
 drivers/block/zram/zram_drv.c               | 889 +++++++++++++++++++++++-----
 drivers/block/zram/zram_drv.h               |  45 ++
 include/linux/zsmalloc.h                    |  10 +-
 mm/Kconfig                                  |  50 +-
 mm/swap_state.c                             |  11 +
 mm/zsmalloc.c                               | 263 +++++---
 13 files changed, 1232 insertions(+), 294 deletions(-)

-- 
2.43.0
