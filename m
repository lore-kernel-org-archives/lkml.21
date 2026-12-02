Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184922;
	b=TBW/DSnFGglpU5+d6yrvfrsa7YazVg+PuhF362d3RovT1dq4WXy3Y4atJqB19xyK6VX8
	 rpz0wvxldNk7baayw5+H6KtmJ/4wzYz93wbysA0JVlKWRIk6UKe4YvPJ9QwFo3Z/hHurh
	 wsO7G2c9qjySn734ii6iukxCvFcdyeHjE+31fza+O6T3EAx+8ec7ZWO3bVsciyu8rM7TX
	 b69qNk/Py/+wtvMufBaURKjwO0wipTkZ+rUDSd70Q8j0A9ZrYhu8iVZxURUp7ThHbbDej
	 0brW5CYVgec5mcHY9gMTb3rJjfOXA9cDVjmoRgTyWMoJmqYyW0eiufcBKMZ0dHQgLww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ABtP+inRoyGBtJHXku2kwQ9SI+Rdzsev45qX3ntwvKw=;
	b=sXLWHbjM40eKqap6rYDm1G4pebUMfI3h+DmaMd/haUyHkSJiU7PstIxSIHJ8BwUzeGUJ
	 KFJ41iYdCrVGQphOiKuITrV66egyxcCUG6I+WYXawxkyBuYcEVa7d11bZI5qMvIu38hU2
	 AU51+8heIay7fJfdODHhkf5wrzzi+TkofevN9DxQMM9hk7D0rro9aKgIP8cULZjFAIaoY
	 I4dtYsYOmTuz35YbJ3qqbUvEVT2vInTwOe/7Ytq/BrBCUHYK9gphzZtS6HzQb6jx2ndDZ
	 FX3bIEuhnNqQLSwvrMRwPqIIwQvbWJTl+cw/EpvkQyjxTt5ZTKgH5QQ0tERsSjGQF6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS6K4w6l;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EAA2606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EAA2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uS6K4w6l
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5786e099cso12990882c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184921; x=1796789721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABtP+inRoyGBtJHXku2kwQ9SI+Rdzsev45qX3ntwvKw=;
        b=uS6K4w6loct/565pk3GqST2ZEzHfgKPAMFIz/fNglPfbhNbUO3ChPVv7xg3OaRrjNi
         OSgH0WaHkKJpmytER9ufpwBRALn4c1FP/ujAHtiewVxMKqj2Y8DGksQ5nHSVdzqeu85q
         vGChjTPjkTngSb1xTE2Kumc1ewQ03eyH2wELr1PV4oaDdovKnbWB7rx1G//ePO7t9O7R
         GIZ1q3MqsDio+Ye25cYbTVcjJY2VnNl6s6eh6ylsPazwWsyU1DyPQaQRHTopyQfGtDjJ
         iulF265nyiRV3rXeLh08SqL1RuCzr56bZ6TjcWYHI3k7tfEhi4JcA6vJShGqO4Fp5N9A
         ZoVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184921; x=1796789721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ABtP+inRoyGBtJHXku2kwQ9SI+Rdzsev45qX3ntwvKw=;
        b=KGCBquw6Z1nto2gWaY0/9Qb4p51p+b1bYHrJAYFUleVN/K0o/CBLbNDCmlYg9F1qVa
         ln6Pgx+8p6FQgLaw9WmU6eWf4GV3dR3psFhDOHM5GhHT1WCaJNRctITPgUK2APW1Vrh3
         zvwmS8p91cCeEwuICJitSYZRrBf+8B8OOZZ/adSTPWYbvekIMxSv/OP3ZfzmBzt5mklI
         YKzsyZ7OhJJdzFi92DMPT3eEvFUfK0wRTaFaFxU+2R3Xe/rXQul+hLJdFQCO86hMJa2s
         m2/hepkHEpIvcRFqQYxbhkKoKzoCvIPfijoFSrFR2KQRu/xx/GeSdT4sVcnLPcQu5INo
         XDzQ==
X-Forwarded-Encrypted: i=1; AL+hErF10gQDIRizqiqH/XYHGYJ6PGJobCT8CejMuXursvZcywfAzfhPsWBLDsOThehIfMJYfHauaKr0B+e2yBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZEqLJoFRConl5YKMC3LZUCoZYAko9EWkhH70stD4/NF/6Jeu6
	qhfxL8VuprmacjZuYxuRqH+YOq1mDNAtUs1GFYwDkz3JIU4upfS4Rq91
X-Gm-Gg: AZFdTZckb+w5gG1oflVtUqWGZO0MyPnwevOmzLnZKqGUXEasl2rWfjqa9Yp5HRPNfuK
	ok3+GNomzspln8jDOipYUqZHEQSe+tNFZG9ad+z2N/KDLcc5Db7LgOAns5EMGxU6BNdsEwJyTA4
	cJfaHFAbKmptO9EfQoG1nP7eaureQ9w6TwOZOX1+VWnA+KjBNb3DAjLEWCKP2fIl+jbf4HzXIss
	0IC9WC82IKgN9z79j8Lb5YK/QQeFPEUvv5kBtKGswBoqOoSF+Vyx6BGzVmwVYkv4w3Dn1x9o2Lz
	YePOsMXqDZdESq0Jre4nbfDn9sTuL96fiYSKHaLS8RXWkQZsB5NgtA4m1XZB6/7/nf3T7Yfs31k
	tNc5zOOh3CWPYIQq+jfBo/5zmFm4o9wzdL0tM2u/ZWVxEAUV2ydaDfZHN3E0UOEn2dycCF0eSHM
	Jc55yql0LfEJsWozF82JhlhR6jNOTvoPl7GfderbtZlpebtAbNY4ZXwMAVBySFX6MscQjFNyq29
	p0dNuh+gV5e5X8cJEOJvu6EqJSYU1ndi9LXvNBQUp0hLa9Om7tdEycZPgp6Cl1IyDq59uxJH9iW
	jnMxGTf2sQo+GZiz2xzra7OxhRv5l9oGcWEP6oPe1PoRpNFmX8oHG/GReS/GvPBIdeC6PsmLMyj
	qNlCK
X-Received: by 2002:a05:701b:4583:10b0:185:33ab:4d55 with SMTP id a92af1059eb24-1b5569101fdmr35904709c88.29.1796184921015;
        Tue, 01 Dec 2026 20:15:21 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:4424:fefe:cb76:64c2])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b59d8c0cafsm35392111c88.7.2026.12.01.20.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:15:20 -0800 (PST)
From: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <ming.lei@redhat.com>,
	linux-block@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Subject: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
Date: Tue,  1 Dec 2026 23:15:07 -0500
Message-ID: <20261202041507.603-1-thanhnguyentuan2007@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

In sbitmap_init_node(), if init_alloc_hint() succeeds and the subsequent
kvzalloc_node() for sb->map fails, the error path calls
free_percpu(sb->alloc_hint) without resetting sb->alloc_hint to NULL.

When a caller tears down the enclosing object on failure (for example,
scsi_alloc_sdev() failing in scsi_realloc_sdev_budget_map() and calling
__scsi_remove_device() -> scsi_device_dev_release() -> sbitmap_free()),
the dangling sb->alloc_hint pointer is passed to free_percpu() a second
time, triggering WARN_ON_ONCE(1) in free_percpu().

Reset sb->alloc_hint to NULL after free_percpu() in both
sbitmap_init_node() and sbitmap_free() (consistent with sb->map = NULL),
and also initialize sb->alloc_hint to NULL in the depth == 0 early return
path of sbitmap_init_node().

Fixes: c548e62bcf6a ("scsi: sbitmap: Move allocation hint into sbitmap")
Reported-by: syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=4138704b4276d9a57251
Cc: stable@vger.kernel.org
Signed-off-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
---
 include/linux/sbitmap.h | 1 +
 lib/sbitmap.c           | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
index cc7ad189c..620480e33 100644
--- a/include/linux/sbitmap.h
+++ b/include/linux/sbitmap.h
@@ -185,6 +185,7 @@ static inline unsigned int __map_depth(const struct sbitmap *sb, int index)
 static inline void sbitmap_free(struct sbitmap *sb)
 {
 	free_percpu(sb->alloc_hint);
+	sb->alloc_hint = NULL;
 	kvfree(sb->map);
 	sb->map = NULL;
 }
diff --git a/lib/sbitmap.c b/lib/sbitmap.c
index 4d188d05d..59879e27d 100644
--- a/lib/sbitmap.c
+++ b/lib/sbitmap.c
@@ -119,6 +119,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 
 	if (depth == 0) {
 		sb->map = NULL;
+		sb->alloc_hint = NULL;
 		return 0;
 	}
 
@@ -132,6 +133,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
 	sb->map = kvzalloc_node(sb->map_nr * sizeof(*sb->map), flags, node);
 	if (!sb->map) {
 		free_percpu(sb->alloc_hint);
+		sb->alloc_hint = NULL;
 		return -ENOMEM;
 	}
 
-- 
2.56.1

