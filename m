Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558685;
	b=lm8DwdD5jERHMWCUnGE/njwqGP59Ik+mua6QApywb0Fm7WsOZAY2QpaNZn86qsX3Ca1B
	 /EzKSdNp2iqJsAzRHfAgiT7YMRZT1LFq3jCVjShLW/6DHcNSDaKceNJL+cI1C5zzg3RCo
	 6V+K+rCh66lcaxVRc++DSKFD0OzUHpkMe/AucqBpkjkxjOd/GK5NFvCDTvz8dpwFMQWEe
	 fY8W+HfOj94vvSIbprtvlkex89hZfgAjeAhgxes65QfB5+JvQJAIZ9ecas2N/aOb08Cxw
	 ykSaHbdATtdzIDRZD0fZHRGpbPvzbt+Jr67aH2ybhdzKIxahGQitWMDqHIFfVS8Piuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YmNIsP2hlM0O+E+SmTyFtOk2dANFoNJJYZzZq0ByV9Y=;
	b=uqBH80R7rBdotVpO2D/kBrksto6kl8QQZkgi9iUODOJkzqFbs6hbNg/6COQOqIk+XTpK
	 boSvirqB0YaFhuW2X/jyTRYBQHG9KTA2SlYubZitNTg7mHaVPs7U2V9XTdZQNvm30x0LC
	 4RoFjV0L+xb0vPGn5F+aIkbVc+yIZ15AVW+xIJ4AiDsqZrmmWXUoXpzlEfJoFjTt+SIen
	 CEtIpvTAY24vwb6iiOuA/P/gvTfLMtunBQRLRyd2XSkotrMr7h+Hz5C3UmJVDVbp6ISFj
	 2zy6oGqxeEWVcWAV4WbpjEXIMJYGrxyJ8/iVw8p8UiDln1lIQgAdPT1fzInBXplXeRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KtGa/dtt";
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED89606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 12:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED89606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KtGa/dtt
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1067025b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 04:04:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796558684; x=1797163484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YmNIsP2hlM0O+E+SmTyFtOk2dANFoNJJYZzZq0ByV9Y=;
        b=KtGa/dttcfZ5YSBP3gMn0FTZOtAq2ioeKBUY+hZjH7ZafN/J/gvZvdKXKW0egGDBp4
         ySHRUdxyJDHtyAsA84WZiM6q9zNclVO3p2LixBMznjVJkWE+oe2or4Ypo0xq0VfrNShS
         /xYH4kltZfF59zTPwcRi7HcGTsuUpxqGEeasv+xwNlFuU1WXQe9d+bo7wkhuMa+Y6rsV
         51u3MTjdqt9IuO9+x4e8UVJZ7IzaZj5ZZKROV9ENdeX3yuUSzuWg55pvfkr7Op/scO9f
         c1Nx3raGzGLk69mQUJMkIH3XNuf0BJU1BPhpcySg7cEC7J3MzL0ziG6xW3PewYEwOiSo
         EEDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796558684; x=1797163484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YmNIsP2hlM0O+E+SmTyFtOk2dANFoNJJYZzZq0ByV9Y=;
        b=Gpmv1dDTRmnJUeT8WzdK9bEguVcJCgU0xFFBrcjmgbtN6yA+0DEOZzsBY31wa8vG8B
         MeLVwxo2CwQ8V6SVL/K4tL1dkM/K2VNxnC1IlrJojuLxI9ldH7fWttnZktXMjB28Vckr
         pIj9gyBX7K2wck1TwlL50ymm0/PjM31O13U65gN3BcbxqOqWEcUZedxZn2N+PW5bBLGx
         CXvGRqH9H/sbY7DboZu0WLpb2G6Z+YsvvcXDWJQHm9AnTV1qBIwuDVKXUHSzJMTw/94j
         c9Fvcd/bYHHmjJtrISglWgYRSOvs6ViD1GzhCwgcgWGI6anXPXN4eQp5hzu1horIFTQI
         JVJA==
X-Forwarded-Encrypted: i=1; AL+hErE0uA5OPi+Br1Vqa/BmRXMkv1k3isNBGbLu+q1DHA6a4M7NweuTMAnzbKXh1a+HFYix8p9E6r/QPFN7ftY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfXri+erXlY7nKPp0yu5vH2xa8yKbBRLpSWsbBsc2QaT/kjU4d
	ttgodK43sugQWZVwRipC+wAbOolq/D5C6KMUtvJ1TQAkREqeh7YBG0RW
X-Gm-Gg: AZFdTZc+qq2pD6zopXxT+t7sHF0OgM/ScAhmLHUFhcF484u3PdEgMeMCq5dW+WJ7mud
	3HoIom1HOcDo3RBBj2mKnx/jE4zcru/1XSFmTZER15WFs7XwRj7sfjI6mOzsBs5fBR7F0ojUvpM
	nTGrfLrMJhZyqQunWQPCkTwwU74hhk7HGzwGO0p5xzRE7mGomXXoZqTyUuBwdnB7CVqy4SXBHC7
	Joo0b4U7IgF1Z10ZAwuLbvLaQgDmGQyCAzD2le4k8uJWa3bi5DIs4+UTvo6pJGtaUvAkl1/kuK3
	T3g21F0Zb0jwvbgteKmh9Ig51UaNwZrD8MA4N8GMx38aTICsPqLPAs8sucf33RMXxp9GDh9UbQH
	OBcSzVED+OAQI3eDnNfxic23zwR+rCAJsAYn0+J2EXrHP44FnC7WijPPnB207Xm6FTGQPgCfmXG
	vjMhqGrt4PZZzS7+qan4ioAuF9k2M4fO62xT6wpF2rZ/1+czVJRmrm48udvvoGhGYf9UNky9MRd
	LRyvhIAT7EfRZaqvZMr/sm27NJ/rYynetJfONgSWZZ2eibA/9jjdbdBJmGZp4wpwJfVDthgzLWG
	y1qBPtIO5fEDLcmTQTlkxonwCWmgXxv7OkgEVS9R7g==
X-Received: by 2002:a17:90b:164f:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b5e067af39mr6837667a91.39.1796558683954;
        Sun, 06 Dec 2026 04:04:43 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm4726463a91.2.2026.12.06.04.04.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:04:43 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: David Teigland <teigland@redhat.com>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gfs2: free loaded journal descriptors when gfs2_jindex_hold() fails
Date: Sun,  6 Dec 2026 20:04:36 +0800
Message-ID: <20261206120436.487394-1-r772577952@gmail.com>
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

GFS2 caches inode metadata in per-glock address spaces whose glocks
hold raw pointers back to struct gfs2_sbd (sdp), so every glock address
space must be torn down before free_sbd() frees sdp.  During mount,
init_journal() assumes gfs2_jindex_hold() leaves nothing on
sd_jindex_list on error:

	error = gfs2_jindex_hold(sdp, &ji_gh);
	if (error) {
		fs_err(sdp, "can't read journal index: %d\n", error);
		goto fail;
	}

gfs2_jindex_hold() loops over "journal0", "journal1", ... in jindex,
looking up each inode via gfs2_lookupi() and appending a struct
gfs2_jdesc to sdp->sd_jindex_list.  If an earlier journal succeeds and
caches a metadata folio while a later journal fails lookup (e.g. -EIO),
gfs2_jindex_hold() returns an error with the earlier entry still queued.

Jumping to fail skips fail_jindex and gfs2_jindex_free(sdp), leaving
the loaded journal inode, its glock address space, and its cached
metadata folio alive past gfs2_fill_super()'s free_sbd(sdp) call.

When memory reclaim later evicts that folio, gfs2_release_folio()
recovers the freed sdp via gfs2_mapping2sbd() and calls
spin_lock(&sdp->sd_log_lock), causing a slab-use-after-free read (3168
bytes into kmalloc-8k).  Triggering this requires mounting a crafted
GFS2 image (CAP_SYS_ADMIN) followed by memory reclaim.

Jump to fail_jindex on gfs2_jindex_hold() error in init_journal() and
remove the now-unused fail label, so gfs2_jindex_free(sdp) releases any
already-loaded journal descriptors and their glock address spaces before
free_sbd().

Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
Closes: https://lore.kernel.org/lkml/CANypQFYTi2tsHRJX2i=KMvSXy29ow5v9xj90cB3a5B-Jd5bygg@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/ops_fstype.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/gfs2/ops_fstype.c b/fs/gfs2/ops_fstype.c
index 6ec47376aecf..cb1b8ab65bb8 100644
--- a/fs/gfs2/ops_fstype.c
+++ b/fs/gfs2/ops_fstype.c
@@ -713,7 +713,7 @@ static int init_journal(struct gfs2_sbd *sdp, int undo)
 	error = gfs2_jindex_hold(sdp, &ji_gh);
 	if (error) {
 		fs_err(sdp, "can't read journal index: %d\n", error);
-		goto fail;
+		goto fail_jindex;
 	}
 
 	error = -EUSERS;
@@ -826,7 +826,6 @@ static int init_journal(struct gfs2_sbd *sdp, int undo)
 	gfs2_jindex_free(sdp);
 	if (gfs2_holder_initialized(&ji_gh))
 		gfs2_glock_dq_uninit(&ji_gh);
-fail:
 	iput(sdp->sd_jindex);
 	return error;
 }

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

