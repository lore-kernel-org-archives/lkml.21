Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045328;
	b=RtJf4KMzm9iYrc112itnq3GM+LQtlAmAaWwGE4P85ApOHh7dJ54oocgHS8lVRlXTh/Tl
	 y50MlTx4dn5I0SvtLfBg28lcBfzYoQReKNd+HBIC62AGjYFar1DJ2Argp+xdFSXpIQS8j
	 NsZ8ISMYdKVH2dGzVJOt/+mIbh97xeLAqsCUeyURL+wDxGNFHep66fjo6NC/HNWBFBT0D
	 clUpTNg85u6nZuN8zxl2HxsldLZuqU9z7+xr2iOlYwSuqHg3FFLOeOiUuYOTZP+phgrT4
	 XNzfmm0kjKVFokVBgPD0mOQxBEqe5gKwbWLvGWQfNOwzeCu7xoeyWXuTx/DTyAQ3/EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HxN8//CZDxQmtXxslT4uKC+lift61LVDt/gi622gewA=;
	b=S8hJzISTknmmmEFVR9ah2l3zCKO5T7xLuIQd02u2uXP/IG7eWHBfNnkZXZr1VNBSUiIB
	 krtY6nzBI6DHreyTBxZJa94y2u5S6puKgc9D6SE2DN8sDfO44cmODUAOSTGv98DosBQ0N
	 Sx/G7flVGhsKws8p0VlemSeB7bKP8bYfUnPcVfMsW1m0AzuY3xdqIpPoEh0f3EZhFTnjc
	 5Lnhh+264msewPbuM1R3HiSzRWBcBDC84e350u2MKtK8fPRueKr66hv+ucWfItvaZjIix
	 fQxYYryVRWpuxyvAzak2XQvAVE12Qxdg8uM5Rxh1UXA4GbLsM7aA80FzJ7ii9OzmbWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSRJDLPg;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380D8606A683
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380D8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSRJDLPg
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab58f2d41so4698531eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:02:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045327; x=1798650127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HxN8//CZDxQmtXxslT4uKC+lift61LVDt/gi622gewA=;
        b=JSRJDLPgDjugvSA1b+TVwO/P+RPboq4e+lqbRS4CSk6ae6M/06FauP4wI8QJKqiyYi
         RvIOQ+53a01mKObyhAzH417b4gwa9ndiUQgU4MpDi2SPHkegiwHpp7iO1SpgRsXx/n0l
         vtOqT6Dt+v4HruOjjUikH8uflRCx3Z/MsILdIAM0kJ/wr7BAKWZ9MMT1swfh0O970hxX
         OvZdEtyIE5LHZEE2Drbze7Fv2X0afTXJdC3CHA+HHQRmv7L5voVQUokv2tdYyOC+nlQj
         /eEKzpljfm/0BRIU9QWtmtgAJwedke/j5RrDk7VZj1IPxaSYxz9sk6MrGJGga7ZNrVSW
         ZJ0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045327; x=1798650127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HxN8//CZDxQmtXxslT4uKC+lift61LVDt/gi622gewA=;
        b=IL4cS694HQkNdlClPmXGvLyilUkKRr9UTEkmk8XIFJ99doeH2VHiqqGGjG+9N33DmK
         uaD18cqffTs+8H2tJitgpalwsuPVGrfJSX7jmmpxlCcxHtrYnPH++XBtEAr0qvjMjekb
         x0VTvAidm1t+z1EnFo9RLL5URg6wMJrlAg0CTiqZ2vUIs706Kjg3L0Y8QAZ2MovEKpeH
         Grokh/i1pCVgtvg18M3bdyb1fftnIhCfRfaZB3RVwDZNxJXHoE3wRgTZD6UhUagE870H
         ol1dpTMv4DulJ49MJctQMuXkVNfi0Kkia/TQ4KKjO5KhVAptgst8dex1XJp7DW5mne0c
         QOMg==
X-Forwarded-Encrypted: i=1; AL+hErGO9pcsDA4IFD6vzCw2I/JV7YsPxnO239d99MpdPaI1WnO+CIQ+B2OQESFw7EhXyk5mbpUj0K0RRxIEaco=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqvRjt8+kbH24uQQNooApS//8572if4Vjk3ZwKL5Ge3oC4iVF4
	FiuqB0pmkrdrtPn+lzoYu91UFGAvb/L0twXZuPgrtjkGMm7mkqxp24Yi
X-Gm-Gg: AZFdTZe7q0gD+dsAcDdTqXW7PWh89HBoxiWJT4+lM2sM9n2ZWs5DQsHpjjho0N0hyeO
	o3CQGzMWKYXG5cvl4bsWg6q4SPHFmuQ/CG305ih6kbC+1ydkdghknXirkjk401UThEC85Gh4L9B
	ISEvkvGkM+MuRFOMK8VSOd02ogwZXhOSsPX9iAHH905prKHDdOquXICvwqtFbwFCdUJ9m4b4nmu
	ESu1a8MVH9z5l8S0kOyBBz4UN7ubRQAoUS6BVOGSlwSSNkiRYR8Y1UgKddhsyaCicBoomUTDszc
	QwgLqAUpZvSwNvJZJk1vYvSsEjaMfFkxFZzQwbX2jZ7Xhu5XwvsjrAUPVv/JT/GBbuaO7qvdfkR
	b/Gm+hUBq6C+RyDoR5rJBWsIKAQAnVpULHPhEUIus/Gm8dKyZzrSse7l7nSrY5W3ixWqgYMERrd
	5lpBS8dNQD9odw3T49U9ydNM+fklnw1mgjjuaZSV/nRLHqJ1NCa1dI6Ab886Y3IkqTkCybeDeGG
	sxpBkNrNa/8HOp4gEfNVW3EAZW/WObGAI27MB7msNeygT9QWOnyEQvDFyCa3s6lSgxJaa7R54Qr
	x6dS6k2hpAuLdypKQW7MTniT11gGYz6mieKb48lVEj3wZrnTzZ4nEPkEiqB5NuvZbooV0voFk81
	+bOL1BPmHy09ZVIY=
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr5425664eec.31.1798045327240;
        Wed, 23 Dec 2026 09:02:07 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm4576333eec.1.2026.12.23.09.02.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:07 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: keep disksize grow pending until zeroed EOF write succeeds
Date: Thu, 24 Dec 2026 01:02:04 +0800
Message-ID: <20261223170204.76176-1-zhuruofan.zrf@alibaba-inc.com>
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

ext4_iomap_end_bio() clears EXT4_STATE_DISKSIZE_GROW_PENDING before
checking the bio status, and ext4_iomap_discard_folio() clears it when
the zeroed folio is discarded.  If the write of the zeroed EOF block
fails, i_disksize can subsequently be extended and crash recovery
exposes the stale contents of the block.

Only clear the pending state in the ioend worker after confirming the
write succeeded, and leave it armed when a folio is discarded.  This
keeps disksize growth blocked until the zeroed block has actually been
persisted.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/ext4/inode.c   |  9 ---------
 fs/ext4/page-io.c | 13 ++++---------
 2 files changed, 4 insertions(+), 18 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index e15b4b0..0ac5260 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4448,17 +4448,8 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 {
 	struct inode *inode = folio->mapping->host;
 	loff_t length = folio_pos(folio) + folio_size(folio) - pos;
-	loff_t pstart, plen;
 
 	ext4_iomap_punch_delalloc(inode, pos, length, NULL);
-
-	/*
-	 * Clear the disksize-grow-pending state if the zeroed EOF block
-	 * fails to write back and is discarded.
-	 */
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
-	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
-		ext4_iomap_clear_disksize_pending(inode);
 }
 
 static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b..30eea5b 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -669,6 +669,10 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 		goto out;
 	}
 
+	/* Keep disksize-grow-pending armed until the zeroed block is on disk. */
+	if (is_disksize_grow)
+		ext4_iomap_clear_disksize_pending(inode);
+
 	if (!(ioend->io_flags & IOMAP_IOEND_UNWRITTEN) &&
 	    end <= READ_ONCE(EXT4_I(inode)->i_disksize) && !is_disksize_grow)
 		goto out;
@@ -743,17 +747,8 @@ void ext4_iomap_end_bio(struct bio *bio)
 {
 	struct iomap_ioend *ioend = iomap_ioend_from_bio(bio);
 	struct ext4_inode_info *ei = EXT4_I(ioend->io_inode);
-	unsigned long io_mode = (unsigned long)ioend->io_private;
 	unsigned long flags;
 
-	/*
-	 * This is a disksize-pending I/O: clear the disksize-pending
-	 * state set in ext4_block_zero_eof() and wake up all waiters
-	 * that will update the inode i_disksize.
-	 */
-	if (io_mode == EXT4_IOMAP_IOEND_DISKSIZE_GROW_IO)
-		ext4_iomap_clear_disksize_pending(ioend->io_inode);
-
 	spin_lock_irqsave(&ei->i_completed_io_lock, flags);
 	if (list_empty(&ei->i_rsv_conversion_list))
 		queue_work(EXT4_SB(ioend->io_inode->i_sb)->rsv_conversion_wq,
-- 
2.50.1 (Apple Git-155)

