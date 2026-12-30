Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=180.76.5.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593919;
	b=B0z2ax55kykrGrqRMJCRUt6g5amcAlcEYWrndO0WZ8TragplsaAeU+7TSFZkFERjq57Y
	 rU/e2abdRYWPQpnwUiPRPZKDj5QsfcD7P190/fGsBKG1XbMNo2xvCkl1EAnEBluLYRR14
	 LTk7DFZSPhKmpsRk/zAkjL+onHxdxDMd6P8gxaLOOVG21KFEsS/QND/NxJiE+rOm3eto+
	 Jg9z+iUH8NOLIT6bNM5ZYzZgJU+KBqXAkdHT/7CfavaMzqic8dXtLNwFag9H2frEf+jLa
	 1noynxYPtlUz2XKuFS68fWKq+OrpRlSkjfS+39tkSvAAI9gGbZCBw+mRQvtwM7oclLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593919;
	h=DMARC-Filter:X-MD-Sfrom:X-MD-SrcIP:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=yvoLcs2pqlnOk/NasK/73p2PocM/rXZfQO/mkqWjmzI=;
	b=p0Zk9J302HqB73bcRSIFE0yOoM4JNQ9F8+/D4yxlHKDpDNU9ghx/83Tru2pK9gLPBuKi
	 IaYkC6WEPblap+tpKgeCzjxIwk6Fyyg5KHm4bmPqDqDzoScuiQXWU5n8fxlHcihfoj+T8
	 rOrLFFsCbbM08xIF1SpQ2HueHQcKUt8pqDJbzqWTZ89o/BWWLgVFQNYZLLw58ffcRnmjF
	 a0Mm0jmxHTNNLoFigxXl4aZUKmdO/qGq6lSKfn4Ox91/i6PTT8KJlaE9ZzH9MFkHdQQ+M
	 WiGLFljFI7ABPAfpsv63A9YiHa/1nOYzHDNc5FYQfgjT+QsXdalsnH7Kyzc1RBe3sWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baidu.com;
	spf=pass smtp.mailfrom=baidu.com;
	dkim=pass header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=kM3a8oIW;
	arc=none smtp.remote-ip=180.76.5.236
Received: from outbound.baidu.com (outbound.baidu.com [180.76.5.236])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 564E6606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:25:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 564E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=baidu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baidu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=baidu.com header.i=@baidu.com header.a=rsa-sha256 header.s=selector1 header.b=kM3a8oIW
X-MD-Sfrom: lirongqing@baidu.com
X-MD-SrcIP: 172.31.50.47
From: lirongqing <lirongqing@baidu.com>
To: "Michael S . Tsirkin" <mst@redhat.com>, David Hildenbrand
	<david@kernel.org>, Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>, Xuan Zhuo
	<xuanzhuo@linux.alibaba.com>, <virtualization@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
CC: Li RongQing <lirongqing@baidu.com>
Subject: [PATCH] virtio_balloon: free returned hint pages outside the spinlock
Date: Wed, 30 Dec 2026 09:25:07 +0800
Message-ID: <20261230012507.2370-1-lirongqing@baidu.com>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: bjkjy-exc9.internal.baidu.com (172.31.50.19) To
 bjkjy-exc3.internal.baidu.com (172.31.50.47)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=baidu.com;
	s=selector1; t=1798593918;
	bh=yvoLcs2pqlnOk/NasK/73p2PocM/rXZfQO/mkqWjmzI=;
	h=From:To:CC:Subject:Date:Message-ID:Content-Type;
	b=kM3a8oIW3Q6j8MXacbGwTjOF9fARop/dALhmBFEEiml/9t3B83sIHOTOOIIMwbYBr
	 zUsYesMNPN213I1sZ84OQfng/k+Hi5lIEHHUODfLOv+Rob0D3g/vrmMiswnM0bE7Zk
	 pJlwMpYxpK8a2/hEodIXk9htPy9xIpZ8A2ljb5WWhPSEEXMpuw6llP1W+5LJVQBL14
	 9eT8OiAjJ9ITsnMizIotajJL5scSbwW7hYeRg54yUt/RPCn7po4SCZKACze82Cl2O0
	 w6vBvqWQeSNEe/4s6tq4TyLmPw/Xu6VfPwJ++z22pTMgF9SM7IgHAdQarzqsC+iFzd
	 O5s/GNrsUFToA==

From: Li RongQing <lirongqing@baidu.com>

return_free_pages_to_mm() splices pages off vb->free_page_list and
calls __free_pages(page, MAX_PAGE_ORDER) for each of them while
holding free_page_list_lock with interrupts disabled.

Returning an order-MAX_PAGE_ORDER block to the buddy allocator takes
zone->lock and does buddy list and pageblock bookkeeping and merging,
so the IRQ-off window grows with the number of pages handed back.  The
shrinker can ask for many pages at once from direct reclaim, and
device removal passes ULONG_MAX.

Move the pages to a local list while holding the lock, drop the lock,
and only then free them.  List ownership and the num_free_page_blocks
accounting still change under the same lock, so the shared list is
never visible in an intermediate state; the pages just become visible
to the allocator a few instructions later.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
---
 drivers/virtio/virtio_balloon.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index 432274d..2d87fc5 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -512,6 +512,7 @@ static unsigned long return_free_pages_to_mm(struct virtio_balloon *vb,
 {
 	unsigned long num_returned = 0;
 	struct page *page, *next;
+	LIST_HEAD(pages);
 
 	if (unlikely(!num_to_return))
 		return 0;
@@ -519,14 +520,18 @@ static unsigned long return_free_pages_to_mm(struct virtio_balloon *vb,
 	spin_lock_irq(&vb->free_page_list_lock);
 
 	list_for_each_entry_safe(page, next, &vb->free_page_list, lru) {
-		list_del(&page->lru);
-		__free_pages(page, VIRTIO_BALLOON_HINT_BLOCK_ORDER);
+		list_move(&page->lru, &pages);
 		if (++num_returned == num_to_return)
 			break;
 	}
 	vb->num_free_page_blocks -= num_returned;
 	spin_unlock_irq(&vb->free_page_list_lock);
 
+	list_for_each_entry_safe(page, next, &pages, lru) {
+		list_del(&page->lru);
+		__free_pages(page, VIRTIO_BALLOON_HINT_BLOCK_ORDER);
+	}
+
 	return num_returned;
 }
 
-- 
2.9.4

