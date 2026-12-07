Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652803;
	b=DHyt4pNWeI/BPu9D4qFA3g1zJdJO/OhPAyrEil3Jze903iRb3ITtwzMf+JQAypdo31lc
	 p8KSUOHmxXisdmdMFCjmGFlHwAaQOU+SIAfaFiGmNJh10h8JrJtVh8DoOIJ9MlbqczfAI
	 GXoqRUm1uUTZ4T3+MS1tYriLzcHmOUMLW0p0yeKI156Rs8QiwW/xtxLJZvZRQv+hpXY9Z
	 M0RxzAerd+mZuOgx5Z0yB91mYL/KbGDWVtPaQ4TLPvAmfeHf5JEtyX7+RnAUlYZOCcf2S
	 J9U8snNpl/04BVOFIYi0TMVvRlp/JnncWiGy0oytMrolS+8n7Uh6vQflYuJeBs9j3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jwUO6r4BgAfTJV3WCTXZ+gjxMtk/7QeeLUI0kP4Hj+Y=;
	b=k5/KfFfayCmcR5aEU8JLuoobIBJq7TUbl+KrLIu3zW20ZpvH2Ey2Bqz4gj5KAPRNgek8
	 WO9fIFDjmOiu3y/kifsxwl5wWXziv/bSzkFZ+h02560ArQ4JYTS58nhWYI92Djg47Ypca
	 jaqZuonuYDsnRTNbOA2JsIP1wsxEeRxQrA3/iOqTiO4KJxFk7+nO0BRZR4hylf6i9H3IJ
	 ylAsN9hW7G90JuKg/33tf6n3WTS8w0JLRtLUAJgJBuy824XT4QqwMQhAI3SJj/NV/Z+Ad
	 x30CL4+U/TAB0aXOPJeTdjHHAW0h1sWTMXLOKG6H2s+W08Ilj+DhU/FgLfb82aFcKoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WY6usq4J;
	arc=none smtp.remote-ip=209.85.128.71
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE8E606A680
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BE8E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WY6usq4J
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ba01393800so19106975e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796652801; x=1797257601; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jwUO6r4BgAfTJV3WCTXZ+gjxMtk/7QeeLUI0kP4Hj+Y=;
        b=WY6usq4JaoS56Bs5ISGIN5EfT9zK5eiGuubGZHdhpyKj8rkvWaoW/mokaFrkqpLp5a
         9TH2OHvBkZD/D2WaMIVTg8jwnIvBK6IQJ/baRTtGUhdvX5dBTkhYUgFNi7DYlxV9FjVu
         QK7GqJ2qrzTZ8UR8/QPDIvuozGI5OIOyXGuaCOsk4DdIzU84fZcQQ10gANJnhCNr9hDI
         G1Wi/9TFuFOq3Xb59mtTwMc9XBAUjJ1ZNgfHqL9R7Z17O9ppOB2JFWvsx1ZgxjexooW3
         D9L6H0oO4sqB9hSctCkGTCcmBq6PjtBi9yt/uFq0buUI+OSigBa1OkUucSLoXy/UjR5b
         QKUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652801; x=1797257601;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwUO6r4BgAfTJV3WCTXZ+gjxMtk/7QeeLUI0kP4Hj+Y=;
        b=kQaVE2lZ2LWJpteHIGs3MqHdijr95d54bjo5vMbgU3pKq6Bkb1xODiRiPKOQTiTFIB
         FuCgq1RVZnh956wV1najiMFWqMarWgVKNO8wPFH31t4bkxPEhJlz6gdoPjNYfdpRKUiK
         EGNsEM5/aKtoVaCamAgAZAZ1a9wihr6UJnUCmo9OpX8o10fb1fKPA/anO9NNE2VyHuVn
         Dprs31yFXDT4L6VvK7w/DjaB3U89lC5XvL/t5Ab+cFAX8sG+7Nni8HFhgEraKn+C45aj
         z5QJZ5J7cMsl5Z57Xk5X84Knb+Lx2BSVxQarmmaSxWl6Kk7Nxxp8SK5/lXeTjTwx5nNe
         GPFA==
X-Forwarded-Encrypted: i=1; AL+hErHzONFiZe3EeoIugdR7+wE7PZaH6mDbCJg43NcVa/UJ62l6rFPzuCRVeqdUkHW5x8gPZ0vVjNB1MSs5+S0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aaDcp0oaBc2do5K7CNZjB0QQ3htHOPhdx2oI6OBkqLh4EcHiE
	Bp2G+z/YIxE+FOsm22Hu5/0ucs0Mo19wkHxUrqUX5TQ1LsAj5e+VqQWPrkogpF9GTPgh+8UYYO0
	yA4B6VHqyZRU6QgYgM3EuxRIEzERzCw==
X-Received: from wmpo40.prod.google.com ([2002:a05:600c:33a8:b0:4bb:5dac:6e16])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:1988:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bbfb6ebb72mr88760535e9.24.1796652800671;
 Mon, 07 Dec 2026 06:13:20 -0800 (PST)
Date: Mon,  7 Dec 2026 14:12:58 +0000
In-Reply-To: <20261207141258.4085122-1-jprusakowski@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207141258.4085122-1-jprusakowski@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207141258.4085122-6-jprusakowski@google.com>
Subject: [PATCH 5/5] f2fs: compress: don't update i_compr_blocks if the write
 wasn't submitted
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Eric Biggers <ebiggers@google.com>, Daeho Jeong <daehojeong@google.com>, 
	Hans Holmberg <hans.holmberg@wdc.com>, Yonggil Song <yonggil.song@samsung.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When a raw block overwrites the first block of a compressed cluster,
f2fs_do_write_data_page() and f2fs_write_folio_dirty_range() decrement
i_compr_blocks before they call f2fs_outplace_write_data(). If the block
allocation fails there, the block is not submitted and the node block
keeps COMPRESS_ADDR, but i_compr_blocks was already updated.

Update i_compr_blocks only once the block was submitted.

Allocation only fails after the checkpoint was stopped, so this only keeps
the in-memory state consistent until unmount.

Fixes: 7d009e048d7c ("f2fs: fix to handle segment allocation failure correctly")
Fixes: b5c77585f32c ("f2fs: support subpage blocks in compression")
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/data.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index aecedd3a4298..6a9d68b7ba7b 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -4033,11 +4033,11 @@ int f2fs_do_write_data_page(struct f2fs_io_info *fio)
 		pending_added = true;
 	}
 
-	if (fio->compr_blocks && fio->old_blkaddr == COMPRESS_ADDR)
-		f2fs_i_compr_blocks_update(inode, fio->compr_blocks - 1, false);
-
 	/* LFS mode write path */
 	f2fs_outplace_write_data(&dn, fio);
+	if (fio->compr_blocks && fio->old_blkaddr == COMPRESS_ADDR &&
+	    likely(fio->submitted))
+		f2fs_i_compr_blocks_update(inode, fio->compr_blocks - 1, false);
 	trace_f2fs_do_write_data_page(folio, OPU);
 	/*
 	 * The outplace write path failed to submit this block.
@@ -4193,9 +4193,6 @@ static int f2fs_write_folio_dirty_range(struct folio *folio, int *submitted,
 
 		fio.version = ni.version;
 
-		if (fio.compr_blocks && fio.old_blkaddr == COMPRESS_ADDR)
-			f2fs_i_compr_blocks_update(inode, fio.compr_blocks - 1, false);
-
 		f2fs_outplace_write_data(&dn, &fio);
 		f2fs_put_dnode(&dn);
 		/* The outplace write path failed to submit this block. */
@@ -4203,6 +4200,8 @@ static int f2fs_write_folio_dirty_range(struct folio *folio, int *submitted,
 			err = -EIO;
 			goto skip_block_no_dnode;
 		}
+		if (fio.compr_blocks && fio.old_blkaddr == COMPRESS_ADDR)
+			f2fs_i_compr_blocks_update(inode, fio.compr_blocks - 1, false);
 		local_submitted++;
 		last_idx = data_idx;
 		set_inode_flag(inode, FI_APPEND_WRITE);
-- 
2.56.1.915.g69d5ec7298-goog

