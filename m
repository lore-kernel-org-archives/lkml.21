Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933271;
	b=LKOJF8qgjSbPH8c6+hbSp8rSmmA7jnHJ5q5fUHP0ueQb37bdyRJdkLWdAjQgS1k2wRIw
	 l3u9mgzk0U1Rgedqjmxp4kKymSsFyoNAHK4mUFpc8FEtpywiTHn45vYnDzN0V1ojIZ1cz
	 xV2t8LYmobZcXVMcuZhghmaJ9DDdhVAEXJYwnBc0+GKLN12N4jrcdPopxcYFpf2TjXaZz
	 ZbpbbMKIAAfoJiuCEq6ZK1YDDBo8Bab0+GKH9r+J3arCyoP3uQN8wYXiSvx2/F58yjtnQ
	 aq2n2fu1ByPHoaQ8skC7PfG/KILmGPAPQonjLAlKnFs50LIGqgSWd1iyYjc0jUntEdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=awDqvIDekXSowHrleW/+BxDjAIgJC9wu84u8+MpA/BA=;
	b=Adg+xzWaBl2BCiBic9FiJyt6EHJZwYn9EoPW3XndRrYLGbB7wKgVfOxvJlwOxoerUf84
	 gGE38BeuUJgawsNFRVNLbfHaAiZhAyUwHkMYcKu+D2/qs2Fs1T4+wpcrgot/ag9Z6xI6W
	 jPIbDE0LE7sR1cVXpaOgbfLX9o+HlaOKFGEOvBuAFYHnXpW3VZjEWJZKzrEkIhG+3Cmv2
	 dpzxOinsNsxf1hvO4mV47cIySY/WH5jEbxT5z7o1XZYCRlcP953z4dj/AOZs8mLVZDEVP
	 6IZLJgT2Qrij8RvaUdEClRlZwwzTajIboWOURO6gyayONh6c/HlJyqoRxf3qXIj2f8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYiVfvSx;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F1D606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F1D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hYiVfvSx
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so6300445e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797933269; x=1798538069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=awDqvIDekXSowHrleW/+BxDjAIgJC9wu84u8+MpA/BA=;
        b=hYiVfvSxrGrmybvmliPoUSw1pygXUJWhvMRC7wieA/z6ngXmFyce8gVBABZWLl3sv5
         6OSvt2bb/BIefd3lqr54SKhbAbo++MGycWs3nveBwdge9yweKTrheHFp/7ogmWWsLQxd
         9+JqVYXcg6z3ZdwHBBaQ+0XT1eNTpT4DRtvp8074LAvA2ru5J/HepFmiogDJmGL1zYkX
         gQX8A/Tz5/1S/kgu8PfWPDGgM2ysZPm9/RpWKnoBI+luU43cWTY4FvcIYPZwsYXm9pg1
         Oo9Yy3TZfX4DaaGFXPHseCz3R6mQky/NdwQRwy1d3rBhuwxcSObH4ckHNVv+7q1QOuMt
         WoOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797933269; x=1798538069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=awDqvIDekXSowHrleW/+BxDjAIgJC9wu84u8+MpA/BA=;
        b=S03eRw8lLDFRRmhX4c8X4/hefaxkO4FNkeFKeejkYgKD4IRSnaGNsRsSADYZMgEgLq
         XAvw0Kp73mYfGXk202n8tkKjEwz71pDlp0GWXf6ZEmtCbjdmpkadRwFTqiVyXqmmobmz
         4N6dANZtkeFFy3YRq7ICQjJTcetPmKvyk+Lv2rks1evBG5tPAKde88JuvIS4/mU3nBKH
         gyF6ZgpfFfOB4ZyYTXFBgswIWwVG3aVZJIX0hdLMWZGwxtn6IfcfPWKTERNBefaBkyM9
         okPdfiQJmr3Y4EiztPe6uGzAuFjXUVhGKtSmEstk/QlolsDPEU+VxEXKGlYPtlrkQ6kj
         WkaA==
X-Forwarded-Encrypted: i=1; AL+hErHlLV2gIlt/VQ1AIPKP6Vb+QGNCvXSCWFSF35BcitE/cP5hvsxnONvlxHOeckd/ZE7WNueGgx0J5n3kv+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXjzxDe1jjfJ+vr0cNvKPvCrMgxrCJISz0qZU1fWFKMJEctldy
	kH4uiOVoT6iBMctvi1aEhskWtRVyWjbu6os6VL0Ta3vwKgDqY4AHwzlTN0hD+h+AAvSxqw==
X-Gm-Gg: AZFdTZd6mxXsLGPR3BD0oZlQfYR3UszeymlRLr94uQJP9kA3DaeQY5Qr0ayLWjke0v0
	ubC1y3Y3vVBkiObRP1JDxfsBkEAHXqm24BS9uPH7w+QEO1VDsw3OdJ7QMS2ofywcRdtivPi7mCD
	ix4ye7XWB3Ub4/CnmbVVJ4zU/Zuhgz652o5LY0DvOjwTRer5zuj7wrgeX6VT12EZNLTyX+DeerD
	xwRrJo/ymJMWgaimsOR3IvPmVf7By7TBydNGI2TcT4tsg9CZ8kWKVlLD9jPYAM5zgRJbIOryOcb
	IVOyQpYZX2myB3fkaItLuuYnzirFPd6BUq1R5YeJdjy/HMM5MjEOb1BmfvQSPE/hqdQz3L5tsnQ
	kH4SjZdUNug/BdGSB5J0lNK8bGZ7yr5swp7A0VGIN2PI5idOYoeyaAB9bKT8vUfXZDYG7If+6Au
	aMem2+amcJCUXHQwRzI9GF72olcAxAJZKbNvMxPOh4fZtpByOYylNpk0k/PaYaTBfELFfEtdiID
	2O+eYmNoHanMX5QYtETB4aut4Eg8pZS/HrZNtFlb3xS/+5ewBuMT8Zqy67YBGC6+jt/mlt1Mted
	xNMrT1+HE3zyEK68OzgedyGkFYrER//tAZZTItbXJDa2ktbid8GU6qdHv4Q6xflehGA1nGsf+x+
	qmBtgOg54jmZA
X-Received: by 2002:a05:600c:a087:b0:4bd:999d:9a99 with SMTP id 5b1f17b1804b1-4bdcf895ad1mr26698425e9.8.1797933268944;
        Tue, 22 Dec 2026 01:54:28 -0800 (PST)
Received: from localhost.localdomain ([176.234.115.77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm271484145e9.5.2026.12.22.01.54.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 01:54:28 -0800 (PST)
From: Eren Sen <contact.sen.eren@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Eren Sen <contact.sen.eren@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracefs: make the root inode a tracefs_inode
Date: Tue, 22 Dec 2026 12:54:23 +0300
Message-ID: <20261222095423.5255-1-contact.sen.eren@gmail.com>
X-Mailer: git-send-email 2.54.0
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

tracefs_fill_super() calls simple_fill_super(), which allocates the
root inode while sb->s_op is still the default, that is from the
generic inode_cache, and only then switches s_op to
tracefs_super_operations. When the superblock is shut down, the root
inode goes through tracefs_drop_inode(), tracefs_destroy_inode() and
tracefs_free_inode(). These treat it as a struct tracefs_inode: they
access ti->flags and unlink ti->list beyond the end of the object, and
free it into tracefs_inode_cachep.

This is normally hidden because tracefs is pinned once the tracing
code creates its files at boot. With lockdown=confidentiality on the
kernel command line, tracing_init_dentry() is refused, nothing pins
tracefs, and mounting and unmounting it as root oopses (arm64, master
at c912c0c963de):

  pc : tracefs_destroy_inode+0x3c/0x5c
  lr : tracefs_destroy_inode+0x24/0x5c
  ...
  evict
  iput
  dentry_unlink_inode
  shrink_dcache_for_umount
  kill_anon_super

Reproducer: boot with lockdown=confidentiality, then as root:

  mount -t tracefs nodev /mnt && umount /mnt

LTP's fanotify25 reaches the same path.

Allocate the root inode with tracefs_get_inode() after s_op is set, so
that it comes from tracefs_alloc_inode() like every other tracefs
inode.

Tested on arm64 with v6.18.70 and with master at c912c0c963de: without
the patch the umount oopses under lockdown=confidentiality; with it,
mount and umount succeed with and without lockdown.

Fixes: ba37ff75e04b ("eventfs: Implement tracefs_inode_cache")
Cc: stable@vger.kernel.org
Signed-off-by: Eren Sen <contact.sen.eren@gmail.com>
---
 fs/tracefs/inode.c | 31 +++++++++++++++++++++++++------
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/fs/tracefs/inode.c b/fs/tracefs/inode.c
index e0832b2..5d6bc23 100644
--- a/fs/tracefs/inode.c
+++ b/fs/tracefs/inode.c
@@ -464,15 +464,34 @@ static const struct dentry_operations tracefs_dentry_operations = {
 
 static int tracefs_fill_super(struct super_block *sb, struct fs_context *fc)
 {
-	static const struct tree_descr trace_files[] = {{""}};
-	int err;
-
-	err = simple_fill_super(sb, TRACEFS_MAGIC, trace_files);
-	if (err)
-		return err;
+	struct inode *inode;
 
+	sb->s_blocksize = PAGE_SIZE;
+	sb->s_blocksize_bits = PAGE_SHIFT;
+	sb->s_magic = TRACEFS_MAGIC;
+	sb->s_time_gran = 1;
 	sb->s_op = &tracefs_super_operations;
 	sb->s_iflags |= SB_I_NO_ATOMIC_MKDIR;
+
+	/*
+	 * The root inode is dropped, destroyed and freed through
+	 * tracefs_super_operations like every other inode of this
+	 * filesystem, so it must come from tracefs_alloc_inode() too.
+	 * simple_fill_super() would allocate it from the generic inode
+	 * cache before s_op is set.
+	 */
+	inode = tracefs_get_inode(sb);
+	if (!inode)
+		return -ENOMEM;
+	inode->i_ino = 1;
+	inode->i_mode = S_IFDIR | 0755;
+	inode->i_op = &simple_dir_inode_operations;
+	inode->i_fop = &simple_dir_operations;
+	set_nlink(inode, 2);
+	sb->s_root = d_make_root(inode);
+	if (!sb->s_root)
+		return -ENOMEM;
+
 	tracefs_apply_options(sb, false);
 	set_default_d_op(sb, &tracefs_dentry_operations);
 

base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c

-- 
2.54.0 (Apple Git-157)

