Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796008685;
	b=dxoc6XyQEW+HXK75+rXuOmX6XWWkLTknJwFHTxnEOS4yLskdCI2tXz1omWQo9eCJf0eL
	 opiKiKjC8DJ3BHQ40q5HBztaKe8Ey5B83mX30gySCk364AOV52JUkd6l13Xb2/E2h08Fu
	 5V8KRWq+MQnFsDPWE5vB08UTNeOS9Hx2cEcAQC3Xl19wQBdqmllOAnw2rIvSvjpHDKNRq
	 Iv5dPoVs8/J2D3b4JFNwQZsUe0GbtuyLf28QLOVpQt0fKeHGpiiUM2/dsUtgkVVQImnkd
	 LOEnKkMClQT4/ci+Yb5KZEXgkyRIqMSqjgi3oYd7vgSW7nB+BB33IOdWMGfu1v7jZLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=JjwFTiwm1U3FFrSkOHmV5xMx0aHrg2utuX2evKTJj2Y=;
	b=ArzTVysnaSNoqeCN6eURYkBcJIoDAbS3cOcaiEWQ7RDhpzbY6QWjgy0JQK8OIGEILXc8
	 D6JwNeEHJl5vsGGvfelNfbvEsAZ42cANn8kZdbF+jQO5Up76C8fuW2KwG4AHIURZ7fvip
	 l9OJbfdKmoQ5WCbejr0M7NmlyVvHWaidNHXfz9afLlQLNNYym9IvQtQE04sjUWL2Ex3Df
	 S0jT1lP/bCWwznbkqDr2VvhXcfOxBU//CbZxz8QPHGxA8wJ3ugi/DP9W35htZ3PpmvG8I
	 Mjd2SMalUotje+KOBzwsd/FVAoX++g3WC9P+IDQ9v1AsAAbUXDX19mD//4Ne/J362tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaAPA4Dk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B5A606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B5A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaAPA4Dk
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5ee3a3d281fso6358812e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 19:18:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796008683; cv=none;
        d=google.com; s=arc-20260327;
        b=QsBLsUgVQ2HsugJosuPNJ9FdDPpUUYgtMmzZAreAGB8WJOK+MpCU47cVssXMuj6cDq
         Zu+waULQ/fd3DFW5wCaWdoS8hI55zJNydhUGrzPdAu/rKV/xkpKToW/PKrCeZdNsFt1d
         UGDb4bBQIs6IpXAFdMU3gm49dv48dDCxEOHqHlW0N9dXhYjIcWB/kaORz68XMzHp280y
         Bvk5tj+n15rUIgteEWcd8X+OyUkvG+34ZZ41MXcTsBRaijIA0g7DbRbt3Ecb65gN0WkP
         OW4xL5Db1BjaqqzacaWYA/qmLc5ldXYtsYvEkzDhEsjZtztogkGi6mEj0IHjbQV7mC8K
         zxqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=JjwFTiwm1U3FFrSkOHmV5xMx0aHrg2utuX2evKTJj2Y=;
        fh=PYIK65MWM9dyIved8glqqeZYNoFrZDQOdEeroCN3bPw=;
        b=Z3olWPIpmlstBURzT21RSR7D9a6yB13+t9KHw8lgq8+DlXHP9P5Gwl8uKKdQv43dKm
         1npL62fxaloY2RyXWevNhJ6EjSKXtOXYFIWtP9xwGK7Zmn4FTK6CHOkDnS6l10wVCWd2
         XeQtC/9KbzpIfpRcGupYQRh5eNukRMOniMVAB/mSD5KfGcTgsTsljIZb3oRXDNkDeHNG
         7dfFYIAxnXySgv4hekwK0AcdB0fkLD2I12xtRq9Gwc1TcpYsMEpW3NEkP8Nl5s8R/2Jv
         fc2fk9v10wXZdnBH8bW7LDEbZGZF7qghCaYDAR0yNDmCkHyJli/8YTRt5/Sp1/S3BsQe
         J7ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796008683; x=1796613483; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JjwFTiwm1U3FFrSkOHmV5xMx0aHrg2utuX2evKTJj2Y=;
        b=FaAPA4DkmmTYBNQA920JJLTr1QTOOAlDN4NHJh/dk1IDiOHBYzp+Vbp0B6AbN5KwhS
         8+y+tElN/Ej04cxiBXR4R5pNMc3oKTJ0YzTQ0r8H2CUhwStorpE4WbSJPk2QnBcrJMIC
         6pDBi3hb+vlDQJOtlTZp1KHTttgUgRRtemFlW0X2QqPm+XdAQ3Ang69RqGt9ODeavhD8
         VhLZZMQLXoddCyJV0b73wJWG5V8tu8cdvxpdgcF5TqZXiFbHKJ5VxMaQMyyqfKRaUNtV
         JoHaCfF596NpYj6BODjgY/vTvDkFnq5B8eFTFvXtjyLQX0EENV47MmDYBxlUqiYIWckk
         8htw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796008683; x=1796613483;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JjwFTiwm1U3FFrSkOHmV5xMx0aHrg2utuX2evKTJj2Y=;
        b=LTbQA09cGqjjSnhX0X2ERaD5qdQXbCkEtgFAyPkg0nOqhKUxANE1vIfsaVOEjH8IZG
         G22HJyucY4rfs8Ku81KGjjIwIRZYMQhvU8gBSP2ljeWvjvjNQ2VZacf1h04bmRbjTFBh
         fBEfzorSWTUJ8aiGP76HgV9Tp7gmwUpxP3GV6AlKuBdvISV03mnDG2jzCrkFW3ysmamX
         A5CGXxgc63t/fA7WwZyRPEXncWb0hklaADDmu071VXqp9jxbnyl2hn/h2ZM68WWI1Xnh
         oaMxLe1oZ5JZ5V3lsFWQFTMPG61qnPSp3DL1nQ3GHYFYYmGKkhbFu0C038IbTlNlfzqW
         H1ag==
X-Forwarded-Encrypted: i=1; AL+hErHL6Um/Hr68T6zGBK7rbPKcEcPqAXay8sLG9TYBtovtNBKNzcEMi2xNP0kMVmJZwmz2CwgnkQCYAVKH54o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EcOHHjhQd2cnd3R39JMsRYqIOzVE3tw80ZYeQ77wr/TVdEGSg
	QlqBCWO2tm2cCmR4g6czRttsLYMudq9qNe+9Vgta2f0qvvA0pH+0dcJuE96nCMeJype0Uj7fkr4
	CbcprJN+1QTVnXdbFss/MBM1TARWrMXer0w==
X-Gm-Gg: AZFdTZcjKMCOnL4yK2a5aeKC5qwxT0uclDjLvqluEa7FcP4DEfFsUXf//iWsMs+0k2L
	kPkXCnftxfLz6I0PY/+uxax+H6SeSAKbENZ+M4D6pfebFMlTfRjOD0xJU3pQd3VFvDR9dRilzMk
	TXfrGQTD6/Rfx/9bqgL6lnm6vgl4J/vLEHzvVhx5kYE3t8npa2PNmLhhvpI99yjoEIiqk8axHll
	nrNXFmR+CBNAQLN1qlCKNyleMOwedlGVh2vSNlFrboRPxaFA4cUz9hQmeewwbt4GaukD9vzzXx3
	NUaokuR+lMWTc4oXcUdOChOkrOVAMbE/ReZle/WdNQUSLvn0xZ8xiiYCswyLAGZgdvrXIrHjU72
	Uh7H97wd/cPH+Sb1JnOVOUL/aQDK4s3sTnDLzEr8OcUuKHJPWPFXQLg==
X-Received: by 2002:a05:6122:4687:b0:5d0:1207:b693 with SMTP id
 71dfb90a1353d-5ee8adf6ba3mr21336186e0c.1.1796008683596; Sun, 29 Nov 2026
 19:18:03 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 03:18:03 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: pocj8ur4in@gmail.com
Date: Mon, 30 Nov 2026 03:18:03 +0000
X-Gm-Features: Aa3M54olAdi_EajcBuEKv13zl1eoVdfYXblQMKI4AA6l71oc0iglybsAHUGmG10
Message-ID: <CAGDrb2WMTPt2Aj30TtUPyWn_VtUaaTmpmphERgdWLY-9zY80NA@mail.gmail.com>
Subject: [PATCH v4] mm/secretmem: Keep locked memory accounting until inode eviction
To: Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>
Cc: "Baek Kyu, Kim" <pocj8ur4in@gmail.com>, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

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
@@ -189,14 +189,7 @@ static void secretmem_destroy_inode_priv(struct
inode *inode)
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

@@ -296,7 +289,7 @@ static struct file *secretmem_file_create(unsigned
long flags)
 				 O_RDWR | O_LARGEFILE, &secretmem_fops);
 	if (IS_ERR(file)) {
 		err = PTR_ERR(file);
-		goto err_free_priv;
+		goto err_free_inode;
 	}

 	mapping_set_gfp_mask(inode->i_mapping, GFP_USER);
@@ -309,11 +302,7 @@ static struct file
*secretmem_file_create(unsigned long flags)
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
