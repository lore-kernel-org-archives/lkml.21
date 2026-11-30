Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014468;
	b=w0qr2sIgZxmY5dZualb7KLWHSAcp3fHydPkTp4rw8iYltFgQq/3yNv7IVpMUKjk997h3
	 CPBa/R7HHk7f98QIYX41p5cJkm3ejHB+IZig6Kqc8tJW8sY3rdoCbZ7FpxGGlxfonnNE6
	 LNbqm/90vpuWSfNfOnYx+M1Mfbr3S9zzhK/87ITM9hqcgdiZNIAkqc7aoddq1SlsXFREG
	 hZaKFQ2tEcvk7rnG5js2CZmWfiSnX1fw2VGTdGo178nuMgNpaZa9q903zIc63CmqhA9K4
	 ItBZvi4dbEbg2Cm58H9I+faoh/4agNbV/pHDh5A7oMB1X1/D7TMCTrny/CActNSDE8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iA6TAFa49R3yDRqFAzt/38k989mis+BQ2Jxv52Wuxn4=;
	b=ozd3JpKFqNxKMnOqCLHZH7a5G5nCi0CglNRuMooCDhK7UgUFzvEu4bmA8qKJQtmzkVbU
	 gxhtHt8sE5D667LWS+G1xe2AAx5ToJo2IUMn/C1x402IguQdU6YFLQHnu9Ck6dEYS87D3
	 Qz/7OQUZxkNmRo2lWHFDFLhh2Y1uWXxxQsSFDKVwnLbthvrPcPvMaGEC+nNHdc/MQYPSQ
	 0WLdHYuuYqzQZrmuz+rSN0Yh9APrkXlGs27XorLLA6MvD4PZX4m4NY0eYtoUXkpgQJedq
	 DAnWgGVVVTiMeuMLSC8L8MzhtDFD1Jm+xpxzgH0KRGoysHnPGocUp9Z4m4rppVnrpDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=l2OJllEN;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B95606A336
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B95606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=l2OJllEN
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdb684859cbso5818184a12.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796014467; x=1796619267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iA6TAFa49R3yDRqFAzt/38k989mis+BQ2Jxv52Wuxn4=;
        b=l2OJllENkdFf44DWvekIJsjAZSnBcnE1GsNr5ycJqexNJHt+sMMij6fdnwPIqFehPF
         tvYigH3CMkeOQmh6PDB/8XrYK09qV99Vyvt1Gkc/fIqn1WKvYvjdD+XTWSMWUewETDcF
         SEtDD4D+QWCvYj0v3X37FNOtvhSNBPcFP7BE4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014467; x=1796619267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iA6TAFa49R3yDRqFAzt/38k989mis+BQ2Jxv52Wuxn4=;
        b=XFDb91fztJlWVfM3El6lVtHzB31o3TgGBb3ABwDhu1Esyobr3ADAQjujCdneXfrYEN
         8f6Grn6liT+UBRecUBWd9aXy8Wos7z6Szp1K4ePQGwcRiSu8cN/UMNQp7A1BlucfTyjB
         7CAwSyEppyKj4tgwS3gDx79XqsXgQsX5W3rLQOCdz90OtDLE8zQJb43EcTYeeNU4wNG3
         xj0HweoZc7rMVgN+s+FAt5bgrh9+k1IdoDqnP3IXM7T7t3+GE4Py/U0txdKop89IiAeW
         Sio8mq06Sm59jnzfxcYtxk6L5A16VnVYZdDlEFPIO359KrisbPeuZuk4q+6D4nBVP9Wu
         QGGA==
X-Forwarded-Encrypted: i=1; AL+hErEmmrWfxreZSrZdg1raSFsYQRfwSR2/4sSIxKq/8XbuelspuUi5Jm/Ek0mzxUgxsmYZ0oDAcGDv7s+YNmA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9H4mfkCzh2tynQCpPhd7jZ0qs6qV7txUZIZH+8Prs6k8KMWeCZ
	KO/8/6RJPjG0kZUXxVbdir9ZnpMJCaVsUjEgkxZq/9KHSfCLZt8C1ctacmnJsFSN4g==
X-Gm-Gg: AZFdTZeIB6cmGsKnCkujCXD/2jQITrxAvuQu95ASKoCyqncGaCza01SmUbhPXBHeKdB
	ZmyN0OkluEzXy+XE10D2ZGA1KWKXh7AH4AwHrpthp6stXWr6QJciRwls/kIkn/s3SxFS3TKR1GY
	9RssgPruZcYH16Y8PjB4JAVMkqmD1NChPrgdvMnPGNCnHwNWQ2n4Nqb/Pjct97zo/UoQu5fd3mp
	tt0//OLtFOf+6QBh5cKxUW1w1g+tHVCa/sRZJA3aebUgrG1o1ja3I3CQkBNbjv/U2o4x3wyl4DR
	K58sRZWERDbCnIK07b4JRp+I/FkQnjdokym8DNoiUsLN8DYwxFAXrIXKPN5cCu2h9eh0dDfSOTy
	q5bqZrR3yMw6j0o2Q4jw0oYAkAF6dkBfHZfX/AEIba5K6ku06LhaI3OvD7pr4E4ptfKt6Ultix/
	l3mUyXqMez75kJsJzKDyO7tficO56/Q/iCT4oZl2mDG/Cc2de3unMleJjA9QnD9xfZq8gP8Yp2i
	WtVLrGolILBjzJAS9wa2AWDG9j0ztfI87//dBFBXvzbROKypPBBlHzLghmQIYTeNS6YsQkteMDF
	s1J2xIu52RDtWuXxSnPxZEV5aFXKX+gtnQONf/k/yHBj2gYFVYKRI4JeZ6NbxVn4sCRQFz8nyP9
	iE8rvCjfG2GJC7a2kzA==
X-Received: by 2002:a17:90b:1a92:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b41c85283fmr32477454a91.6.1796014466933;
        Sun, 29 Nov 2026 20:54:26 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:e1cb:bd66:877f:94c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b409330ae8sm53558632a91.7.2026.11.29.20.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 20:54:26 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	stable+noautosel@kernel.org
Subject: [PATCH 2/2] zram: publish streams under lock in zcomp_cpu_up_prepare()
Date: Mon, 30 Nov 2026 13:43:39 +0900
Message-ID: <20261130045410.68479-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261130045410.68479-1-senozhatsky@chromium.org>
References: <20261130045410.68479-1-senozhatsky@chromium.org>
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

zcomp_cpu_up_prepare() writes ->ctx and assigns cstrm->buffer and
dstrm->local_copy without taking the stream locks.  Because those
unlocked stores do not pair with cstrm->lock or down_read(&dstrm->lock),
a task resuming on another CPU with a stale stream pointer across an
offline/online cycle (via raw_cpu_ptr() or for_each_online_cpu_wrap())
races with zcomp_cpu_up_prepare(): on weakly ordered architectures such
as arm64, it can observe a non-NULL buffer before ->ctx initialization
is visible (missing release-acquire ordering, and a data race).

Publish ->buffer under cstrm->lock and ->local_copy under
down_write(&dstrm->lock).  The GFP_KERNEL allocations must stay outside
the locks: they can enter reclaim, and swap-out to zram takes
cstrm->lock under fs_reclaim, so holding cstrm->lock across them would
create a cstrm->lock -> fs_reclaim -> cstrm->lock dependency (the same
reason zswap moved its prepare-time allocations outside the mutex in
commit 779b9955f643 ("mm: zswap: move allocations during CPU init
outside the lock")).

Fixes: 2efa9e9eb4db ("zram: permit preemption with active compression stream")
Cc: <stable+noautosel@kernel.org> # depends on the zram R/W stream split, not in stable trees
Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/zcomp.c | 28 +++++++++++++++++++++++-----
 drivers/block/zram/zcomp.h |  4 ++--
 2 files changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/block/zram/zcomp.c b/drivers/block/zram/zcomp.c
index 365845af465f..d05f3cbe6d9d 100644
--- a/drivers/block/zram/zcomp.c
+++ b/drivers/block/zram/zcomp.c
@@ -162,8 +162,9 @@ struct zcomp_cstrm *zcomp_cstrm_get(struct zcomp *comp)
 		 * cpu_dead() from releasing this stream under us, however
 		 * there is still a race window between raw_cpu_ptr() and
 		 * mutex_lock(), during which we could have been migrated
-		 * from a CPU that has already destroyed its stream.  If
-		 * so then unlock and re-try on the current CPU.
+		 * from a CPU that has already destroyed its stream (or is
+		 * still rebuilding it).  If so then unlock and re-try on
+		 * the current CPU.
 		 */
 		mutex_lock(&zstrm->lock);
 		if (zstrm->buffer)
@@ -192,8 +193,8 @@ static bool zcomp_dstrm_excl_trylock(struct zcomp_dstrm *zstrm)
 	if (mutex_is_locked(&zstrm->excl_lock))
 		return false;
 	/*
-	 * Pin the stream.  The write side of ->lock is only taken by
-	 * zcomp_cpu_dead(), which also sets ->local_copy to NULL.
+	 * Pin the stream.  The write side of ->lock is only taken by CPU
+	 * hotplug callbacks, which publish and clear ->local_copy.
 	 */
 	if (!down_read_trylock(&zstrm->lock))
 		return false;
@@ -332,6 +333,12 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 	void *buffer = NULL, *local_copy;
 	int ret;
 
+	/*
+	 * Allocate outside stream locks: allocations use GFP_KERNEL and
+	 * may recurse into direct reclaim (zram swap), which acquires
+	 * cstrm->lock.  Initializing ->ctx in place is safe while
+	 * ->buffer / ->local_copy remain NULL.
+	 */
 	if (comp->cstream) {
 		cstrm = per_cpu_ptr(comp->cstream, cpu);
 		ret = zcomp_cstrm_ctx_init(comp, cstrm);
@@ -366,9 +373,20 @@ int zcomp_cpu_up_prepare(unsigned int cpu, struct hlist_node *node)
 		goto err;
 	}
 
-	if (cstrm)
+	/*
+	 * Publish under the stream locks to serialize with tasks that may
+	 * hold a stale pointer to this CPU's stream across an offline/online
+	 * cycle and to order ->ctx initialization before buffer visibility.
+	 */
+	if (cstrm) {
+		mutex_lock(&cstrm->lock);
 		cstrm->buffer = buffer;
+		mutex_unlock(&cstrm->lock);
+	}
+
+	down_write(&dstrm->lock);
 	dstrm->local_copy = local_copy;
+	up_write(&dstrm->lock);
 
 	return 0;
 
diff --git a/drivers/block/zram/zcomp.h b/drivers/block/zram/zcomp.h
index 39efefc43a13..b9a2b57a649b 100644
--- a/drivers/block/zram/zcomp.h
+++ b/drivers/block/zram/zcomp.h
@@ -57,8 +57,8 @@ struct zcomp_cstrm {
 struct zcomp_dstrm {
 	/*
 	 * Pins the stream: held in read mode by every user, regardless
-	 * of the decompression mode, and in write mode only by
-	 * zcomp_cpu_dead().
+	 * of the decompression mode, and in write mode only by CPU
+	 * hotplug callbacks (zcomp_cpu_up_prepare() and zcomp_cpu_dead()).
 	 */
 	struct rw_semaphore lock;
 	/* Serializes users of the mutable stream state: ->local_copy, ->ctx */
-- 
2.56.1.839.g22a8290db9-goog

