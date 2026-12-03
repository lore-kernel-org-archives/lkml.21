Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796288434;
	b=E1RJ95MjNH5HzUGkEBvn+5JYg/1TO9/hpjXrcySwEDXpyqVTxTVCBmVIpQsVKX/eUXHk
	 1afeQBfuTQZ+dzlGYixdKuoHaQ93cIM1+lssYZ4Ln+Pv7AanslGZ6T6O7aIG/DCmM381Y
	 gSMqcde4zl5heP/SfFvW4P7u1EIUqkxnLWYNpeq/pcCZGnzZ7ZYK5bq80bSIFrMKDmKiC
	 btqMG3Dz7OLv8MhLElIhZoOWDooyGxFc3PfBd0iV4PHY80vkX9rAQ0Kte/p3UXQOjaeh9
	 PXUsLrG7fvfQhZz++AfTYAxe98aPmh7SY7/YTXcmQH5ES0VJi4gqBi9l7TzFKQbqMvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796288434;
	h=DMARC-Filter:DKIM-Signature:To:Subject:X-Mailer:Cc:From:Date:
	 Content-Type:Message-Id:Mime-Version:X-Lms-Return-Path:
	 X-Original-From:Content-Transfer-Encoding;
	bh=eb+rj5L+yxMHWK9Sg6xXDshFJafjxzNTfggzj9f+ivQ=;
	b=gVmIDEvMqMuFEF/1rhGAZoyeSbw5MxA0gW90ElTuk6sO8zQYwqgZRHRJQkpf3qHHExES
	 abI726+X6zki+IAz1S3IjJBVwiby8o7RHrV5dZGZwSqjo5j98cjj7UJXXcQRE4uiYspAx
	 VFEClfQWbOjSxY/HNXK4nHWiHWHB/Cqj8sk44ESS4pbRNPBq43RPKiUdqUdRpRbC29Ixc
	 g25f+UsQtpKYIlYMKvG4CvGS1EIaGgnKuhwYr1o96TWbFQSxale/+DVPUGQYeq9WPJaaP
	 btaTkAv6t4SlUmOBHsT6u2B4JYPLNLRr7qmKYLhp22TvNpyU1lfCPlL0cowmrjTFZpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=hbj5HRn5;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C126606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C126606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=hbj5HRn5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796288430; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=eb+rj5L+yxMHWK9Sg6xXDshFJafjxzNTfggzj9f+ivQ=;
 b=hbj5HRn5wo1AdKuw37zW1kuxfws8t6h92cWkAyo9HsRLl4l6tFZyqDR64MXKjiR+KYIwqc
 AWLWmyKJ+kTx725Mp6Ngile1LWV65iQrFdVpCfEgjJby7q2Jz+TFZMT6WxJQDiX62RBCUV
 nPl34MMjBjgW/D4RtM97YheL18s7O6YQLR/iMWdqN70n8TAO2CpJmytI+essfbkQSvs6Eg
 Nt0AwOMpenFR9LnzooNCTJrQGNgzv2zdh5vN9gpPE4l6TyR5tWyeGWNHmt5kJupvyu1WJ6
 acJNvcQP9t4WIMVbQhr4yGEdqRCdNnoXVuANPezi24gkP61EGyC/OgYiZt2Kng==
To: "Theodore Ts'o" <tytso@mit.edu>, 
	"Andreas Dilger" <adilger.kernel@dilger.ca>
Subject: [PATCH v2 RESEND] ext4: cancel dirty accounting for folios without buffers
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Cc: "Baokun Li" <libaokun@linux.alibaba.com>, "Jan Kara" <jack@suse.cz>, 
	"Ojaswin Mujoo" <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani" <ritesh.list@gmail.com>, 
	"Zhang Yi" <yi.zhang@huawei.com>, "Zhang Yi" <yizhang089@gmail.com>, 
	"Muchun Song" <muchun.song@linux.dev>, <linux-ext4@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
From: "Jia Zhu" <zhujia.zj@bytedance.com>
Date: Thu,  3 Dec 2026 17:00:09 +0800
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261203090009.16730-1-zhujia.zj@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b112fa0+0d8fb9+vger.kernel.org+zhujia.zj@bytedance.com>
X-Original-From: Jia Zhu <zhujia.zj@bytedance.com>
Content-Transfer-Encoding: 7bit

Since commit cc5095747edf ("ext4: don't BUG if someone dirty pages
without asking ext4 first"), mpage_prepare_extent_to_map() handles dirty
folios without buffer heads by warning, clearing PG_dirty, and skipping
them. ext4 cannot write these folios because there are no buffer heads to
map and submit.

That recovery leaves dirty accounting behind: folio_clear_dirty() clears
PG_dirty but does not undo the accounting charged when the folio was
dirtied. We have seen this in production as Dirty/nr_dirty staying high
while Writeback/nr_writeback and device write IO stayed near zero, with
many writer tasks blocked in balance_dirty_pages() throttling. Thus the
warning-and-skip recovery can still become a dirty-throttle DoS.

Use folio_cancel_dirty() so dropping PG_dirty also cancels the dirty
accounting. Then cycle the folio through writeback state so the generic
writeback helpers update the xarray DIRTY/TOWRITE tags.

Fixes: cc5095747edf ("ext4: don't BUG if someone dirty pages without asking ext4 first")
Cc: stable@vger.kernel.org
Suggested-by: Zhang Yi <yizhang089@gmail.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>
---
Resend notes:
- No code changes since v2 (rebased onto v7.4-rc4+, commit ca20d5a011d3).
- Collected Reviewed-by from Zhang Yi.
- Previous submission:
  https://lore.kernel.org/all/20260626100740.52455-1-zhujia.zj@bytedance.com/

Changes since v1:
- After folio_cancel_dirty(), cycle the folio through writeback state so
  generic writeback helpers update PAGECACHE_TAG_DIRTY/TOWRITE, as
  suggested by Yi and Jan.

 fs/ext4/inode.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d3..2716b859f759 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -2913,7 +2913,15 @@ static int mpage_prepare_extent_to_map(struct mpage_da_data *mpd)
 			 */
 			if (!folio_buffers(folio)) {
 				ext4_warning_inode(mpd->inode, "page %lu does not have buffers attached", folio->index);
-				folio_clear_dirty(folio);
+				/*
+				 * folio_cancel_dirty() pairs the dropped dirty
+				 * state with dirty accounting. Cycle through
+				 * writeback state so the generic writeback
+				 * helpers update the xarray tags.
+				 */
+				folio_cancel_dirty(folio);
+				folio_start_writeback(folio);
+				folio_end_writeback(folio);
 				folio_unlock(folio);
 				continue;
 			}
-- 
2.39.5
