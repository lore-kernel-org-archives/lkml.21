Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873869;
	b=x/5KD2nBb2KT3lcGy26blG+lnDqkhB2LT40d5mnv+KY8pQDWYsp6Y3lZKJLCunJu3vC/
	 uxRhlQuv9WgPStDtTLBkxou9SlS+3QW30lXHjMy/wdHtwr3LAGuZEcc8WE8LZxc8yPMyF
	 QOV74pBWmq+1TafIwJ0P9/2/2TNbFBwEWpH3zOiW9m1OnAz1b6GfKewQWUGYojdavjlsk
	 oNlwb8spQi9ZyMvWoUfHUbsHEZl661/WPUTL4E9sJyNl7biAknUGX9gk+RHwFnpdwj3Z+
	 /0Ci2dNcd/OzOev2KTSz6voJMXZOkL55rOu6M7uC200Hs0qRzzGkp4gvgznBjk1ACTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ykCI9R6b+aURcFD5//PHomMvPtd54WCqzR1AjCbxcIA=;
	b=oe/M23qXhAb1IKfkO66Fe41c12szJgf8UGCYG+zdbS0oOpKkYpn5WJNPCdFHH7Cwabig
	 O/+iW8W30T7QfuSxuGDLdHb9CvX4Az6BSFIe5SSsA9UK8hr9PuLEYH+6dFK0hXmSNmW+U
	 /rgmn9lqw3Ob75eZTH8/wgLnr9LmKETlPlBVJY+hs2QQ+dqDVJKZ4wzffucbcWO9ShT+b
	 CEwViVe9DlpSvVFV/J0W9o4Pt7iL96X1sFjp5oGHn9q3I4C/Jd47bZmdhSngiKzvBl+dO
	 sY34CeHREs6Wub+RHNToMJX8u3xLgiLjTrUZDN/7hij1xvRfUG6Eu9B+QNDGWHkiHxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUaWX+ut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C28606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUaWX+ut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4BAA1F0092B;
	Thu, 10 Dec 2026 03:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873868;
	bh=ykCI9R6b+aURcFD5//PHomMvPtd54WCqzR1AjCbxcIA=;
	h=From:To:Cc:Subject:Date;
	b=EUaWX+utljTnTuU9T2+424HhvZHUsUWmzW1w0Cux4q9bCkgguT6qT/RfvRHQNzpJI
	 YQg9Sg9lxbtDJ/BYEZRXoIPZbAW+CE76XLinjJBd/iSDfefY3HllrnQZ4U3VX7v4G+
	 yPn0VqnSwTuNkT/LsCK8e/SiVDat5ixZu5/f4GddfUicXbZx5JAziSxFr6wzrLsvIa
	 NeJqScUqhz6xmInZvghuXc0l1tMLW0rhReRVBpFoba0zx/XLJ0Zc+34MnuouX7DrXt
	 tna7t68OmbCW/XKDb9gblp6AmSLwkagkBUagrrIQk2MrYojMD5tmMQCKAmfvb81hKV
	 J8CTGGi/nYitA==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	Joshua Liu <josliu@google.com>
Subject: [PATCH] f2fs: make num_compress_pages independent of PAGE_SIZE
Date: Thu, 10 Dec 2026 11:37:41 +0800
Message-ID: <20261210033741.2932904-1-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

From: Chao Yu <chao@kernel.org>

num_compress_pages counts pages, so the same value preallocates 4x more
memory on a 16KB page kernel than on a 4KB one. Android devices can
switch between both kernels at runtime with the same kernel cmdline,
so the value tuned for 4KB pages wastes memory on 16KB pages.

Let's make num_compress_pages count 4KB units instead. Nothing changes
on 4KB page kernels.

Reported-by: Joshua Liu <josliu@google.com>
Signed-off-by: Chao Yu <chao@kernel.org>
---
 Documentation/filesystems/f2fs.rst |  2 +-
 fs/f2fs/compress.c                 | 10 +++++++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/filesystems/f2fs.rst b/Documentation/filesystems/f2fs.rst
index 08cafd6d558a..9e296f187369 100644
--- a/Documentation/filesystems/f2fs.rst
+++ b/Documentation/filesystems/f2fs.rst
@@ -469,7 +469,7 @@ max_write_bio_folio_cnt	 Maximum number of pagecache folios in a write bio whose
 max_write_bio_entry_cnt	 Same as max_write_bio_folio_cnt, but for write bios of
 			 cached metadata blocks.
 			 Default: UINT_MAX, i.e. disabled.
-num_compress_pages	 Number of pages preallocated in the mempool for the
+num_compress_pages	 Number of 4KB pages preallocated in the mempool for the
 			 intermediate pages of compression and decompression, i.e.
 			 the compressed pages of a cluster being written back, and
 			 the temporary pages of a cluster being read. Only available
diff --git a/fs/f2fs/compress.c b/fs/f2fs/compress.c
index b8001953be15..84cd5c686d5c 100644
--- a/fs/f2fs/compress.c
+++ b/fs/f2fs/compress.c
@@ -577,14 +577,18 @@ bool f2fs_is_compress_level_valid(int alg, int lvl)
 }
 
 static mempool_t *compress_page_pool;
-static int num_compress_pages = 512;
+/* in units of 4KB, so the mempool size doesn't depend on PAGE_SIZE */
+static unsigned int num_compress_pages = 512;
 module_param(num_compress_pages, uint, 0444);
 MODULE_PARM_DESC(num_compress_pages,
-		"Number of intermediate compress pages to preallocate");
+		"Number of 4KB intermediate compress pages to preallocate");
 
 int __init f2fs_init_compress_mempool(void)
 {
-	compress_page_pool = mempool_create_page_pool(num_compress_pages, 0);
+	unsigned int nr_pages = DIV_ROUND_UP(num_compress_pages,
+					     PAGE_SIZE / SZ_4K);
+
+	compress_page_pool = mempool_create_page_pool(nr_pages, 0);
 	return compress_page_pool ? 0 : -ENOMEM;
 }
 
-- 
2.49.0

