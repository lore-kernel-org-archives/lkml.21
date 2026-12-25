Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239618;
	b=eo6Cq/t7ext7tKPF+b5ju+bzuLXJxQsY84N9deKNi10T2FeaSQTar/X4+nxaFGgPSTJa
	 Uh1tFNXU7opdBOW5OVAbF0z687yffo0h5QyoiF5oM4snj8gXgxPwYllIyEKaOM5ujAfAT
	 SYMjDAiyLmEu51ry0Am262q914VEXBBFasTym/ZhDCrC24CQxRcq8XAGkC8HMEbp7SlL9
	 6wMiQBFsuqSaDbPctjNYZwk96U/l1/qiSbnpv68OodV8U0zuSM5plCE0gHX5acefuy/4+
	 h5CHEh7Ys1RAy+J/Bw5HW8h2Qh9UoWuuUU/ZIg7MV0c2F+9Y6a8JkaMbq5URnMgojcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239618;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RDZS4QmXdIDU5zEzvHJkch1lDXe6Pg3pgkgghUQbjpY=;
	b=RPG4ZWRrq/tB/BGGyMvXaCzu8b/dLiRd3FU4YDnkgnIDjoA5QwC8Ym14StBUvc/MZnmk
	 qT6K2ot/h1gRnULYVummn3Kfz+0hdmkleIaKyjrb/2fEiJwYD/UfreQEkuYTuoWp6snwO
	 ZySFM7HH8+DeQmXNrwXi9sPmZv8Fo1PWYWgOCIh0LbTSWDDipcdKrRRh6uNAuilba8zKq
	 rPExDhUeMWtW7GPAhbFu6xHTRiqrUvzk11PBq5Q9CL7cZ4JWc5a88SnGjTEHrx6JOuduw
	 U1McgFl0cL7wi+22OxMppHsvWjoXvh55UsnbP2Ua6G5Or6kzr3RKy20M27ADBHZsnGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NNmgGMyV;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 350EA606A322
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:00:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 350EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NNmgGMyV
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38acbc73b74so3743071eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798239617; x=1798844417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDZS4QmXdIDU5zEzvHJkch1lDXe6Pg3pgkgghUQbjpY=;
        b=NNmgGMyVPuPuN7viAMfRCH9Wk9j6xjoHm77CLQ8d6UYnU95mFv4Ihx29dHYsK+TKo3
         XCa+9jjnmHtVIeFZ4/SXgVcAwx6ExjR7oBgzxydo94GYNgDD+Q1GbzBjhbVREhBVnfrm
         bF/NQ6B2gYAsr6mLjG1Iq1LH64HfKa/8DUZ4hrNnrF5b7V0N18nkh22CUofmgGPHTvED
         dW8TDa6lEpXcX6Wxiv/CSIXew6kqqmgXwKLDpiM6Pv5/s2+1MI5/Yceh69sL/uBKF6Io
         DCkOX0RS+lgTn7lomalsfPH147k0qPFb/hNatXxJDmbBm8203hY0FplAIRUdr/Bgx+O/
         y/wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798239617; x=1798844417;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDZS4QmXdIDU5zEzvHJkch1lDXe6Pg3pgkgghUQbjpY=;
        b=Oq1XsSo5Usfk7EWxuP7Z2D6U5oxGrI3fxaM/weHmF8ynWNyo/Uv57pVnRSTBZoC/PG
         P9kmVcZ56mQ8ZIxZX3qllSb64NgDU+psh6uBqF4z1wwqBrauBtFQudbVaheHz5wp1KfW
         qOJ0swA41e2EzilFONUs7CEm88E0K1qEtfi/lVBi0U6ZDETjxo3iJH9O3FgrnT8jLP5b
         FjJpiApXroql4OCcC1l5ey/ZAYB6sLatbH/dIIAtR+Ky0ZL8Lf3/5Sh/qaIiLbCho8ZX
         rsJA71RR8HryE8ew2pU4EMymE7IJDA9ZGrfDAq0C+Jmlat/2F4UL3qyp9G0jKHdiEaMP
         Oo7Q==
X-Forwarded-Encrypted: i=1; AL+hErGpw0Rub9iZjR/IVdhOziRcpQV/QORdXokxVG5x1cLfh4gxJYQvF+8pRcsRhG8qfzZJILk8/FILnIMzasg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/l8+gj28yf2tX3+Q/SbYKyR/iCpdBEJ5RbIN7EvXKhy4ZbLeE
	PC1cM9EP85RyYrR+773S2gv2ziWNl0CTzRUGH5VA0ePE8KgWmsuyNOIX
X-Gm-Gg: AZFdTZeOTqBIGtosDq8KS6j+tFQyQIMMzNrGJ6IwHqDnbVIgNUdbLyBWqdrQbn63E95
	EXqIqf/B13AfOWvXXrbCUrsGEq0pwBL1tJww1YzNwveigiMwhVdCtCyMWrO7Qd4F++8lMTv6P+d
	4OSTvFIVZ/8LQchzZtooYm7oTC3iCoVk9ykptjGP7SCLJsyDWF0ks0V3FLADIAWPND3WbWbvHLt
	XHflOA6LmoeErR1sl+zIE6Ulow6MCvlTjiH4aq22kljDSmrmLI3qYPb0IGwVayM3MxmzC4jElld
	QCBWdfy1flRGSIMlv8QJuzAQ7WClpVgrIi6cCyTWYTJJdF4E8Xe94xSmhLyN06sQDoGVAtRBe2E
	QVy6BSMw9Lueren/jcKFzamhKTDtt7lmTrb5n2YFM7xv9AD0O2O0nPDR8UQrO403mc04jI8ZTYf
	3tBoGlIuKnFG9rKfa2tsh6jpVJ/HVUixtWMk2fcmFInd3ABuzgfMJQLqvyHuuB5lq1jP01IqQU+
	XRxfHQMYbKe1rQXLbpmFTirh2Y50Rz1GUkLrS/XWrK4P3C37QXssBj1ejznFnAGqG8Qn0h+9rua
	WzutffSDkT8XliAntzcdnB+GAhgpBs6gdW261l6sfZFlAOta1/hkSYHsbwHXFI4VwHLLdUg9wu5
	z+qGB
X-Received: by 2002:a05:701a:6962:10b0:1c6:77d1:15a2 with SMTP id a92af1059eb24-1c9b9c97489mr12340882c88.5.1798239617054;
        Fri, 25 Dec 2026 15:00:17 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:21a0:c046:b8ee:b921])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm61189486c88.14.2026.12.25.15.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 15:00:16 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: christian.koenig@amd.com,
	phasta@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	linaro-mm-sig@lists.linaro.org,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>,
	syzbot+cba1a1f459230395a076@syzkaller.appspotmail.com
Subject: [PATCH v2] dma-buf/sw_sync: Use dma_fence_get_rcu() when signaling timeline
Date: Fri, 25 Dec 2026 20:00:05 -0300
Message-ID: <20261225230005.13541-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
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

A thread dropping the last reference to a sync_pt decrements
pt->base.refcount to zero and enters timeline_fence_release(), where it
waits to acquire obj->lock before removing the point from obj->pt_list.

If sync_timeline_signal() acquires obj->lock first, it still sees the
dead sync_pt on obj->pt_list, and calling dma_fence_get()
unconditionally triggers a refcount_t addition-on-zero / use-after-free
warning and crash.

Similarly, sw_sync_debugfs_release() called dma_fence_set_error() and
dma_fence_signal_locked() directly under obj->lock without checking the
refcount or deferring dma_fence_put() outside the lock, risking a
recursive obj->lock deadlock or signaling a zero-refcount fence.

Use dma_fence_get_rcu() in both sync_timeline_signal() and
sw_sync_debugfs_release(). When a point's refcount has already reached
zero, unlink it from obj->pt_list and obj->pt_tree under obj->lock and
skip it; otherwise move it to a local list and release the acquired
references after dropping obj->lock.

Fixes: e531fdb5cd5e ("dma-buf/sw_sync: Avoid recursive lock during fence signal")
Fixes: ea4d5a270b57 ("dma-buf/sw_sync: force signal all unsignaled fences on dying timeline")
Reported-by: syzbot+cba1a1f459230395a076@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=cba1a1f459230395a076
Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
Changes in v2:
- Unlink zero-refcount sync_pt entries from obj->pt_list and
  obj->pt_tree when dma_fence_get_rcu() fails.
- Clarify the sw_sync_debugfs_release() changes in the commit message
  and add Fixes tags.
 drivers/dma-buf/sw_sync.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/dma-buf/sw_sync.c b/drivers/dma-buf/sw_sync.c
index 8df20b0218a9ee..109e9889ce8bc0 100644
--- a/drivers/dma-buf/sw_sync.c
+++ b/drivers/dma-buf/sw_sync.c
@@ -221,7 +221,11 @@ static void sync_timeline_signal(struct sync_timeline *obj, unsigned int inc)
 		if (!timeline_fence_signaled(&pt->base))
 			break;
 
-		dma_fence_get(&pt->base);
+		if (!dma_fence_get_rcu(&pt->base)) {
+			list_del_init(&pt->link);
+			rb_erase(&pt->node, &obj->pt_tree);
+			continue;
+		}
 
 		list_move_tail(&pt->link, &signalled);
 		rb_erase(&pt->node, &obj->pt_tree);
@@ -326,17 +330,32 @@ static int sw_sync_debugfs_open(struct inode *inode, struct file *file)
 static int sw_sync_debugfs_release(struct inode *inode, struct file *file)
 {
 	struct sync_timeline *obj = file->private_data;
+	LIST_HEAD(signalled);
 	struct sync_pt *pt, *next;
 
 	spin_lock_irq(&obj->lock);
 
 	list_for_each_entry_safe(pt, next, &obj->pt_list, link) {
+		if (!dma_fence_get_rcu(&pt->base)) {
+			list_del_init(&pt->link);
+			rb_erase(&pt->node, &obj->pt_tree);
+			continue;
+		}
+
+		list_move_tail(&pt->link, &signalled);
+		rb_erase(&pt->node, &obj->pt_tree);
+
 		dma_fence_set_error(&pt->base, -ENOENT);
 		dma_fence_signal_locked(&pt->base);
 	}
 
 	spin_unlock_irq(&obj->lock);
 
+	list_for_each_entry_safe(pt, next, &signalled, link) {
+		list_del_init(&pt->link);
+		dma_fence_put(&pt->base);
+	}
+
 	sync_timeline_put(obj);
 	return 0;
 }
-- 
2.56.1

