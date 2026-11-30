Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008858;
	b=pqbzbt1qf9c/fdNt68zB0FsaFnI4GT8EKCX7GH2wTxfWrtkwIQSqCDhhd/F/9bDKEFMl
	 3C5W+LAm9F92p78NMdjuvTBZJv3If+EmYpRt/jdAXbcvxjELxgD2TVkKY1AMKWa9XljdU
	 B2B1JqyBtKpvFpoYtw3ZN4utwenXlO98u7vpglUfSMf/lDi/tUgdebKQAT3w/tS6VLxw1
	 9/2+5Z/T4SeL0JXwkkWQeajQI25/rBXEN8y5HWiyt3HA3TCPc8mM0h3FZLmWPlEXnDEr6
	 nmZV4eFeS5r+Dffds0I3bRYfbOq5DaV+scSopUe3DI/FE1VQl4ugk9oLAAw+hTgBXKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=t4/jgDWgSk3Q8F88A3unW3wVUI0Qv9T6IN3/KvX7xIs=;
	b=Kx9nB70VBZI6wlttnhBFH/LMCN6TnNDeJlKZXgmkgoS9qAnTv2arkKO4vZjkm7Xv6Ol5
	 AvtEFBLTJMVU0iXXXDiY6G3W91itZP8vOobXkVSOGXmsgpSQHTtNSidKEotTKJeUQITSw
	 kHq22bRHQKDe+13jW7edYgC3xt8eZc4lW2RT5swtNf43iN90P6K5WloMhKm7NBARGmluv
	 yIEj7JK8vk8RLOvWgjVfPWcHbSQBJNN1GirK4Xj60LauQie8mrDXFB07B3tWUa+msh8Zj
	 fB4hoI/5ZFbh29+g8qpbBibO6jkBSFK06SBScSJu8UGhdOxPQG72O1trp1g65nI7a2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YxT/q8TI";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C360F606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C360F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YxT/q8TI
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c71feeeaso6859357eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008857; x=1796613657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t4/jgDWgSk3Q8F88A3unW3wVUI0Qv9T6IN3/KvX7xIs=;
        b=YxT/q8TIcnMDR6Srw2Y74ewh5JgJzNmrkldlyBlpFUY7YaxMl8Tw6PxN5thJnwS8LI
         g+OaYqFTobIia0dj4GuQ+0xy2tNzADvMfgUf0J5Y5WwdhbI1jSlfJO6lJhKseNqCG6TZ
         S3ViP3Oh+ZE9UkolgNHSgBq+qsWCAVxVXCb/KB8AjHU3HYUh1xoc1hWGPAdPIrZKxTw7
         bbTjuFrfOWgGQxbcaVlmM9DZRXbTZQbG1dMEBzSP+nD/hVirJfdcMKMA2nqozHxcBHSD
         g4zXoxp+Eb22EwHPH6MzGyrJ0XokgqQZgGrYPbFavP1wSHZ6QBh5ZMeXH+ESLCSQYZ/8
         oJgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008857; x=1796613657;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t4/jgDWgSk3Q8F88A3unW3wVUI0Qv9T6IN3/KvX7xIs=;
        b=tFXjpLNR0aAl+WtrWbtAtz3eMq3cEgaTZqR6I5iAKnvD2Tl9whbzBeKii4sLnfSlSK
         cIkrEOFEnNO3NlTY9kpojgz/nRhqFbMVslTxvrm7zFPhpfoXN53wtKuCU/mI5tNNwdC/
         4Qz3SCo8t/JsCiPc50ZX7L8ETvBXxO6Is9suybGuGtZszr+rPIqNGTL0Gfn+P7tCtfd8
         QFE2Rf4db35RzrZUmeL1L50rzpnSgw+duKcFmAXcMi7uB4KOXi+e4b3GECeGZZKnzfmy
         jQ9t9V1z5HrsUp15c4gR1yb6smtcJih7ysZEdIlkUvf4Q1aGRX1IsdOhEOAfbPF/jlEd
         Ptyg==
X-Forwarded-Encrypted: i=1; AL+hErFFlJcCJFd5dThgZbkigIai2q3biIduDLolr2YnGTd26WbNJIs5gkMb0kiscD6XEicJhok8MuVZQZZp1J8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YAMBjQxtM+QoOtHzdf7Lcf2mFWXL3Pp/buUUgYXUbNF4xzNzS
	W4kDdnj7Zb6ZqkYnqDytNR3kvD+dGIV1DT5DaWkLbWcfdSQDtUikazny
X-Gm-Gg: AZFdTZf7CMYFPILxCrgveIntdLJ0PMazmxfVitwngJPQiEHqj7soYfOoXT/RAHKZnV3
	WHDRsHQLyXj0/M87maMbTPGd/9CF7JM5SE9K+zrfXj7CepMTDtQ9DLfAypv8byiVy+ijNO3rQU8
	Zwios/0oRSciQ7Jz3x/cGToC5gazOzJZl+uAjBZ76zYgZ4KhvmESp7D/RMkVhpmjcLA/sHvHLVg
	xwG+mHd9CbSRd62xEeDCsw+T3+aqgga4KxL/QQ6apnjje2mpHSS4T/CfuSo3ECMJo/TxtHEc39n
	/8ZDUR2iROYKF18GC0p/EAWdX5nGrixlN5v3UC6CdUXiLrJFHjnEFbYzbiMIi6rCbLPD6G/Luix
	uIw7xiYWfTp5CgGUAOXG22j9kz/GQUnlebrYjtAFQzl0KPSu4cTRpqoCMJpnbwLpsOM6UopFhCb
	gqModqT5Tjgkycv8Z3cmv97TmGvmoH7lkjeZ3b+jPfstkUFpktPZYygbAiFUDKUd9si32ao+WiN
	tkNllFyaou0rFSN71tZ5cbi3IX4LNly+kJRvMPe1hCOuBs7brcZcG1SJ4/OclcqEZvaMBmdFkNj
	+UA9u6cZ47HOovaywYm8yt3aojDrUW/jmXE=
X-Received: by 2002:a05:7301:4281:b0:386:a193:9afa with SMTP id 5a478bee46e88-386a1939c38mr28504891eec.11.1796008856804;
        Sun, 29 Nov 2026 19:20:56 -0800 (PST)
Received: from [192.168.45.62] ([218.48.198.193])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm118552910eec.11.2026.11.29.19.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:20:56 -0800 (PST)
From: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>
Cc: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>, David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 RESEND] mm/secretmem: Keep locked memory accounting until inode eviction
Date: Mon, 30 Nov 2026 12:20:21 +0900
Message-ID: <179600882107.30666.13893484586058179051.c113-v4-resend@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

A secretmem inode can outlive its original file. An O_PATH descriptor
opened through /proc/self/fd keeps the inode and its unevictable folios
alive after the mapping and original descriptor are closed. The file
release path nevertheless drops the locked-memory charge, allowing the
same user to reuse RLIMIT_MEMLOCK while those folios remain allocated.

Move private-state and locked-memory accounting cleanup to inode eviction,
after truncating the page cache. Keep secretmem_users active over the same
lifetime so the hibernation guard covers retained secret pages.

Initialize private state after creating the secure inode. The filesystem
root and an inode evicted before state attachment have no private state,
so skip private cleanup in those cases. Once state is attached, iput()
handles file-creation failures and releases the user reference on eviction.

Fixes: 97d34aa65c29 ("mm/secretmem: properly account locked pages")
Signed-off-by: Baek Kyu, Kim <pocj8ur4in@gmail.com>
---
Resend: the previous v4 delivery wrapped the diff; no code changes.

Link to previous v4: https://lore-kernel.gnuweeb.org/lkml/CAGDrb2WMTPt2Aj30TtUPyWn_VtUaaTmpmphERgdWLY-9zY80NA@mail.gmail.com/

Changes in v4:
  - Restore private-state allocation after secure inode creation.
  - Explain why inode eviction can encounter a NULL private state.

Link to v3: https://lore-kernel.gnuweeb.org/linux-mm/179586776810.146060.16432032400935006500.c113-v3@gmail.com/

On arm64 QEMU/KVM, an 8 KiB RLIMIT_MEMLOCK allowed the original kernel
to fault a third 4 KiB secretmem page while O_PATH retained two pages.
This patch rejected that fault until the last O_PATH reference closed.
Injected security-init, state-allocation, and file-allocation failures
returned the expected errors and released attached state at inode eviction.
The hibernation guard remained active while O_PATH retained the inode.
W=1 used KCFLAGS=-Wno-error for unrelated GCC 16 warnings; secretmem.c
had none. KASAN, lockdep, a full hibernation cycle, and long-running
concurrency were not tested.

 mm/secretmem.c | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/mm/secretmem.c b/mm/secretmem.c
index b3f79ad56..706ef6e1b 100644
--- a/mm/secretmem.c
+++ b/mm/secretmem.c
@@ -189,14 +189,7 @@ static void secretmem_destroy_inode_priv(struct inode *inode)
 	free_uid(state->user);
 	kfree(state);
 	inode->i_private = NULL;
-}
-
-static int secretmem_release(struct inode *inode, struct file *file)
-{
 	atomic_dec(&secretmem_users);
-	secretmem_destroy_inode_priv(inode);
-
-	return 0;
 }
 
 static int secretmem_mmap_prepare(struct vm_area_desc *desc)
@@ -216,7 +209,6 @@ bool vma_is_secretmem(struct vm_area_struct *vma)
 }
 
 static const struct file_operations secretmem_fops = {
-	.release	= secretmem_release,
 	.mmap_prepare	= secretmem_mmap_prepare,
 };
 
@@ -274,6 +266,7 @@ static int secretmem_init_inode_priv(struct inode *inode)
 
 	state->user = get_uid(current_user());
 	inode->i_private = state;
+	atomic_inc(&secretmem_users);
 	return 0;
 }
 
@@ -296,7 +289,7 @@ static struct file *secretmem_file_create(unsigned long flags)
 				 O_RDWR | O_LARGEFILE, &secretmem_fops);
 	if (IS_ERR(file)) {
 		err = PTR_ERR(file);
-		goto err_free_priv;
+		goto err_free_inode;
 	}
 
 	mapping_set_gfp_mask(inode->i_mapping, GFP_USER);
@@ -309,11 +302,7 @@ static struct file *secretmem_file_create(unsigned long flags)
 	inode->i_mode |= S_IFREG;
 	inode->i_size = 0;
 
-	atomic_inc(&secretmem_users);
-
 	return file;
-err_free_priv:
-	secretmem_destroy_inode_priv(inode);
 err_free_inode:
 	iput(inode);
 	return ERR_PTR(err);
@@ -335,6 +324,20 @@ SYSCALL_DEFINE1(memfd_secret, unsigned int, flags)
 	return FD_ADD(flags & O_CLOEXEC, secretmem_file_create(flags));
 }
 
+static void secretmem_evict_inode(struct inode *inode)
+{
+	truncate_inode_pages_final(&inode->i_data);
+	clear_inode(inode);
+	/* The root has no state; failed setup can call iput() before attachment. */
+	if (inode->i_private)
+		secretmem_destroy_inode_priv(inode);
+}
+
+static const struct super_operations secretmem_super_ops = {
+	.statfs		= simple_statfs,
+	.evict_inode	= secretmem_evict_inode,
+};
+
 static int secretmem_init_fs_context(struct fs_context *fc)
 {
 	struct pseudo_fs_context *ctx;
@@ -342,6 +345,7 @@ static int secretmem_init_fs_context(struct fs_context *fc)
 	ctx = init_pseudo(fc, SECRETMEM_MAGIC);
 	if (!ctx)
 		return -ENOMEM;
+	ctx->ops = &secretmem_super_ops;
 
 	return 0;
 }
-- 
2.55.0

