Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268524;
	b=k8ggN0uI1EkNVzinEnrL0y6JAcORnWo2QXYFJo37a83Wyoksidtl/QGNd45tkDtksGsf
	 Rly7ZEEhjjgj/lZ3peR1I7yd2HzRAxeXCwRa/gDFHwzoqCe4rEpZrDm5yt6seOPBkiFOG
	 GQe3UjIzV+/v5lGzxe9lyErDipLrdXvno1rnPcbztI2SBKcYfTqY3vJCIg3yOV6USRBEr
	 3JtDIrQp2l86J59E+ZRM1IcDBnfAt9F1zVsB4AN81C96r5/lipTU1i8HxM126duppyprU
	 /ceiPWIBbNYIIWm/cWLk3u5LYWKZzcUDw2IVVaTqoMiuohAkWqhLQfWWdbfXIGeUXHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ME2dheQNrIWKTLdmZcTmq9vzmFyJDyRNNufs+1Pg/Y=;
	b=cJwE0UjvHLXzYOIwA2mECouYAaUK/UdniJ86uxVYFVy+4Br8qWz6IqXGzwnFMfCabGEB
	 r0Yc2htYfeRJtf0vyZ0/R4/P+wFXWiSW3zcYFtOSSwRVsHd4haDwe8M3/UHDMS8FEKXFD
	 sRyK2KtDYWZ1TcaCDx5sZS2nwUz/782S+DHQ2XsMevXSErWgx8tpl/GTRTfe5YJmY/d03
	 YvI5tNWh0g+/BHwwEpwOQdACCYl0AHpvBQQLZjQM29DVCYhXyvQxxaXXizfr4iflgbEI9
	 hpjuStPC+d+A9+3Tieemofpr/JfU/vbWw5+Je4CAaU+2T+LnmjDEHI83WsZMxM11Z0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=method-b.uk;
	spf=pass smtp.mailfrom=method-b.uk;
	dkim=pass header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=INOH8NlF;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB6D606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB6D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=method-b.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=method-b.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=method-b.uk header.i=@method-b.uk header.a=rsa-sha256 header.s=google header.b=INOH8NlF
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso26148325e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=method-b.uk; s=google; t=1797268522; x=1797873322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9ME2dheQNrIWKTLdmZcTmq9vzmFyJDyRNNufs+1Pg/Y=;
        b=INOH8NlFqZRnfa15Wx0Mkr48m7tVi/tNiOD9O+HAAMwdARnZjR7dAUjkMng+mJiLtN
         F/naiSfbhuIA/dTrbjkW5usfg4lAUoxZPmY5B8Rc3mg9V8zCrJwdPE15ST+FlLSW9347
         F30wlqGQVha7+dOIp13UBLRujnpn+3N4fQHvc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268522; x=1797873322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9ME2dheQNrIWKTLdmZcTmq9vzmFyJDyRNNufs+1Pg/Y=;
        b=dtIk144lmQkjYOPSQocIfJldUhjTeLHcndjxBJPymakS8oSuxKVobsPZq/D39rG3vu
         jdstmOFaHrEbBS2if5wYxPnaaQWnTlo67kxqeE16VmODUf5D93dqYEj/tYU8KfxuObb7
         qBB2YmsojIUaAAkxcnEkrQ1KjGkuGszB0iPS0N2+aV+Z5ACbK07LLH5oS6PXjYwiRAiv
         WB26PgJ5nWvMWTr8FdipUhNTWSftZPo+WscD+RMx5KSK+ifl6o8iPDFMs6HVQ4uUmHKV
         f/vN/PsHMqpjwdzNORi6r8K/iCo0pC2jGxoswirCgnKd6Q1BHBGv30Gki9fJLdkrcugJ
         dTaw==
X-Forwarded-Encrypted: i=1; AL+hErHrqJvheXzA105aHRNxxq0LxFGeuSEiKstS8CJho8XWdv+RDLEVgyZEMOLWMhkYWxoSsH/LvMi2GXjFFOo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PTp4mk/ltyFZbvw59W9ipbnupBG1m/oKRgmegwJbAJHIJ0YuM
	5wZctJQu5W0VWTaFpx5L2TVr5XoDYKRBjNADossdObv21MsCujO9OO8ZGs1Ppz/mQBjuMvckaoE
	KdUwUEK3R6w==
X-Gm-Gg: AZFdTZcJVi6+VrPLuwRRYyISjYNuNCCYaXJYX/hR/Yi0GdzCJ2Kcg5FasfLwKNZATo7
	UiqOw+hSjp9vIWlGDWyLew83YETo35hqILP1hlz6s/l3H4QRZRw7VoBHv31MVMfbNyy6BMDB3Fm
	bDmTT3a/3jtbW0MibKK5dwrxVKapnGjQBdIqZD9c4HnYOINPAud/GATQ8jSQqf5ALuS+yPMJeUS
	YVPIjCTCqrZRqQdU7ym2AGX4Mnzxe7TntRQ9nQhDdoGv9ovl3o7Un1NLPKbMktq+YRXK4ia5J2Q
	eiehJNEPj0uH/MERCRdsbgu0NIZ718QtubFYy98Kc070FvVwlQCaHWv9RmHHMEzwk0XiVmE+isw
	oQlewkYyDwLvVU7lCXNwHB/cM7oRiHnhQTaFm0KAx8Z75Niwq+/QVjqxhQM13eFR6E85XZBnK4C
	lcda3OcHDGQHIyKsh1UizB+xdxaK/Ek0ok6yUHulFgL7v5WL/6UOVKxqyja5kByOCtnzGzF58K5
	SF3DIkuaiorqbPqpIklgIqTksFxOFmycvmEcoAaTqtQn+f8rSmHRRvTOQzlerEBTdLeZpIFi2mF
	DaSZqMa9hfw+h1LQbIdr4dKIgsgFNQ9hGxQKCPHzlhh6wcw36UAbr7wK9qT5txClqlCHPZrovH6
	+kMgPoyRVzTINpTt/eC1tyRCG+nyHkeX+HCzzS9LIjndEFh0=
X-Received: by 2002:a05:600c:468a:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bc34d238b9mr142463385e9.13.1797268521724;
        Mon, 14 Dec 2026 09:15:21 -0800 (PST)
Received: from mbl-desktop5.home ([193.9.15.111])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd87fca15csm19546785e9.4.2026.12.14.09.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:15:20 -0800 (PST)
From: Michael Mulqueen <mike@method-b.uk>
To: Dominique Martinet <asmadeus@codewreck.org>,
	Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	David Howells <dhowells@redhat.com>,
	Pierre Barre <pierre@barre.sh>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	v9fs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev,
	Michael Mulqueen <mike@method-b.uk>
Subject: [PATCH 1/3] 9p: fix i_size update race in getattr with writeback caching
Date: Mon, 14 Dec 2026 17:14:24 +0000
Message-ID: <20261214171426.1490134-2-mike@method-b.uk>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214171426.1490134-1-mike@method-b.uk>
References: <20261214171426.1490134-1-mike@method-b.uk>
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

From: Pierre Barre <pierre@barre.sh>

With writeback caching (cache=mmap), v9fs_stat2inode() and
v9fs_stat2inode_dotl() unconditionally overwrite i_size from the server
response, even when dirty pages may exist locally. This causes processes
using lseek(SEEK_END) to see incorrect file sizes, leading to data
corruption when extending files while concurrent stat() calls occur.

Fix by passing V9FS_STAT2INODE_KEEP_ISIZE when CACHE_WRITEBACK is
enabled to preserve the client's authoritative i_size.

Fixes: d9bc0d11e33b ("fs/9p: Consolidate file operations and add readahead and writeback")
Cc: stable@vger.kernel.org
Signed-off-by: Pierre Barre <pierre@barre.sh>
Link: https://lore.kernel.org/v9fs/20251227180137.730385-1-pierre@barre.sh/
Tested-by: Michael Mulqueen <mike@method-b.uk>
Signed-off-by: Michael Mulqueen <mike@method-b.uk>
---
 fs/9p/vfs_inode.c      | 7 ++++++-
 fs/9p/vfs_inode_dotl.c | 7 ++++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index 73776416902c..d9207b8c2308 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -1016,7 +1016,12 @@ v9fs_vfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	if (IS_ERR(st))
 		return PTR_ERR(st);
 
-	v9fs_stat2inode(st, d_inode(dentry), dentry->d_sb, 0);
+	/*
+	 * With writeback caching, the client is authoritative for i_size.
+	 * Don't let the server overwrite it with a potentially stale value.
+	 */
+	v9fs_stat2inode(st, d_inode(dentry), dentry->d_sb,
+		(v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);
 	generic_fillattr(&nop_mnt_idmap, request_mask, d_inode(dentry), stat);
 
 	p9stat_free(st);
diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index b224a0893177..2cef6af94df2 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -471,7 +471,12 @@ v9fs_vfs_getattr_dotl(const struct mnt_idmap *idmap,
 	if (IS_ERR(st))
 		return PTR_ERR(st);
 
-	v9fs_stat2inode_dotl(st, d_inode(dentry), 0);
+	/*
+	 * With writeback caching, the client is authoritative for i_size.
+	 * Don't let the server overwrite it with a potentially stale value.
+	 */
+	v9fs_stat2inode_dotl(st, d_inode(dentry),
+		(v9ses->cache & CACHE_WRITEBACK) ? V9FS_STAT2INODE_KEEP_ISIZE : 0);
 	generic_fillattr(&nop_mnt_idmap, request_mask, d_inode(dentry), stat);
 	/* Change block size to what the server returned */
 	stat->blksize = st->st_blksize;
-- 
2.53.0

