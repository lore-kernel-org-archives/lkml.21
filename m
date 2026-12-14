Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267475;
	b=uWg/eVfZQyA/fkTo2FPt3igUjy+4jZvx6y9dDUMzanW+QOzcM/knC2gXZCUYh9fhvBTR
	 dBotetSro6j9DFFTNpJcX0jNpQWvsBFIwfFe6/lxHnAMfmBTrhOITb48ZrZtdDVlK2Dr3
	 3XsSIrvtEuyjTCEGTOLCFvNbm2yUUqSkjKxQTUn3knzZvOGe8XiDrVSon1PI0fD1wP1o3
	 JNhzp67lZrcDSlf4yBzEP2uDCf2g0ZLGSqRYsCzvKm0kBmRdAzw9rMecBmC0m74XQxNd6
	 /Oq93ANKd+TBcWSVzGJRIO8G9S97BmVSLDjOqB+iiM+jTLVKhGl1ntwZcZLGAbZuH/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267475;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XSOpGQFYMT6aFWGWtos38M3bOvcS0NodNwgEO1IgqLg=;
	b=4L3JrXmDJ1UMVi4k/dmBOCYnz0VJp/nZx4uf/VtIyGInROIWspYCiHNReZul9BSdFWJN
	 V+Cq6lwDh2lMxwNZSgZde9Dvv5pIN+cT+YX640jfMfzpfdMqdP7Y/AiDEhZ10pqzCZPiE
	 m1FtNDS5UCKEy7V8hqgPe12hJ+tEbg7azoQyKrT7PGxnvK8hz4WK4v+fjq6aOQeXHXm8z
	 MQ5jY4Ve50ZmQnitmsatOI14Pgs0RjLhAa5aaYy2xyAWFYGIry55SppQri8yjATMuW5C+
	 NEgwmh1zMcbz3cbJcQaK+QQIBASp2evHs5hEWP54ffS120FqnSnMRfRbv/jEqfW3+Wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0Pj0DAU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 638B3606A687;
	Mon, 14 Dec 2026 16:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W0Pj0DAU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797267475;
	b=PLMIXKRM0AHRvxj6cDKnizKKfWo9pjsRwdVIveBGycUxF3gCnAi/zExK5hZchkv74flW
	 Hw66paB5WsU9Ej9aSPp0cqZTKjMF59/yAK7xTrliNeBQVFhWZQiqj7oq5Ew2aRt2uycWC
	 Isbbs+DjKbWHFWrFbzwZCMyFY3YneMgeZi9i5xqm8bQosKrSYtW+X/RCW393oJDDqFTCX
	 Yetj0WJbGiQPpq/4mIxpU0PsE8hE2i4QPLapphaZJ0RNE7C0QM9YHbf/Q0NUObpaDZXXG
	 1diCQkVMkIvRPSxTiDBBNJ7jXuF3iiNHSrAvC237hEdUWxQTqIDSblKAa+w0b8B5tNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267475;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XSOpGQFYMT6aFWGWtos38M3bOvcS0NodNwgEO1IgqLg=;
	b=f4E7xWVguAEGJ3O9YGi+ojeMWSMpMhBnpsPl1GunFdujNzxmhFR3cKwR11Gry4TvfgxS
	 N0KaMdAY0w2zv3xSO6zzgHCjpV9qkqIsiBQRHcjp6JLaZsRy9Q46A2XK6mrtbfQnnDItA
	 FFlpI1oAk2udcObmiIa7nRTd9FNN58uKjDA7WZLEc5hu1iUvUHCuBx5oC9Eps6jjRslVk
	 7m1/+Xc0isqIbnVh9EURf3h03XzbwFk3BXwvWNTNLMc3TqWJjwSt5l2iI/CC5RzVeDv3P
	 c65Uk1INCF4pfl++Mm4q0FoGCf4y65s1AwbZVwomOvl6uONy6UD1ftijSzlkj/cv3Aw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A52D21F00936;
	Mon, 14 Dec 2026 16:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267474;
	bh=XSOpGQFYMT6aFWGWtos38M3bOvcS0NodNwgEO1IgqLg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W0Pj0DAUqLT8M5++VZhF5qU5QLwhVsWgBEFWjCiOpzcSbTdVIqnxaK93rYYJ8I9GX
	 39WGSGoEku+50iy0C+ZcKFI0GHX4+x2cTTCWy67h/QugFzVlvJwq8v4jwGZL6AxqQp
	 jf+Mj3yR42Iyk9QQSUJPt+JXe8e7zJFu+5TmsFSeIvDSccwmYqjYINHMyN/G6FueME
	 ersztr0DHDmGdxE330kcM7tOiNp/FGsZulUDJg/I++QIxbJa62VmL9GvbqQA5eokzd
	 QXH3padA7GbVyyLh4OYMz70Zmn91lkSrouijenuMHH7p10x9cnJMSLtCT3EFZZvgIJ
	 VvD+Ozg3+Pkgw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 383B253C71;
	Mon, 14 Dec 2026 16:57:53 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Mon, 14 Dec 2026 11:57:53 -0500
Subject: [PATCH mt76 2/4] wifi: mt76: usb: destroy the page pool when the
 RX entry allocation fails
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-b4-disp-5716648d-v1-2-1a1f97cb997e@proton.me>
References: <20261214-b4-disp-5716648d-v1-0-1a1f97cb997e@proton.me>
In-Reply-To: <20261214-b4-disp-5716648d-v1-0-1a1f97cb997e@proton.me>
To: Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Felix Fietkau <nbd@nbd.name>
Cc: linux-arm-kernel@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-kernel@vger.kernel.org, Rosen Penev <rosenp@gmail.com>, 
 linux-mediatek@lists.infradead.org, linux-wireless@vger.kernel.org, 
 Shayne Chen <shayne.chen@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Sean Wang <sean.wang@mediatek.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797267471; l=1983;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=B4ov+Kj0dXwZGHwl0Knibu0Dnm8xVJGpnpxNDm8nIPI=;
 b=XCIP8V/0n+XoVCO2SY4NKedTD/acDV7MApwDoxO6P0hxqN1NqUyVsSqbGcVC3EDKZ0zVHWYoE
 +bgDVgTCVG5CsXLbigHJaGPiQ4QCAPhmlC+Fd35X8cN00bIGR/ateBf
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

mt76u_alloc_rx_queue() creates the queue's page pool and then allocates
the entry array. When that allocation fails, q->ndesc is still 0.
mt76u_free_rx() walks the queues with mt76_for_each_q_rx(), which skips
a queue with no descriptors, so the page pool is never destroyed.

Destroy it on that error path.

Fixes: 2f5c3c77fc9b ("wifi: mt76: switch to page_pool allocator")
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
Test setup as in the cover letter. For N from 1 to 518, the driver is
bound with /proc/PID/fail-nth set to N on the task that writes "bind",
and with failslab's stack filter set to mt76u_alloc_rx_queue(): every
slab allocation below that function fails once. Two kprobe events
count the page pools created and destroyed.

The entry array is the allocation that fails at N = 3 (the MCU queue)
and at N = 264 (the main queue).

  before:  N = 3: one pool created, none destroyed. N = 264: two
           created, one destroyed
  after:   created = destroyed for every N

A test build that destroys the pool only for the main queue leaks at
N = 3 and not at N = 264.

No stable tag: the leak needs this allocation to fail at probe, and it
is one page pool per probe that fails there.
---
 drivers/net/wireless/mediatek/mt76/usb.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/mediatek/mt76/usb.c b/drivers/net/wireless/mediatek/mt76/usb.c
index a8e4fcdf893c..1ece9613bbad 100644
--- a/drivers/net/wireless/mediatek/mt76/usb.c
+++ b/drivers/net/wireless/mediatek/mt76/usb.c
@@ -816,8 +816,11 @@ mt76u_alloc_rx_queue(struct mt76_dev *dev, enum mt76_rxq_id qid)
 
 	spin_lock_init(&q->lock);
 	q->entry = devm_kzalloc_objs(dev->dev, *q->entry, MT_NUM_RX_ENTRIES);
-	if (!q->entry)
+	if (!q->entry) {
+		page_pool_destroy(q->page_pool);
+		q->page_pool = NULL;
 		return -ENOMEM;
+	}
 
 	q->ndesc = MT_NUM_RX_ENTRIES;
 	q->buf_size = PAGE_SIZE;

-- 
2.56.1


