Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588958;
	b=Jy0Mk6LmC1gamrTlEZvgqHKIQ8oA+OSKwL33o5UVh1MgY5xtFKpd6A+jRwpooPmMm+px
	 v0dThOAqLfdeehoJoOcR6icaBAax07GFFNQzt0wOGuaw2ti5eTJXz0JLOjrYe9iv8yCgo
	 VFMcoXf6PPWtJLnSRvdS7WJsgYxdCciSNJ271fq5OINGecL/JPqjI3leeKSzs0BhntgH6
	 TIweeI4k8c3SIafrlN6ZqfMf8rwrUR3HanaDh17nQQzCDbk0TVHjog1sqlglffaUP3mKH
	 PQdpgMQ7fc77gIXDnOLEc/I+4X0bkbA03aN0xR5NgUNB38adDhikTJTrtdlMSB1S7pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
	b=0YrDuGB9pZtelUAfnJCTYUUpvcKv/O4W2yCfvkGa6OWwSPsoyNfywyI96kDUTxsVyHte
	 rexvY7Gs87N/1pE0f8yMuPrRWnLjzpQBdNfq+Rq8WzH284Dgkx6qK7afZLInyCURy8oDo
	 0kf+9he9w3AZtuB3umwKvm2JkZfwoe6ZCgrWlLJDpqOJiVMi+25S7pXAVYNQDd7Sk6o0a
	 xo85gnBsN0YT7YMFXcQOTEQ8xlIOquXiTXwh+DabIREPYpM3JKOQgOUez2FbL/z+4Z2YQ
	 6aDVnZJjcPneLu34YVTWyeK+GUO4BhzH2ZSHCSWAEAQSvvTzJvWxaatoPmpVIofI9IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lS337mQt;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65626606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65626606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lS337mQt
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b51284667cso110446a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588958; x=1798193758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
        b=lS337mQtk76UHrHe5k0dqDABlJrv1ljLXKKH5RDV2H8Gh0B5z68RkmkH+RvFuBlHMa
         j3lljFT+Jr0mGdWfhn4grkLOvDwmpF7E9YG+5Gk3QTfe9++88/eyvDEai3V6ZP1gU/3t
         VXFmVhnRhpFUjK3hLBwD6tJjyOwW7vBUjyi+vkaPxFFFsnITp4EunodOPJnVPCpBZ34g
         v19A9omBeGctxN3Yxpl4JCyUjryF1kUNeirOy+wNp4tGDRnNQg7CmP4EwBU9Z0Z0cNQ9
         qHPWCfneS0hJJbWTGvw+dUkuCEvamGMleCOFdG6IZZiRddaF0t9FfKuX7OUtkiYg+L8I
         M5Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588958; x=1798193758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
        b=OahqTody3ci+RWkor/Q/tjMQbWIcnzEKS1Z8Fe1u7+68XA0o1hVasGk608+hvoP9Xt
         F9rkhBJ6ASCg1mLEFWUp5Cae1pu8mpnDtvrb2IHyYWNGdzI6lqRTZTnrvcan6OcB1zHm
         4iX1RlrVKcB1dL0n38JIC+tuzt/Ti6trV7twtZyt/Wn3UlU5jyOod0NUw10QvC1mKwAW
         GfinBv2MEhCFEEhe+71yYs5vif/KtRZ+5DEoPnkzGK1lqbCWHvQ33DcibeECdhfVJuq7
         r2LcdsyoTdemcpwoOQdg+p+t5IKaVqqOYCF9Gmqasa2RZKRIC5DPnyKUeXjKcx/WHXUN
         SpXQ==
X-Forwarded-Encrypted: i=1; AL+hErEQmd9goQlOkMY5pXKp3LCkuEd5fBlFgwU365iF50vjf7DRUd/8lSaSAzHYHK+bDnFKISfjbQcZGpJXvY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUlcXt1DzYmblJ7wDoN+vMmrU4Gv4HncrGyFvk3b1HC1s28At1
	P4KLp1EoY82w6zNRkT2Xqg8yM76xcyAxN6nGPCsJRqtrEwhNYLmXXuMo
X-Gm-Gg: AZFdTZdH/gDaJBPF9/J9iI2YyxHR7v9hJcsp42bbdNF9icoXuXW/BVZCDZG/juGvqsU
	3Ys8gUadNYlMo+G7ZB3RjhrfG+Od2ubGV8ZPfrTwrCL0nelM2KMjt0sGaEK7HMd/bE14gZTKL7C
	T8BedlsXZdbqU/i9YQaXU2kLMP/yjl7KD9iozSUoNGY8NxLRZzzlkNS3aV5PeYrSTWG93uqEjI5
	IezR5Xi6aWKPwZNuktfTBiUCI3ZmTrzURLYlgsXw0lQw610/xakUpICObtYY8SE3O7xQfRROjHt
	3K7jOfj6JaPbW5FBCmIf293blnsJtBXox+psLF1Y1JYN6PekSb+hhufkAT6VWGk73CN28xzF4R4
	dpvxlAMe83IyT8U1kJ4Mq4h+9bDORpel8xTnHWCWZYu/HpNIZFm3oFIWKbMgRZ458HwEh/nRvI3
	CL6iwZ31bssjoZyosP5z+tnyHWXvgNN6CDQ3uLGxfZxW8R6PbyrgX5PmKHIV8S5KvpIih2F+lW4
	Ng/+J8ihYIKWEq1LNRGRUp9MYWn8Dv3nNGgS7gxvepQFtHtFuRGDvNFwkmWSaPrd7zJZT7ObhIl
	unxKK5VaNZtyoZYFBvLZbzZvluyp8M8ah53HwgD6KWHH+cu4Eo3O3nJRglbtHYIYifYcSLRlEAZ
	z1PAg+WV4NJvWMPRuhTOGTi3Dyy+te2m6i90z
X-Received: by 2002:a17:90b:52cf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b970165039mr6161006a91.4.1797588957662;
        Fri, 18 Dec 2026 02:15:57 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:15:57 -0800 (PST)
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
Subject: [PATCH 02/11] affs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:53 +0800
Message-ID: <20261218101202.241119-3-zwwe1f@gmail.com>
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

Files on FFS do direct I/O with __blockdev_direct_IO() to the block
device the file system is mounted on.  Files on OFS have no ->direct_IO
and can't do direct I/O.  Add a ->getattr for regular files that reports
the alignment for FFS with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/affs/file.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/affs/file.c b/fs/affs/file.c
index 23e088a7ed4f..0774cf7401f9 100644
--- a/fs/affs/file.c
+++ b/fs/affs/file.c
@@ -1012,6 +1012,20 @@ const struct file_operations affs_file_operations = {
 	.setlease	= generic_setlease,
 };
 
+static int affs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+			struct kstat *stat, u32 request_mask,
+			unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	/* OFS has no ->direct_IO, only FFS can do direct I/O */
+	if (!affs_test_opt(AFFS_SB(inode->i_sb)->s_flags, SF_OFS))
+		generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations affs_file_inode_operations = {
 	.setattr	= affs_setattr,
+	.getattr	= affs_getattr,
 };
-- 
2.53.0

