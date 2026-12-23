Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066295;
	b=aJmJE2EPs3UUBAyQoDR+Ly0vgSUpv0wYhYkql1FtKYDgQ8nNeQqgQ/4Xo/LBs+BMoQhF
	 pdtfY+Yawi6QCCs10unncVqnP8AHC+tpa6iDOLrPEngJDdw2UWiVXY813laA4214VSEZM
	 Fs83igny1Yti8vRJk9GRNX+cp4Uw7ROb73T92PLIUbuIKsO6k81tCaJ5riBbm//82wiKb
	 ml/OlMwMlaFc4Z5Zed4jhy2XLDRE/+22HkGbqodv2XDG05iHXjiXvW9tH4xTyx5vsnOdz
	 78xdqg90Lg7JC3lO6lZsuL/1+7g29IBMU9Z2KweTtCkqcW/O///pO0vHsoa/2KCGpNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
	b=whSxQO0r7oSkj5SEebLGfknjYx3DhDsUiFlcLEsdYH5UkRS34//JQvFqtdelDartFPrx
	 iyS70uXTi/SCweFe//cGxMl5wt5CE1ngfIwJyzGmLyNH6b/EJkIENJsBQA+r8jet+xDA4
	 gUDvIFAHeIpCfydm/3/Ey7ZxrYZkaxe9nGqsxqigHKeuBBvMth4Qf/O26icp8oddAsYkm
	 n57wD1z/O5ALOge8287b/6OI4h0OleINEB8YfPYhsyWB09GT+6+vKdHQbxisBpLf8ygeC
	 PT+W9pUeCBzeMJ9Vfvc4jnG9yjOjwNBdvWdnEwGqakejHyK/nwQnqcrVArEImb3uqaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exkkeLWu;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A18606A683
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A18606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exkkeLWu
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-930c0f9c1b1so288934685a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066294; x=1798671094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
        b=exkkeLWuQkle9E+uUSiWUiDL5Jdbg1iM1nAYwp8jrXwNRpdcNOs2rgVCqp8BKikT6U
         hn80t+vdTyni29fo/Za39Psnj9X39lqLbxcuXpFXRfv6UENL4+Nv8CAHD8KIgtKVUgfT
         FXJRma3C9fCrZlEEw8r7NpWFKtiHRaKnecieMprX7Qsaq92dWVqwUln2kn+EMRwpgKoL
         g6SQeLfmXGUhI17l1eJA9tEiYyc6tbQoq6UCWJagDbS0Bo02DeZNAwD8vwwFCnT+JfR3
         EfQVn/vY2xFYaKtUMRGUkO/NqpG88bVQjEW3sw9krP3DduWZ5nrAJerza8JoVjXUvs8E
         Fhrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066294; x=1798671094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
        b=H0IbL/m19CcfnCw3LOGtYY3U5aaWqv2Xsyne3xe+NR2TvvNb4h6o5K7k7gPWIrPhL6
         8UgcHr6iVwEfSE9zIO2qpEKzNS70Pk9SsbJamgfksULD5sw9X0wqHLR30kdlwayKFU4Q
         YzP3SLigOO6y+BNCErnFZr04Ru5tS1hGzQOJaWkIEs9Ios/iWR1jPChsTkXWsWfEZ3cW
         LYJbuVuOjZT+tZHnWOoWNRQoob6rhA+QpzuEXl/mtQ8wWUbxZCVkX/34TE+iAP9LFXeR
         6/80fhWVJ8L1B50yAKA0/IThc3IFTo6t5BMq2fK3HH+kGEPAQoDWzyMK87ITXdIKJ03j
         HzEA==
X-Forwarded-Encrypted: i=1; AL+hErHJugp6mI2JsabuZQWOEAI5/I5oMBx/gwU8ggE3pBjXTYfDP0KusPkPVXdYSX8XVMCi7SFF50ELEG6uW8g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgIac77bnqNp3tu1stoRjpCje1OSY8UIqj3XWwv4DmCrjTztay
	i+vrkQeXxVZbUJ4jCN3vgESw+dAmK3CM7zrUeNV2XUr+VrR9aHIbrlzEkHT/4I11G4k=
X-Gm-Gg: AZFdTZftTZ5I7j9YQl84mS5YgEgjAqEet+0RfqoiuWpovr/XE4tx8vukDiolEjb2dIb
	5mvlupCNH1jzdHZ/C9OPYXVJo5NL4g00o2UHOSSQLkF++cWFgFeSTZ95QOHN9fYEsDGmCHLXXEl
	Zc46q1NIr/X2yUWx8ULyo6voJhU4Vsd8lFvkCMlxhVsQrOG9f7IRaEhrE1THucTso49Zm6dYMzC
	o9Hus/xfLzPVGfz0uQobl1VbIfexlvx3JlRIVTd69x3cskqpHP1bZecrGEYZSAT3MUVO5Y3TbHd
	VlEe5D4a86n/xXoqHrBbWcXPHCeZJTNICmp3V5nVa7vnnGzKuoVWP633tLjC6CVwZXw4eCOf7Gq
	xru5PXUQHc5siwp59D8nc8ivjL6ekAyMJbUNK33riGLupxmNlLUZOTvUyaOQLWJYo1DqC62ONCn
	lY4xtUB7Y/BxFKCTKo70QcB2QjhYhVB+IFTPuwMI6GRRyzwkd7y6gs69uafJovBlJAuqRZxPCfV
	N0GK8i1/1Bg2InUyCvDhVI87e84uCeYqRY9CAmb7wv+cYfmrAZa4+PWo9IdAlakpaV9AbgiiB4w
	c/8HEm2+6Aim3veHg5DbQ+JhjlADqihO7DTafU7Fw+ZAvuRGj+pyxudeyOjmy2AmUfz6Fwx6gS6
	+SLdTg/61eowkBtMWTFYFJdnR+w==
X-Received: by 2002:a05:620a:31a2:b0:955:7112:6f6 with SMTP id af79cd13be357-9562c0009e5mr1273884985a.81.1798066294446;
        Wed, 23 Dec 2026 14:51:34 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924842dca1dsm97576986d6.29.2026.12.23.14.51.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:34 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 04/10] nilfs2: reject directory growth beyond max file size
Date: Thu, 24 Dec 2026 01:51:15 +0300
Message-ID: <20261223225121.304-5-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

nilfs_add_link() appends a new chunk at dir_end without checking
s_maxbytes.  With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-bit
kernels dir_pages() returns ULONG_MAX, so the "for (n = 0; n <= npages;
n++)" loop can reach the page at EOF (n == npages) and append a chunk
there.  That extends i_size past the limit; on the next call dir_pages()
wraps to 0, so the grown directory is treated as empty.

Refuse to append a chunk when it would make the directory exceed
s_maxbytes and return -ENOSPC.

Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 30e2ffc13a33..cfb51aeed3e4 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -509,6 +509,10 @@ int nilfs_add_link(struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

