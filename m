Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588986;
	b=2lyeYAlEGLEQUR+mrvJv2JCl8tfCzJZM/+7UMZqlcz8vSVOXYYSdxpJNqWGuLfwKT2qE
	 ycRfM9rohIW5iOvFo0UJ5VTh3tJowxGwlBNlYLtBA5P0mtzrfmvAAPxUSxRrUP32RU3nO
	 j7oMTRCi/ISmWOETkbO0RC+cngHueWEN4Tug8Q/HA0u/06FiieZ3CmdJ4xgpkBH1pkXL3
	 k6Rp/WcJfaOPSjzAIzNDpb4B84g+wJkTZ5oZvpVCg6o1C2OeHxDDvs1IZ6aA8Oy2GETnC
	 G9bOOjK3lZltS+yhuEnRck5P7F2GkjTnXLwECrBjNoocLA8upWkJTYIJ5IAqc9ZS72g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
	b=JAUQlxujKzzUl6KtO7cLvPc7AY5z8EWB+LAhC6wkV7gK9D6p6lo5iB7mK460X+H+MfL4
	 mqJL05UufZopEKx2OI5s5nQmzvMJxzsOBjOwPQ+kBfFINzVssDUS0TDgEPFCHaHJNrItc
	 GKHS+JdhvzHQX4kX8Ewn1MLQA8iu3VIf9iY40wbAesZlxubxPh9/3UnEIPWv3dyHkYq13
	 bUbc9aFu3MlTOmnuLIKko4tnRz5IfF2LCjN2CRg3oD+MCQPy2fk43m2DF9/EpDXwTc2Zf
	 a0c2kQS0wqxdb8boTF31ZEwpN6TuJois8zshaUEZGaDGepguIIbNS+RNJvX9u7oyK+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANcTs2Hm;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11947606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11947606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ANcTs2Hm
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e3ec810d05so67531b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588985; x=1798193785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
        b=ANcTs2Hmd1JYstds9c4FAbc081kf+CqKA411L5MRi3pvsnT9ZEmbZAiNf5kT7zW9U2
         74VwUH78dAkA+QJp56hpI6IIQ0PEL3Ae25IgW/A+F+x5Vl5FvAcli6FdQL0uOxIuZzLs
         0p5U+CjBlsk5PEvPjRcFSJTyzpfANqKKZLKXdqcX2wc3tFWYF+RQryNo1HpkR/Jz6mlb
         Rwr9PBt0eaNNKM9m75ABEVO8WGNjY9RspeSAv66t1jh43kryKLcqrZK2bRuYnIQiFsf4
         wSFtRNMCVaLvttc6XN77OTgyNkbpYdGA4JoPhV3vTagOhqo8WXmCaykwD/jIOTiyznXQ
         05Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588985; x=1798193785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0gra5h3nHt2mmxx8JiCDv24m2aHx1tGR1O2lxkvWwM=;
        b=1cQi/MAvkDuqr4HlqfBr6iXrVW7zQibCZe14cGGSyhN6ztFzIXluurSp0uCuO4fnkQ
         Eabpz6Pmri3wG33jsr/urNT33usbFmJzES+KN+if0FDrZJ/JMHy0cTBjHDMgZz63VW1J
         Sx2w0j0TxsMjOGnof1HKJmqS4xZIaHbmHfc8SFbrDMswMgC5CkadIxuifVuVc2e7h+F7
         OnI2G0yczO86T0hXKmG9+Fvvw53vkZQT/XAAQDhuiE+7SaYUWqfwjGiElWjjRmV/ZiLb
         vtfs1uCOh3ZhrrCNE3FdHcaLRUAb9wbSRCp6PMAJp/HzcGJ1xzsDDeWuIEEp0TTFl+nr
         YTsA==
X-Forwarded-Encrypted: i=1; AL+hErHtGMI1qvIwZV6k4LsWUJveb27WYq/hoimvyascepnx/z22Wa40RUA4Xa60rMLs6ClSbRELZe+qe7kNFV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2zlQNgDY4Q9adG1S/2Pr4hqiAXy/plXD40lH/G7V4qJwwzFsu
	8vpqSdYhX2mL98CQQKe3SE7h/418bm0klOaKDxsNZpuMBQS+4SpAhypV
X-Gm-Gg: AZFdTZdCLh/g6za6l+HkoXzcGGd6agdKYcfb58/L+63qV7OE09IE1LMOJt44Nq8B9P8
	YNbGLBWwyGTPQecDW+UAIk17Wi940CVTfkZHFUe6n+ifVKa6lDRK4J1plnIGrOp32KvPtYhXLh3
	lfGWzyxsqJrcAm/m+G7kUZWKAdIG685ZUOPdaARuXIGa/86UGHznWkTNDUZUq+e0wAxZtfY/wV3
	ZEcXpSePsnaEZuvHA03D1z90eFesR02WTgnbD7L5MaNcfDMtBQ69qJSRzv08Fio2IZD7qsOpQsK
	J3MAE8CkdOYECrIzlBgVBufXilFmbndm+BW++itM9bJqGOzEmx6ZK5RKumfx7YQwP59SL/l+K5S
	5IQc4K1xXNmiXjPuohNA7QY56ZwuJYna4+3ZJ6TTRjEPxCcNbkU2s6i+fN1N455cI+rrXXY5kXn
	dg78TV6UpHJMunBJt+vScJEn3xZLNl2UZ7e6X7AQGFsZQ8XmtYwjgGd7gUT0einGyUGZfHew2OG
	8ZJiVa/qW4LALM5Qqcxf9R6iTUXldWz1/k7JdhhG/E38mKC588CGiIt/xSJuZUh8jxzK8IjqeY+
	ljZjTW45oUSKaED8nQUeZ24TLeqbdByyv2+5WKI6AgC0f56UFh7dqXk3+ch3nPxGfspoi3+gaue
	ZfLNE/qMtJmNrBddCJCChmxf32aA1XLlQ3hp6
X-Received: by 2002:a17:90b:35c7:b0:3b5:29e:11bc with SMTP id 98e67ed59e1d1-3b970027898mr5907397a91.6.1797588985346;
        Fri, 18 Dec 2026 02:16:25 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:24 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 06/11] hfs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:57 +0800
Message-ID: <20261218101202.241119-7-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

hfs does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/hfs/inode.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index 40c169d67664..8e3ad35cafe7 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -744,9 +744,21 @@ static const struct file_operations hfs_file_operations = {
 	.release	= hfs_file_release,
 };
 
+static int hfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+		       struct kstat *stat, u32 request_mask,
+		       unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 static const struct inode_operations hfs_file_inode_operations = {
 	.lookup		= hfs_file_lookup,
 	.setattr	= hfs_inode_setattr,
+	.getattr	= hfs_getattr,
 	.listxattr	= generic_listxattr,
 	.fileattr_get	= hfs_fileattr_get,
 };
-- 
2.53.0

