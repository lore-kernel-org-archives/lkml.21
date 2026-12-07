Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654213;
	b=Bl2cVPa21NN75IKAt85cq5L4jIqic0hhNlh8ApUgHUsUWapBddmA/hqeT5qf2cEPe6Ct
	 x2iZ09Cg6MAuSFp0bvamtWh+iOAV7BDQGV5aBkOmWQBE/QumGv9n+br2OSqIRe4V5U4Oa
	 aPfOLm5KN8tQ9Noj/tjrD+rY9hWt8gOC8DXAx4vuh3ozxGqajouau5YiG3Hx6v07np5Vj
	 dflNKddZrFkGy0NOcU5UXZmCqcBnqHo6NO9MODsWFX/p05qVf14/AaJvDaOvQcWXMhqS0
	 QG9NfFC/eI6VQoV2WZQDrhHA6X9SAFnlMJOiH9JcRxWblVrClmv+MHQvQc7BPHjZf3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=33HovjdKDuTNX2SfWD1lqMVwd+x5Gn/fAz2TUa5vbCw=;
	b=Q1cpzRBL+lgXTnCM8TzRVK8i2l1eaR27EONvgsSvarl6xGdEMhBKDzYGsLzBc8LPT8RX
	 OVd/g3EHwNw9JDwRX2GmsR8sRwUerCiGtokcfGyUibQpBE4EXtL9i6geboQ6eGAg3VvUk
	 cuvvkH11UXP2M/oZBcx+ma6BJiiRjHY4TrXGxvWK8Q1wNdTGeiB2WIdKr1taYkTeZoI+k
	 inj72Bi9zo4N3AXcdZwqX2Cgg876oQ6Gj1eoXosizkn1ndbBFtFS7yUOB3AuB4y28M1dV
	 VeYp/hV2zicDx6lTfWXxY84XCmyVQCja/geTLwRja+vN03ctGLBG+dvBR9WngtjAKKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C1yjfEfN;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39087606A326
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:36:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39087606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C1yjfEfN
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c542cf1dd12so196407266b.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:36:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654212; x=1797259012; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=33HovjdKDuTNX2SfWD1lqMVwd+x5Gn/fAz2TUa5vbCw=;
        b=C1yjfEfNnjSbNlM/yfLgd78Soub8J8xkQsyk/bcy93msbwbleC2nJNKpR/SzPlFjuH
         sPXOmHnz9JOsQCW870Q8r5b1M0w28iTrZxrEOCTkuE94ZAhWpWTmK7ogiU+2Xk916mRW
         CBfgKwuZw1cueek29ozq2W6xGpoMb7ixOyLM6HaRFezqjLxlQpVcFCsNTiCWuXvmqazm
         h6aVtDV+6ITVtJB3I4qT5Exsi0QXcvwPQqOk6AfXM240bGm5zydfZ7CY0jE2yyYCu+m4
         4RHyWO1LS4bP0KsR3l/9uol9aiU47AIhPgAIh/oaoupedmB2QxNjRUGe/THRWEaPc03V
         Alog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654212; x=1797259012;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=33HovjdKDuTNX2SfWD1lqMVwd+x5Gn/fAz2TUa5vbCw=;
        b=SXFqoYB4VQpXU+x+ZD1iAzoomLyux1Py1VR5b+0PjymoM1VX3bi0znFz2znUujmxmX
         RLRW96ehXVMx0Io834igTNyt1fBtF9QMvYDOqAlpr5q/36yMU1sA30FuZzl+ehu4Dq+R
         N1Xau2qKJ7a8VXdJmzd9apiyzH7iA8dTSxwL+tQYe8kXMughWjfAAtzfRAyQYEPUpeW+
         0J8pP9fQwZSJgbIkEqYiDwtRkA8Qn5ntK/vmHJ7Z0xvufZ99doYvpwf4pIw7NbtTO1l6
         /j4SLyCTswzZ0Zg0nPE9we+orGXoWMDqxKMd3cxD8KetW9ovvfQi6rWZilELvP1LAITW
         I7UA==
X-Forwarded-Encrypted: i=1; AL+hErHR5YYCm8KOg/fxH9osOvvlIdJcT4O/YevWyU+5lurhxSaCqK9B899sb6wwelt/Yy7VNaFve55peN+A0iI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFq9Fqg4EwMcMyTbKN2fmZ6U3WWx/Y+oXXbXZbcASazOBT+J/+u
	9Fq/tRtJPF1/l30Eq8SAR4CG6gWu89WT+hKpFfWFKlxPkXQYl7hP31gzLKOo6xjXY/UoR+EG6t+
	ZbIGG3DEy1ikR3WsMoQzGNdYbcVTS7A==
X-Received: from edyu2.prod.google.com ([2002:a05:6402:7c2:b0:6ba:3c21:285c])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:50d4:b0:6ba:649a:62e0 with SMTP id 4fb4d7f45d1cf-6bcc1d1e5f8mr6039596a12.28.1796654211590;
 Mon, 07 Dec 2026 06:36:51 -0800 (PST)
Date: Mon,  7 Dec 2026 14:34:54 +0000
In-Reply-To: <20261207143458.4107398-1-jprusakowski@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207143458.4107398-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207143458.4107398-2-jprusakowski@google.com>
Subject: [PATCH 1/5] f2fs: prepare GC and SEEK_DATA for writeback that updates
 the node block
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Eric Biggers <ebiggers@google.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The following patches make the writeback of a folio update the node block
when the write has completed, and not when the folio is submitted. GC and
SEEK_DATA need a change for that, which is harmless on its own:

- move_data_block() waits for the writeback of the folio while it holds
  the lock of the node block, which the I/O completion is going to need.
  Let it wait before it locks the node block, and before it checks
  whether the block to migrate is still valid, as the write that was in
  flight is going to invalidate the old block when it completes.
  ra_data_block() looks up the block address before it waits for the
  writeback: let it wait first as well.

- SEEK_DATA treats a reserved block as data if it is dirty. A block that
  is being written back is not dirty anymore, and its node block is going
  to keep NEW_ADDR until the write has completed. Treat a reserved block
  whose folio is under writeback as data as well.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/file.c |  9 +++++++++
 fs/f2fs/gc.c   | 29 +++++++++++++++++------------
 2 files changed, 26 insertions(+), 12 deletions(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index e03bdfe649b9..d98f69dbcf20 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -586,6 +586,15 @@ static bool __found_offset(struct address_space *mapping,
 				f2fs_folio_put(folio, false);
 			}
 		}
+
+		/*
+		 * The node block doesn't refer to the block that the data is
+		 * written to until the writeback has completed, while the
+		 * block is not dirty anymore.
+		 */
+		if (!dirty && xa_get_mark(&mapping->i_pages, f_index,
+						PAGECACHE_TAG_WRITEBACK))
+			dirty = true;
 	}
 
 	switch (whence) {
diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
index 38bb53c7f948..ea56fe84e343 100644
--- a/fs/f2fs/gc.c
+++ b/fs/f2fs/gc.c
@@ -1268,6 +1268,14 @@ static int ra_data_block(struct inode *inode, pgoff_t index)
 		goto out_iput;
 	}
 
+	/*
+	 * don't cache encrypted data into meta inode until previous dirty
+	 * data were writebacked to avoid racing between GC and flush. The
+	 * node block may only refer to the block that was written from now
+	 * on, and the I/O completion needs to lock it for that.
+	 */
+	f2fs_folio_wait_writeback(folio, true, true);
+
 	if (f2fs_lookup_read_extent_cache_block(inode, index,
 						&dn.data_blkaddr)) {
 		if (unlikely(!f2fs_is_valid_blkaddr(sbi, dn.data_blkaddr,
@@ -1298,12 +1306,6 @@ static int ra_data_block(struct inode *inode, pgoff_t index)
 	fio.folio = folio;
 	fio.new_blkaddr = fio.old_blkaddr = dn.data_blkaddr;
 
-	/*
-	 * don't cache encrypted data into meta inode until previous dirty
-	 * data were writebacked to avoid racing between GC and flush.
-	 */
-	f2fs_folio_wait_writeback(folio, true, true);
-
 	f2fs_wait_on_block_writeback(inode, dn.data_blkaddr);
 
 	entry = f2fs_grab_cache(META_CACHE(sbi), dn.data_blkaddr,
@@ -1421,6 +1423,15 @@ static int move_data_block(struct inode *inode, block_t bidx,
 		goto out_iput;
 	}
 
+	/*
+	 * don't cache encrypted data into meta inode until previous dirty
+	 * data were writebacked to avoid racing between GC and flush. The
+	 * block may only be invalidated, and the node block may only be
+	 * updated, when that write has completed, and the I/O completion
+	 * needs to lock the node block for that, so wait before it is locked.
+	 */
+	f2fs_folio_wait_writeback(folio, true, true);
+
 	if (!check_valid_map(F2FS_I_SB(inode), segno, off)) {
 		err = -ENOENT;
 		goto out;
@@ -1443,12 +1454,6 @@ static int move_data_block(struct inode *inode, block_t bidx,
 		goto put_out;
 	}
 
-	/*
-	 * don't cache encrypted data into meta inode until previous dirty
-	 * data were writebacked to avoid racing between GC and flush.
-	 */
-	f2fs_folio_wait_writeback(folio, true, true);
-
 	f2fs_wait_on_block_writeback(inode, dn.data_blkaddr);
 
 	err = f2fs_get_node_info(fio.sbi, dn.nid, &ni, false);
-- 
2.56.1.915.g69d5ec7298-goog

