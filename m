Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654219;
	b=Aq/CyWPYqs/J1VB09CIyWGQogeKzZi/n8n3/kCV4KP4F0cY4wxrLUfGnyumbNaTfbmOC
	 8LT9rTJkD+qEU/hkR1zQ1ERncetXBqdr3GM/HWsH+PVTwOS9gz2B7G+z8H0CBr+BdmSIy
	 XsX9P07bUJVyRpzCbkoJ23FMU1db+1iTGBHspzYqvBWhCIP/8BwAhF1tpjzPFz7hbiH63
	 2KWqHJk7b+S/plmBkt9s0POb8vdhmRcP3oNejU3+zHkxAoofTx72R5RBLaeT+wl4C6OK6
	 kojF/52kp9m0TdHgpqYTs/mwGsV+jXrCS5lNDmG45pBj+7ej/Nr/3p+pTUpTGhzUv4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=c5SwQKihcUE3TqUDY95WQ6CC1uBb79aKa1sm6jeJDhE=;
	b=BX69SB5pQglxgWYBL4TVOgNhBLZWJsSGzvWZBjXdmKi9JeZh270BXqrlRBOSVKoMwLAp
	 d7HB94EPr4YD/RSUE+cZ543TLJFvpUJU+koculGl3oAVySG9XVW5kPCFTI3Ui9FP5w4HL
	 Jhf7eTJeJv35a4SmBgxXcalghY4NrN/dqvvC+vr/TAprot/XsPUXoLwfBhUJiKU+qH2mp
	 LSlsYmhCxp3ClCnF5Z0AgWBC1r99iCula+tENPYyWPPMpMq820hYYKvuJIZJlvdedvEuB
	 osIw/tPYGiREclgC+59W8BQ22cA3nig9aRuIO+EXF/1YTEDxjiHNPKKzPHsKK+KG1Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AQFFyAPq;
	arc=none smtp.remote-ip=209.85.208.71
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9A4606A337
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:36:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B9A4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jprusakowski.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AQFFyAPq
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b3f6d9827eso2623343a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796654218; x=1797259018; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c5SwQKihcUE3TqUDY95WQ6CC1uBb79aKa1sm6jeJDhE=;
        b=AQFFyAPqIu9kbgjwdfiV+LEqxtgmRqMRbSGpWUSyjOsfIOykb9owChxtOWth1Nm48o
         rZ6WiFwBjC523cDC74P50+Y9G8v+UWFK+bRHlv84+iEtQvZ3uk6/WrqZOnb/3Qgxg2lL
         iwkytVYZnLe3G9/GrMtRlRv7K32R4YVWIoyR2kw/p9Htqo/S6NF++/GUPaNrH+OYIdOA
         JEkK3KtJ/hDAjdg/hMIAhKA1M9CaS54zRRZNOFIe3BD4kVGfpTslQVluFYFoYHF+MDIX
         Y5YLx5URunZb/qM72rsJ4oUxo5Nqh+QuUAjcokIrzpeieb+5wgfzeA0wPRTl8l0gJcUi
         euPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654218; x=1797259018;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c5SwQKihcUE3TqUDY95WQ6CC1uBb79aKa1sm6jeJDhE=;
        b=T+gfg+Q+NOj4f+bMe9kg65FA7l8KNVHQHDzJbz5rlE+sj6UTTvfdAtc7I0t8bB8wt2
         AuDDTYgzeHGKBqP3ahUv2WQZTHJvGepwNCts6AmDyt3ecdLZYuysi9rq8eeXsu7J56fi
         6YfJOvmyJI4TPc7DZYx2w59c8rQH5v8+PwGmjPgZYl9NdMZMdsAjUUwnV8D7hqXLH3tR
         yMp0AZ/5sPfesg8d7H6A23b6ZJrLHWDkvtPmjqMaxe+wfCHs6Zv01aZ0kWa8Xk0Otths
         +b2vTcDQrOfZ49dPsA99FXF1/G62GOL6dL4E9pZrTypN4HKZcCZY54ksGkaGrYMX3tzK
         yPew==
X-Forwarded-Encrypted: i=1; AL+hErGtS1u0SDTw4tRGpsNveWf9j2vIW0gnijWdfNplhV8iBTk9JwyKdViKhgJ1EPovSOy+dUC1mLUOodtZMQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt1f9JjkGGRJOLK6yL2KCHk/thUvpQQakVbhO9uQUgXNHYeK+d
	4HIfq+7fn4rwLyuvd9KhpP23+8QhYyxstYg5yJWZdvFzIsokwFwmJaZlU99Da/A+ZC1OxQRR8oV
	yDE4RF4yQv9wNQAhrlStbxAzzkiwKUw==
X-Received: from edcno13.prod.google.com ([2002:a05:6402:c74d:b0:6bb:cbbf:2c7e])
 (user=jprusakowski job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:4596:b0:6bb:64cc:b969 with SMTP id 4fb4d7f45d1cf-6bcc16437dfmr5928078a12.10.1796654217494;
 Mon, 07 Dec 2026 06:36:57 -0800 (PST)
Date: Mon,  7 Dec 2026 14:34:57 +0000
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
Message-ID: <20261207143458.4107398-5-jprusakowski@google.com>
Subject: [PATCH 4/5] f2fs: update block addresses of buffered writes at I/O completion
From: Jan Prusakowski <jprusakowski@google.com>
To: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>
Cc: Christoph Hellwig <hch@infradead.org>, Eric Biggers <ebiggers@google.com>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A buffered write that is written out of place makes the node block refer
to the new block, and invalidates the old block, when the block is
submitted. If the write then fails, or if a checkpoint is written and the
system goes down before the data reached the device, the file refers to a
block that was never written, and exposes its stale content.

Write such blocks to in-flight blocks instead, and update the node block
when the write has completed, like the direct writes do.

This is done for the writes of regular files, except for the data that
a checkpoint waits for anyway, like quota files and the blocks that GC
migrates, and except for the writes that expect the block addresses to
be up to date when they return: atomic writes, and the block migration
of a swap file. swapon waits for the writeback before it maps the blocks
of the swap file.

Compressed files are left out for now: a compressed cluster has to be
replaced as a whole, which the next patch takes care of.

Suggested-by: Christoph Hellwig <hch@infradead.org>
Assisted-by: LLM
Signed-off-by: Jan Prusakowski <jprusakowski@google.com>
---
 fs/f2fs/data.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/data.c b/fs/f2fs/data.c
index 9c82367ac470..bc5156885a58 100644
--- a/fs/f2fs/data.c
+++ b/fs/f2fs/data.c
@@ -4282,6 +4282,29 @@ static inline bool need_inplace_update(struct f2fs_io_info *fio)
 	return f2fs_should_update_inplace(inode, fio);
 }
 
+/*
+ * Should the node block only refer to the new block of an out-of-place write
+ * once the data was written to it? Then neither an I/O error nor a sudden
+ * power-off can make the file refer to a block that was not written.
+ *
+ * This is not done for the data that a checkpoint waits for, and for the
+ * writes that expect the block addresses to be updated when they return.
+ */
+static bool f2fs_defer_blkaddr_update(struct inode *inode, struct folio *folio)
+{
+	if (!S_ISREG(inode->i_mode) || f2fs_is_cp_guaranteed(folio))
+		return false;
+	if (f2fs_used_in_atomic_write(inode))
+		return false;
+	/* the swap file is mapped right after its blocks were migrated */
+	if (is_inode_flag_set(inode, FI_ALIGNED_WRITE))
+		return false;
+	/* a compressed cluster has to be replaced as a whole */
+	if (f2fs_compressed_file(inode))
+		return false;
+	return true;
+}
+
 int f2fs_do_write_data_page(struct f2fs_io_info *fio)
 {
 	struct folio *folio = fio->folio;
@@ -4393,6 +4416,7 @@ int f2fs_do_write_data_page(struct f2fs_io_info *fio)
 	}
 
 	/* LFS mode write path */
+	fio->defer = f2fs_defer_blkaddr_update(inode, folio);
 	f2fs_outplace_write_data(&dn, fio);
 	if (fio->compr_blocks && fio->old_blkaddr == COMPRESS_ADDR &&
 	    likely(fio->submitted))
@@ -4552,6 +4576,7 @@ static int f2fs_write_folio_dirty_range(struct folio *folio, int *submitted,
 
 		fio.version = ni.version;
 
+		fio.defer = f2fs_defer_blkaddr_update(inode, folio);
 		f2fs_outplace_write_data(&dn, &fio);
 		f2fs_put_dnode(&dn);
 		/* The outplace write path failed to submit this block. */
@@ -6699,7 +6724,8 @@ static int f2fs_swap_activate(struct swap_info_struct *sis, struct file *file,
 	if (!f2fs_disable_compressed_file(inode))
 		return -EINVAL;
 
-	ret = filemap_fdatawrite(inode->i_mapping);
+	/* the blocks are mapped below: the node blocks must refer to them */
+	ret = filemap_write_and_wait(inode->i_mapping);
 	if (ret < 0)
 		return ret;
 
-- 
2.56.1.915.g69d5ec7298-goog

