Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797221969;
	b=g1Xpt1qWULVZVQq7LLDXYc1nYbvdqVwdV/SVNFEmX1/LaD622XduainBX05Z2l5zzHek
	 bhTbcCn5B8iyKx4VSzThFn+KYlXqL0TtkC3LEB92NLH2p5KqkoFc8ONsSRcnU87ZySkwg
	 t8qzUBMItzevM7QiTkJFnlVzk5DZabFrbaFPn5ng6Ha+tiAa5WGFeDYI3/Pn/o1EGHt7O
	 OLyAoLl4GacCXhoFmjzMvd93JPcQnwikXhUTP9tm1TPg/YII1ZgjDWujJeOr3+f8SZRZs
	 fpwMMMWnUtnRKWL88gqWYsAVCrZNwYZYP/tM8HWoW7R7JfYbzkCcIDI+4tHt2/qX07w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797221969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tyx6KLIlykSi3smgE/O1kZBTeNvaN5XmXMPnxfQe2fw=;
	b=YQ91+Qx5DkHSb9r+0uUzA+N/vn+hZNg83C5r5eXmvbDVBYo1W8igyeHeS6liHcjxvzNd
	 M8R1c9vim6LdabdsJM7E4SlJ2kohLuzfKEfOghrc6Ea6fJ8dlkkboPWx0tYDeYHFP4yL/
	 jxvTB2O+XRs2rG3PhvjUFT7Q0Ew15xQsX98tMC07Dy2Um6sxC8rawmsnTUacsioORHq+3
	 66Ln6zdd7Njk5QkCX5UvRYVQyKuYrUJUtytuFzqoc8TEJRcGtiBRWvgMWmiJ+7oQMJEV0
	 0iegPG9SvCaHh90/yRg1v3WRSjdvJA3NusRUt78Pou0b1zi2XzW4b2IJU+wqTIMcf6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN+zSd29;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0418B606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:19:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0418B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN+zSd29
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f4b1592265so7020265ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221968; x=1797826768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tyx6KLIlykSi3smgE/O1kZBTeNvaN5XmXMPnxfQe2fw=;
        b=QN+zSd29U+pk9cMFeDzsE5JdKoccyz86EXvc2rRIdTDLtgy/vXFKSkAcXloRSi2SnJ
         0P4E794yMMgaLo7cs+Rxcqj4JLAmI9kt/NRCf6D5VbzULPl+2ozDQf7gSh9XEetXGjvm
         iHSq2+qHF9Nk5/NKyeBzGfetGnZHsM02o79x9wOguu//pGqzrcfbvyfhtXoWNxPDpDHa
         51ni+upeO7IHTTLdRUe9DD8f1vEFoZ6PskjiSnY+vGSvZYIx5bah2Ku6ipPs2hV/yA6I
         JsJA3MF0POiGcfFnCJvLC8Q215ATlTCBWV60DSu6SRcw2+uMiUV/M8xCXeWCOePjqzlV
         b5SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221968; x=1797826768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tyx6KLIlykSi3smgE/O1kZBTeNvaN5XmXMPnxfQe2fw=;
        b=odb3G9hmFafSOZf2sM6nmbxnp1aL4CATUnBE7AEi+OfkxuGoNMIU/ln6IqpSFPDnHa
         1BxYJ3P946aGB3QaA+I831bprZcmcf8hCY2Pd07i3Xzw4rXdCv2oWlmP4P46S16jJ0xC
         oruTv/HW2kuxVMcjgI7oTvKLwj5mDw8NWBUlDwnJjJrbP+qhFoArgzG/PAQ6bGAXSRLb
         reh+5tTZEMUKsDCd4oGCdROdwc+IsSzu1X6zav5I7Kfg3bW7bir8i76IduluWLvJ7HXA
         CCTf7cUmms6jm6PUPpIfz9k6Za83EY2AZI96ayoE8W9SixaVu4gaWtFUKjhT3mDESX4o
         NUIA==
X-Forwarded-Encrypted: i=1; AL+hErF1ppOriCk+zUmhxiPVtfbkkcNvO4l0GC1oOtW4eLBx4PBtRl+LS2S+EmgW5PdSF5muR6GBzPoWcrUVcbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ3IpVAcnrSXLt1tTL9OCvHhOBN9LpptB7dislCuciNCeHj1ge
	U0ejv5iAjK2gE4uHkgzxOh54O34+8in/i3HUvrP3mMOIlIScNQpsl2zS
X-Gm-Gg: AZFdTZfA/oR+/slmWTagLMd41cC+eCXvX75zWiDRNyUmOdMEsNmsh95jLqBeiWX2Jrq
	ctiNWTwNvToeNnLMmZQ81M0xStwANjA+UWVNHvt+pqTZcC9i1gRrDBJzzJ+xmJJ8SBEB7Io4Uyp
	UbN8Xkz7gX26FrfZagaMVxrbpy3vYvgInkdeECm54BDTUk+ybvDFxGICEEI/KNSoHpKfFCA1nue
	NAL903CsCrXlxBHc2atTH5lgWxfysVBrIhHD7BfPfiBI2m4alLcNfGhLIC0j3VjLB8vA/l9ilWo
	5IDrVnJDRkvVKrBnwZC9fu3Q/B9zD2SuQOhin8Zj/MktGB+ZuUtntekwy4qT7aq0EHoiPwUoafd
	3uGCwHTZQX7uqd07MBaXLiAZd1vPP525SGQrOxuHfJFNsTBi7nchP2gXwXflvQ3Xq07LO5n1ebv
	8+AQDW2BirjZzDZ7lwvuNF3ottS5DDImAsASHltBBKzH5wJC7zRQFvzTDfvivoMtAKpWHbmy+0p
	LuYL4ObDHuQEyu4Sats+KhJYk80AoweO//oPgC/fEeheA6U+2zSfDAxmqmZCuNIRJmlHrsiY+YO
	Jrw1uBiEr+GRmsVP+HUbVAA1F+VQONfjJziKhPCbcG8ZY8NN4lVsObBY4ZBuL9ctMTSgrpmP/XV
	ntIYPrI99Dv4U+DySrWAyN5oMWVD4C0jQnT6Qx0Zug4SGo7M7OLRYtkVJKTQ3i7cUzQ==
X-Received: by 2002:a17:903:3c67:b0:2df:ad58:cf54 with SMTP id d9443c01a7336-2f49f544f80mr41693045ad.34.1797221968199;
        Sun, 13 Dec 2026 20:19:28 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb9398sm29031815ad.73.2026.12.13.20.19.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:19:27 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Mon, 14 Dec 2026 09:49:15 +0530
Message-ID: <20261214041917.2370-1-adityamerchant08@gmail.com>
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

__page_cache_alloc() is slated for removal [1], and its only callers
left are the two page allocations of ceph_pagelist. Patch 1 switches
them to alloc_page(). That also fixes their accounting with
CONFIG_MEM_ALLOC_PROFILING: today they are booked to a line of
pagemap.h (the /proc/allocinfo lines before and after are in the
patch). Patch 2 removes the function.

David Howells's ceph-iter work removes ceph_pagelist altogether [2].
This does not get in its way (it changes two lines that work deletes)
and lets __page_cache_alloc() go without waiting for it.

Patch 2 depends on patch 1. Both could go through the ceph tree with
an ack from the page cache side, or patch 2 can follow through mm once
patch 1 is in; whichever you prefer.

Based on v7.4-rc7. The patches also apply to the ceph testing branch,
mm-unstable and next-20261211 as of today, and none of those trees has
another user of __page_cache_alloc().

Testing (x86_64, GCC 15.2 and Clang 23.1):
- defconfig with CEPH_LIB and MEM_ALLOC_PROFILING builds without
  warnings after each patch, and the GCC kernels boot in QEMU.
- ceph_pagelist was exercised with a small test module (reserve,
  append, read back, release): /proc/allocinfo shows the pages at the
  two call sites, and at zero again after the release.
- allmodconfig with W=1, libceph as a module and built in: net/ceph/,
  fs/ceph/, drivers/block/rbd.o, mm/filemap.o and mm/readahead.o build
  without warnings, before and after.
- arm64 defconfig with Clang: the touched objects build.

Not tested: a Ceph cluster, other architectures, a whole allmodconfig
build. The test module is about 90 lines; I can send it if it is useful.

[1] https://lore.kernel.org/20260913-ceph-alloc-page-v1-0-c436f2f4c068@columbia.edu
[2] https://lore.kernel.org/20250313233341.1675324-21-dhowells@redhat.com

Aditya Merchant (2):
  libceph: use alloc_page() for ceph_pagelist pages
  mm: remove __page_cache_alloc()

 include/linux/pagemap.h | 5 -----
 net/ceph/pagelist.c     | 4 ++--
 2 files changed, 2 insertions(+), 7 deletions(-)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.53.0

