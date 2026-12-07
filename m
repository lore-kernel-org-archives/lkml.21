Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641471;
	b=RS6lsnnIsGt/2RDSuiICrqgkHWCWbtTZNyoxKTQF8JcnJiJKc2jJ1GvhU+6s+hEjlTYV
	 w5EvSpRKa5lOR8OIrGjYKqWePH/euGO9vt3DGJVHjGs4xVNSzQ5Pv0RXk99Z4Ob2DWrXf
	 fzKgYeADXiDVk7o8IHHKyCJ/0lTJ3nkDMf3OUYt0RjBUX9ZyzFZEFfn5CwoQeGKXv3GYc
	 O/p1nMUUXwLetffpWLld3WkGpDRaz/S3uPpbFmcvG/2LHJ83cxTJNKvlBxpyQ9IMivX1C
	 m2ktLmNPlKTToylaxSrsxbSV+qYXnxznAOkvk6+HTwTi5hSVjKWWfawdrsNZ2mj3MOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641471;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r4Vnttrwwp91WQYeoYMc2LsSRZVeXoaEwRB7iST7L6E=;
	b=Zkh9j32rGnRR2fgFfE24EWRCZ+jnrfIDdyAciVjYK61m03J32ucSZKmm2CIJSIdmtqX6
	 vyzYSAXB5XG/5fJGunfGr6JMQpGK1gOD32+7v0+YeHB1ZvlkO8yvDxYEMkbNplI7WOkzU
	 Z0fdxl4oKMrPhV2cq+ueLrC3HNr84eVwQQ1ww5ncp/75XO+BQ73Ti3CvNW4yJnLxJ3qOO
	 WGi9nMKJrwzKSdBTt+mP2M0VP66M18fWEewyWOLnJJY0Z4DBHQUKPXMkiRXypp9vU1ZIs
	 jjzYvMMslZfoyiH3pV4Cqw3dFdxD9KiZ5QYsMKmY377iLIUcpvdOR/4uyRqKMQAwU0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MdhcUMlp;
	arc=none smtp.remote-ip=115.124.30.111
Received: from out30-111.freemail.mail.aliyun.com (out30-111.freemail.mail.aliyun.com [115.124.30.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF456606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF456606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=MdhcUMlp
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796641466; h=From:To:Subject:Date:Message-Id:MIME-Version;
	bh=r4Vnttrwwp91WQYeoYMc2LsSRZVeXoaEwRB7iST7L6E=;
	b=MdhcUMlpp6X10CXOLaNGixCBeX7FQ8ZMd5E1aQA4eI9wAdn3FpxYY6/adl1WmEunWGKml/zQSCwNN9DZ40D/CFvCyFUQtwRuK4/GdwQ8vdCUS2tzCMSy9ArijVfgofeOV2IYZKabG9mCAqBGmViyvosRZvfsSwYXgWz8obGRFGs=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R981e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XGUMXeC_1796641464;
Received: from localhost(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGUMXeC_1796641464 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 07 Dec 2026 19:04:25 +0800
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Heming Zhao <heming.zhao@suse.com>
Cc: kernel test robot <lkp@intel.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	ocfs2-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Subject: [PATCH] ocfs2: use kmemdup() in ocfs2_filecheck_repair_inode_block()
Date: Mon,  7 Dec 2026 19:04:17 +0800
Message-Id: <20261207110417.733837-1-joseph.qi@linux.alibaba.com>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261207111358.DjlJKfBq-lkp@intel.com>
References: <20261207111358.DjlJKfBq-lkp@intel.com>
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

The dinode block snapshot is allocated with kmalloc() and then filled
with memcpy() of the same size.  kmemdup() does both in one call and is
the idiom already used elsewhere in ocfs2 for the same buffer snapshot.
No functional change.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261207111358.DjlJKfBq-lkp@intel.com/
Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
---
 fs/ocfs2/inode.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/ocfs2/inode.c b/fs/ocfs2/inode.c
index bf3b30da86d2..e42e0a06e884 100644
--- a/fs/ocfs2/inode.c
+++ b/fs/ocfs2/inode.c
@@ -2291,10 +2291,9 @@ static int ocfs2_filecheck_repair_inode_block(struct super_block *sb,
 	 * taken afterwards would record that stray flip rather than what was
 	 * read from disk.  A field by field undo would not restore it either.
 	 */
-	orig = kmalloc(sb->s_blocksize, GFP_NOFS);
+	orig = kmemdup(bh->b_data, sb->s_blocksize, GFP_NOFS);
 	if (!orig)
 		return -OCFS2_FILECHECK_ERR_FAILED;
-	memcpy(orig, bh->b_data, sb->s_blocksize);
 
 	rc = ocfs2_filecheck_validate_inode_block(sb, bh);
 	if (!rc)
-- 
2.39.3

