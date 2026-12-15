Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.207.19.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304524;
	b=AFT9OOy5POZ94Lz3juKHh9L9e9DVILI7g3xAdl04y3UnupHWxAoRUa2BApQRJWpel0B/
	 Vozl+WxW3XlNrqh8jefdVThnTzWv4ztvQExve4ThOp7D4MS1eGYeo9teLW4pjUFpHshGw
	 HsYl6naUd3jxdjuYykQkVg8kJWZEqz1A5yIokUxjFtbU5IryIMypTDqrrYLWeWnTnDVOQ
	 36/np7HGfjjIJhILn9dTnv7irmjk2jUkL1rB6Q39K05RaXeydynuQqaurhNpP1WiPuxul
	 OhsvPiTuGDaeHoGIwCX1SF1okT+fYAR5XouksHvcTWV0fYjSDedH1T9RkFM164WPJSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304524;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=PsZ4ytrt/mvT1NQLE1JhVz8/KgMJubAPFvVKzW0rx3g=;
	b=ZAGZQsPQxmgyIjrFFYJVINK+i/uZH4VyhJPo4oRVavr+VC3+erlLLVYm2ae3QL43JhpE
	 fCf8YnLunckVvYlHTzrOJaFZ9mO0dD0dmUNn6BYpnEfO2RNKHHfKHwImzFpy33zPpTVuS
	 vQXzedGvqx+Wp8Z3OiEFqEXZ9AXmwQ11ULo1rni7SXdCxfVk0cL2WngXCkdHJIJfv0RFC
	 qrQwIL/jSHOnUlZNUcnKzfFIXhYU+Wg0aVrAFBVD/xU4GTA5J9mm4kJbkxbr+6pIHPM6w
	 19+7NjnyAj9f5Z1D3vQhTN1NuAns8hpQPWAdx5/ypOvuJU85wjKtzecyCZV22R9yc3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b="SRsd4Q/V";
	arc=none smtp.remote-ip=54.207.19.206
Received: from smtpbgbr1.qq.com (smtpbgbr1.qq.com [54.207.19.206])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBB5606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FBB5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=SRsd4Q/V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797304426;
	bh=PsZ4ytrt/mvT1NQLE1JhVz8/KgMJubAPFvVKzW0rx3g=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=SRsd4Q/VsUnusNjJIIYczTNcTaGdHx3iojUZn9P0l86jK2SmHjksAQAkKn10g+c/Z
	 O6lxEEj8GTiXPQvkekEazA551epUNVYMkIrPuI49oC0U2tY4BSWVq/LljUjAFqsZqa
	 YfrUremarPgOvs6wVrIUxCHnEbGdA0xS6xNQM7Rc=
X-QQ-mid: esmtpsz20t1797304419t56176816
X-QQ-Originating-IP: K+6FdwEhGeO/rQrCtsEdY9m4HmbjdbfovOjqwPi5kQ4=
Received: from PECI2040 ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Tue, 15 Dec 2026 11:13:37 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 8604444397997549099
EX-QQ-RecipientCnt: 8
From: wangyu <wangyu6@uniontech.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Heming Zhao <heming.zhao@suse.com>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wang Yu <wangyu6@uniontech.com>,
	syzbot+69c3bc471900052ecff5@syzkaller.appspotmail.com
Subject: [PATCH] ocfs2: fix BUG_ON in ocfs2_clear_cow_buffer()
Date: Tue, 15 Dec 2026 11:12:24 +0800
Message-ID: <B14E8AF533F80E50+20261215031337.65659-1-wangyu6@uniontech.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: OKKvvo6f47/bTKxS/BqBWSm51KuKphB9Mlk+1fT9738GTpJlNtAJdNcr
	K8F3rXWt8sXeStbwbvd654J5lCi9MprvRDJVE1gxC/N2+eMT7avQAYdkzQ7LrgvVZvP2q4W
	pSMQG9U3sa/OMeSjtj2gUr4xk6GDcEypNkJYjgtp6gSEa93segLoCbfuSJg7Qmu3hNOhW0D
	9YWYsw9oEKCQGuAshyrBGT76mw3NaD7mQtpL4FFLwC4e6v1UGWdL9y5xz3yTTIHh2t02VSC
	Gp15yKPScg/ntZaxVMG1DuGT0AVEb8cayxMajHUJRZJ8eEaxQ11dloPSBQNfw4YXwsKJVuy
	fMWBV1OYiOQxfXHxeQaDl+nRxZvWxpFVtMKpYmLwsJMr+80iWynwi6tNVuHEKZsvzbll5zX
	+V+YYZ0KDnoABnJpZ0oWQDTO/vWxWeu7htqb/p3ivA6a8O2o8Jk2PoeBP0v0KA/3Cud0459
	RsOtrzstw3dOrvvdE1QsP40evfEEiLAElQlIrce6DAzqTU5rdNVUezxh90Q1yQcrJObcLAC
	chNKSLRbax/E0Kln3ZuA+s09I82FpftS28x8HdJdX3JJjT8C0hedLH5sc31xWlIa6NxXG17
	DlIIOwd/lHw8iMbZTqNHG9JM2voWsYZFqANsua6+2A7+WakrhWoboiFJ8SnXkBxO5XjRu8t
	wHyZ6tBLmk2X9N5Q6TmCmjtpS1D0utOELOesYK/BmkopiJfZbV1mgwFMWXvR26geJovA8+N
	rcp9HxvgDi8FzwVBXP8S/9wJdIDNJtP6owSUoXIfU0QKzMdFHs9XCggrLUSxbMQAkdwcQsZ
	s9mvc2VM2O8PGuA8i9eXamoW4VYsV0kuGBdIcGrNJqxqAkCnyUy0KWmvD5phiPt7dC0BRTh
	yuUsySPqhUgAxxCNZrfnffclNtHLuF4ysisU6x6QNX/FsuuIj56bqdlZbPAa0bhUSOS1HUa
	nD/PobvLdLD3zbdHhIGZqn0cqtn9GP5B/CZMvSCkv+1NM/2zHTtEXiYkiLDhTrA4A866Lr/
	iC8XB8YHM5arnBvZwbtX6sndFjhozSyi7JUnCUF5rtqLKXi/9wZLeQJY/ZiaBj4HXj8lFMt
	g==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

From: Wang Yu <wangyu6@uniontech.com>

ocfs2_duplicate_clusters_by_page() assumes the folio it is about to CoW has
no dirty buffers, and only writes back the page when folio_test_dirty() is
set.  A buffer_head can remain dirty while PG_dirty is clear, because
mark_buffer_dirty() returns early when BH_Dirty is already set without
setting PG_dirty, while writeback may already have cleared PG_dirty in
folio_clear_dirty_for_io().  The existing check therefore misses such dirty
buffers and walk_page_buffers() passes them to ocfs2_clear_cow_buffer(),
which triggers BUG_ON(buffer_dirty(bh)).

Check the buffer_heads in the [from, to) range as well, mark the folio
dirty if needed so writeback picks it up, and bound the number of writeback
retries per page while the caller's journal transaction handle is held,
returning -EAGAIN if the page cannot be cleaned.

This fixes the following syzbot report:

kernel BUG in ocfs2_clear_cow_buffer

Fixes: 6f70fa519976 ("ocfs2: Add CoW support.")
Reported-by: syzbot+69c3bc471900052ecff5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=69c3bc471900052ecff5
Signed-off-by: Wang Yu <wangyu6@uniontech.com>
---

Note: syzbot's "#syz test" patch testing is currently disabled
(https://github.com/google/syzkaller/issues/8122), so this change was
validated locally instead:

  base commit: <83f1454877cc>
  - before the patch: the syzbot C reproducer triggers
    <kernel BUG in ocfs2_clear_cow_buffer>
  - after the patch:  the same reproducer no longer triggers the crash

 fs/ocfs2/refcounttree.c | 47 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 45 insertions(+), 2 deletions(-)

diff --git a/fs/ocfs2/refcounttree.c b/fs/ocfs2/refcounttree.c
index 4f13b5a6faa7..62625154f1db 100644
--- a/fs/ocfs2/refcounttree.c
+++ b/fs/ocfs2/refcounttree.c
@@ -2956,6 +2956,12 @@ static int ocfs2_clear_cow_buffer(handle_t *handle, struct buffer_head *bh)
 	return 0;
 }
 
+/*
+ * Bound the number of dirty-page writeback retries for a single page while
+ * the caller's journal transaction handle is held.
+ */
+#define OCFS2_COW_DIRTY_RETRIES	5
+
 int ocfs2_duplicate_clusters_by_page(handle_t *handle,
 				     struct inode *inode,
 				     u32 cpos, u32 old_cluster,
@@ -2983,6 +2989,7 @@ int ocfs2_duplicate_clusters_by_page(handle_t *handle,
 
 	while (offset < end) {
 		struct folio *folio;
+		int retries = 0;
 		page_index = offset >> PAGE_SHIFT;
 		map_end = ((loff_t)page_index + 1) << PAGE_SHIFT;
 		if (map_end > end)
@@ -3005,15 +3012,51 @@ int ocfs2_duplicate_clusters_by_page(handle_t *handle,
 
 		/*
 		 * In case PAGE_SIZE <= CLUSTER_SIZE, we do not expect a dirty
-		 * page, so write it back.
+		 * page, so write it back.  A dirty buffer_head does not
+		 * necessarily imply folio_test_dirty(): mark_buffer_dirty()
+		 * returns early when BH_Dirty is already set without setting
+		 * PG_dirty again, while writeback may already have cleared
+		 * PG_dirty in folio_clear_dirty_for_io().  Check the buffers
+		 * in [from, to) as well, matching the range walk_page_buffers()
+		 * will pass to ocfs2_clear_cow_buffer().
 		 */
 		if (PAGE_SIZE <= OCFS2_SB(sb)->s_clustersize) {
-			if (folio_test_dirty(folio)) {
+			struct buffer_head *bh, *head = folio_buffers(folio);
+			bool dirty = folio_test_dirty(folio);
+			unsigned int block_start = 0;
+
+			if (head) {
+				bh = head;
+				do {
+					unsigned int block_end =
+						block_start + bh->b_size;
+
+					if (block_end > from && block_start < to &&
+					    buffer_dirty(bh)) {
+						dirty = true;
+						break;
+					}
+					block_start = block_end;
+					bh = bh->b_this_page;
+				} while (bh != head);
+			}
+
+			if (dirty) {
+				if (++retries > OCFS2_COW_DIRTY_RETRIES) {
+					folio_unlock(folio);
+					folio_put(folio);
+					ret = -EAGAIN;
+					break;
+				}
+				if (!folio_test_dirty(folio))
+					folio_mark_dirty(folio);
 				folio_unlock(folio);
 				folio_put(folio);
 
 				ret = filemap_write_and_wait_range(mapping,
 						offset, map_end - 1);
+				if (ret)
+					break;
 				goto retry;
 			}
 		}
-- 
2.50.1

