Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703427;
	b=rk4L0jNlxUBml4w1erRVgc39wAPT833+lksq+L1DtAf0f1zy8ouGk36RD8ICrX88jyNF
	 QdT2Rn+RE7mxLXpq3eYSMy5TIxMU81aCd7NI3Wlj86iM++Gb/pYDE9GdULwO2p4NKEpVN
	 fEr2YWpBjcLZo/OxrRSqnouWRA0OeaIxq21zvqTSEYC2/MizPXXWIlSLUcZ5GKAJdDZzR
	 YdjJnSVkXv1yAqRu6+9ABpON2xTbLKw+3+AfIp2x0YLa/emeNHomSbWdRqGFoa95jG2l4
	 pdjPv0IQ+/JmjdgMI/kKgYiPAiLLXRCvRblqN9zKdFlyw2vHMkIWigXcRk2C3Jrbnog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zLAWML1zYIG7PNE4lM9LUYg83NAQIMLDn6Jo4B5cBd8=;
	b=AGPFqsJphYBuPxhiNKQVfZJcB8+AII0nm29pSp4rnBLuZzFmZ335l9OgZ3sIBd5+O1pa
	 9kJIDQxrd9X4tE64hh+Eg7qQqQYzHLjQht+j6F1W4de6uVWGUYWN5vCCtbE1WXYK9TMWn
	 fw9JP8fSgC+W0Q4xvVOBQbpdxAXPLDrdZLsi/Y/e59VAk73Zh9Z8aIKsmOEtLE1RW8v2S
	 +og4VzVqbjTiS6wjLqYv2xjiLJ0ZLJKlmLnhwr5drnHjfRfk9sSY6e8V1kQxCcC1xB+Mh
	 VFO29tQcmDYEy/S0tE4AKYqr15MwgKCQfjmYRQg1m5nPKS1LU0/XIOq1e9vlKN+u8sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvXVH5S1;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1766C606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:50:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1766C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GvXVH5S1
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso3143323a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:50:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703426; x=1799308226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zLAWML1zYIG7PNE4lM9LUYg83NAQIMLDn6Jo4B5cBd8=;
        b=GvXVH5S1FuT6JuXIcVZGKdjHFKXt8+1ZsQr0609n93PVJVMbpfd1aN869UVgwU5ZiR
         nqyrUYv2qJXUAHUde1hzsnAh1UJj8dSEY+zP0oU0QRZRKgVu/b5dVgvCg9IpqhtBYPQ7
         /hIS0nfze9rP8MVQDo8x+Asfkn8QarZYPrkQGXBXd870fzO7bSPM2vEhMESp0jBzbkQn
         752m8DrueF4qKPXW2j7W44ByESaYUk0PDiyPpnLUGZrpNT8xoCXdbZPzL9xu+ZFcX+/q
         WH6CiITjNc9bVZIwzBqzK3UWy3K0hEOkQNLBM30f7nuGyBR3RKDJ0Db8VKgMsc+BbDxB
         IRJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703426; x=1799308226;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLAWML1zYIG7PNE4lM9LUYg83NAQIMLDn6Jo4B5cBd8=;
        b=XM1V7QmytQS0YBFFlZ/EgkEOMP69V9Wl+LoxkAlbEx3ChLRT8kOr+Hy0pIgXHFbKKI
         rrjTwggzs5tSiC7qzmu/+8gbI6ynEk99ZdDKrQOZWCR665J6TYxhUvrDW4MAOFFexJZI
         H6pWOyrGA59n+S/Laz5zhnYS9ix9Opd8QSno6+a0ZPkWz2p9p7K6Tu48O5H22Rvrfzbq
         3IdXjfgHgrS23b4nTpmfodTu0nnEonu16SlrebbMKC6RNSYr7cH9u2vMtCGR5H77PDB2
         9zTXcG+hxxUAeSTaTiId25sMQ46wtPPfhsx3Stgc6Z0eiwyerEO81imGe2BJ34a7VaOX
         9vZw==
X-Forwarded-Encrypted: i=1; AL+hErE7MtqFeDgRn2J1P6fLXtC7Br3jH9FHpkktJvrzb9XrwiKsMPPxqWkoxQM5VkK9mQNEjanmxr8fzbiqDiM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQxpvP34jMe7TcAkhSp/Bry7mIcu/4EiSsoH9JJyFWy2yzkMJf
	/TSH5mUqDhj8mId8L9DaAkKiwUq9V8Cn4hex7PAKa0rGWToF9p2Kkk13
X-Gm-Gg: AZFdTZdRnq6k26LBYsVX7Ar9Ha/16+hRrH84VD52RsYz4E4xKcMNate+rG82D6PqbMY
	QFvYLNAvYQo4i4M4YyouuuSR1mHu7bk2hGQOJEfp/95D9WhzTWsLW3gv09+7QwdGCyqoIzI0Uc9
	rbo7q8017NzPlKiAE415zyVsiSKXjjTIT72KMTnVNVCp8uih1k/dsn42eGcNJPM1+DUMtF9Y8r1
	TyC1u/9UK2I80R19HedNMVOKaeQof+QiXA+Pn+Utkej+wNEMoHOsCyiSbjX5PO9HumhNV6kNqE7
	D36bvImMtfl0MWuG42s42sB/eVxT02gipHtStRki+SpWIeWKVNb7IgCFIhrpxWUxYSV/EFzHFJ+
	WggdFU/GTNHy7Eiikfw1ZGe1TOi1rxdABrD3aWXwSxerWq71Yzb2ht3gI1+obIHR5MtOupqiHN6
	NDzlDnvgdeQu7ROkxjKqOT9h5IpELjC0yUZvoWHPhWHPpmYZcdfUeBVurLRVQpdS6wOxo5twtJi
	9daZU5Uz/PCTO6BPWeOsv8aT/rHsnRoYoqiVEn+/nnp8xgXFJ4vWa+DIoXWnAQOmkYgyFfLH6fa
	9L286DrE9wmH2fwjUnVyf1cdyRo3qs0l/5CaKeFKbD7ozSgFtAIqQmtfNN//6JT9
X-Received: by 2002:a17:90b:3c41:b0:3bb:7a8b:5374 with SMTP id 98e67ed59e1d1-3bbbb8dd673mr22400190a91.54.1798703426222;
        Wed, 30 Dec 2026 23:50:26 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm58191804a91.17.2026.12.30.23.50.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:50:25 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>,
	printk@lists.linux.dev
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] printk: ringbuffer: avoid reading committed descriptor in desc_read()
Date: Thu, 31 Dec 2026 15:50:18 +0800
Message-ID: <20261231075019.3311510-1-r772577952@gmail.com>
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

Before copying descriptor fields, desc_read() only exits early when the
initial state is desc_miss or desc_reserved.  It does not reject
desc_committed and does not remember that it started in desc_committed.

A descriptor in the desc_committed state can still be reopened by
prb_reserve_in_last() back to desc_reserved while keeping the same
descriptor ID.  While reopened, data_alloc() or data_realloc() can
update desc->text_blk_lpos before prb_final_commit() transitions the
descriptor to desc_finalized.

If desc_read() starts in desc_committed and copies desc->text_blk_lpos
during that window, its second state_var check sees desc_finalized with
the matching ID and accepts the stale or corrupted text_blk_lpos.  In
prb_read(), get_data() can then trigger WARN_ON_ONCE() or reject the
record, making _prb_read_valid() skip it.

Additionally, if data_realloc() wraps the block to the start of the data
ring while the old block still has enough space for the updated
text_len, prb_read() can also access stale bytes from the old block.

Exit early in desc_read() when desc_out is not NULL and the initial
state is desc_committed, matching all callers that pass desc_out and
already reject desc_committed.

Fixes: 4cfc7258f876 ("printk: ringbuffer: add finalization/extension support")
Cc: stable@vger.kernel.org # 5.18+: 267f1127c0f4: printk_ringbuffer: Avoid needless read of prb_desc
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
Changes in v2:
- Add patch 1 to fix the potential reopened desc_committed ABA race.
- Rebase patch 2 onto patch 1 and update its commit log accordingly.
- v1: https://lore.kernel.org/printk/20261230132311.3226013-1-r772577952@gmail.com/

 kernel/printk/printk_ringbuffer.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/kernel/printk/printk_ringbuffer.c b/kernel/printk/printk_ringbuffer.c
index 46a79ec0940a..c0cb8aef5bfd 100644
--- a/kernel/printk/printk_ringbuffer.c
+++ b/kernel/printk/printk_ringbuffer.c
@@ -444,7 +444,9 @@ static enum desc_state get_desc_state(unsigned long id,
  * Optionally, a copy of the descriptor, sequence number and/or caller ID can
  * be retrieved. However, (with the exception of @desc_out->state_var) all
  * retrieved values are invalid if the descriptor is in an inconsistent state
- * (miss or reserved).
+ * (miss or reserved). If @desc_out is not NULL, values are also not
+ * retrieved for the committed state because a committed descriptor can still
+ * be reopened with the same ID and have its @text_blk_lpos modified.
  */
 static enum desc_state desc_read(struct prb_desc_ring *desc_ring,
 				 unsigned long id, struct prb_desc *desc_out,
@@ -459,11 +461,13 @@ static enum desc_state desc_read(struct prb_desc_ring *desc_ring,
 	/* Check the descriptor state. */
 	state_val = atomic_long_read(state_var); /* LMM(desc_read:A) */
 	d_state = get_desc_state(id, state_val);
-	if (d_state == desc_miss || d_state == desc_reserved) {
+	if (d_state == desc_miss || d_state == desc_reserved ||
+	    (desc_out && d_state == desc_committed)) {
 		/*
-		 * The descriptor is in an inconsistent state. Set at least
-		 * @state_var so that the caller can see the details of
-		 * the inconsistent state.
+		 * The descriptor is in an inconsistent state, or may still be
+		 * reopened with the same ID to modify @text_blk_lpos while
+		 * committed. Set at least @state_var so that the caller can
+		 * see the details of the state.
 		 */
 		goto out;
 	}

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.43.0

