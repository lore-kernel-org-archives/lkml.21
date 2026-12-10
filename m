Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891500;
	b=Ah9Ksu4anPBDHKxGYEzMz16Mnf/5cksJ7T6PRjdW41R4REA9xVt2PRCFD2apazQsj5Fi
	 dLDBithZVrET9lyqxhlEpg2BbR+bMOGuFoBkXK20P1GKbm33mBvsj12Zm2IepTr5IPOzd
	 eyaenncyEc88LuOjJYNQCJ2oJEk1BnV/DqxXj3IGJ/Vb7rT+tnBWJH4diQKwQLnhSwngn
	 Z4AuhVHdOlrO+MC+v5J4cZZVNlXoBBik3Z+g5XeLV5p0zuDJx91nFa0E+qps6a4JFAUl1
	 zT22vEKbIiPffvDm9C2TFrxogZ5Ykz21XN1oy/xl3hZVUxSB3X3+83HiK5UO4Bcd3wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891500;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ykCI9R6b+aURcFD5//PHomMvPtd54WCqzR1AjCbxcIA=;
	b=4RjvAKiebVoSfphJv7YdAuyiYVUdi8CLtRyyR6YO0PtwasxbNR1+oP7LpPRw5qzhXwfF
	 CDBovGiH+6NreiJNDYk0RlOE1eFm/dEhW1/LrwpMC7ACjcctSxoXeQy5z8a7Kc+sUDX+l
	 TCPmBMj5Eq1qgzSVnIzV/dwmqhNEmoBwRkAFv4ANPVSNs+cmczZramdIPHRv+j3+H6dp9
	 juMeaPXg+yKtFu7AE/HA/ZQojf2kkONigTH5cP1JpdvwuA2xVG6wOdSlB5EYBRJLG3TGy
	 bR+ugGfvlIqpJvCcv0jLIRr24ausL187HYn/He54sQYQm0nG5bC5pEYa19Ky4a2XaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdJU4y5+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51978606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:31:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdJU4y5+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0858E1F0092B;
	Thu, 10 Dec 2026 08:31:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891500;
	bh=ykCI9R6b+aURcFD5//PHomMvPtd54WCqzR1AjCbxcIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bdJU4y5+t++LdFTw8Y3gOgP/fhBq5p2lRVv/15J0rzQsQ/oWhGkN3S29g3jA0DMBv
	 kvxt8d7hbVpetw6+tfjyA6stnQyUspxm75sHahEa39LyQQmVtQrWLVNYKAr1eaa51P
	 +K4tPp0agF5nsqNlZIA20rrM6jmLqXne6HFuTepxY9zjQm8WAOhXzULyRm/kVj1zDQ
	 qozqCTVOluoOH2in8tPwxBSQ5aUyQ04LN+QaQJco9+91+RgO+motW/gsfDUr+Kqrx9
	 ftxQgUx1r/KUw7JHkISrSUxFMK2ejTFwcdLUp+f5oHlkfZ4d875aOPRa1AC+ZdQevm
	 GtbiKpKf99KcA==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	Joshua Liu <josliu@google.com>
Subject: [PATCH v2 2/2] f2fs: make num_compress_pages independent of PAGE_SIZE
Date: Thu, 10 Dec 2026 16:31:30 +0800
Message-ID: <20261210083130.3147508-2-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210083130.3147508-1-chao@kernel.org>
References: <20261210083130.3147508-1-chao@kernel.org>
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

