Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540646;
	b=GgjKk9swsVnhEg13mJGjYNrzBQlzCJe54fFVs4tM/peE8pu3m5czO5reSGoflClnNMj+
	 W4/MJtN8QO4S3Ji2SgkW/tRis+xf9AgKSWasEV+7zQC5rigpbFNMQpgFUch75/OWoeZJG
	 8Y9RVLJ98y1/WHWzcWfhbX8ad3+HMUG5E4IfsLHWK5ZDHde7FHh8rFEfO1z14Nym+V3Xz
	 AJx5zIxmBk09LRH3uQjFkK8wkHkEPnDGIn9Tg5LKNYlRY6I+Eoknhdvp5YbA46iG31tEu
	 3y0jJmTnTOZUrIKHquxt5lFdE57tbQw16oBirTGMEz7xSmuV+1k62DE2iaWaDeVBUtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v0NU7N2OF5oFA9YNOWUjkmOLlctQ5PWfW1/MJ78WLiE=;
	b=fqzqgBfTrzd2MiTrOBT0HcrcODw9pyBxd/BGiQukiTj7Uc7ZWf4bYtebTJeL3e8pKpKk
	 RnU6TugnMM/WIH2yZHzZljl5j2IvIL5iIVRabH+UmU0ARtWI6FdzsyvMUexzUFgDmqsyS
	 IobpX2gHT77EwhJ8OtZ/SFL24Gk2kSCKRFlz/TDJitBYv67mIdQoiifikznLOcjB28yRd
	 H8xPU7DyccYQzHZHA2TNqY75fZTHlQKE4r3FadxQDsoZZ6Pl6YQjkkuJLBx/BMq6JirhR
	 BuaGd8kK7ilHSPYxkKaJcJaEiQkSp5yZGUhWXcl9l5/wKozTFEdHXCVLVfBYHwpBF3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ8IZ+kv;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B8F606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:50:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZ8IZ+kv
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-8479f46ecd8so475812a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:50:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540645; x=1798145445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0NU7N2OF5oFA9YNOWUjkmOLlctQ5PWfW1/MJ78WLiE=;
        b=FZ8IZ+kv6p5BOQAqV1+yxN16YOxd53SDEO2GcTcCUyNnmsl58qQuaQwa1Xb+oc0EHz
         82Iu95p29cf7th7qnB5x8sAlSFtxfsedzrs9HL+7BvQV4E52ifKIkxWfAiAR+oO+6JlQ
         cvR1ZyH2ewuCgvpKN3pq3It7G2D1l5YWR6YGL/5ocuiav26SiaZ/re34nXyISCWMO0Ka
         EPTk7opKRWGK8KeoYagzV3Hk203vyrQcM9lpNDls5J4WEaLFuCcNzRoUijmzWd4OQPF+
         a2F54wdtOJVJU9OUXLDqm2G3CofbnQXnUBq4+bM2fDD/gt+TTQu1diDA+8uaKAaTm0Kq
         YinQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540645; x=1798145445;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0NU7N2OF5oFA9YNOWUjkmOLlctQ5PWfW1/MJ78WLiE=;
        b=fpn42x1V5hnNdRiuvjNpBbAnn21hauQMO88nmaX1pXOdpBWQz+d1xWK0siqbTFEAMq
         JzAKzoNjAghipR3Q7PEuYakXZn/LWLJkrBJJec6aHgMsdSPCYVusG53+jO68jmyII0ZC
         rEM56eYq267NmtW9bcct404vUkB9BtVH0+ys+EBQfGZvzFAtngYdMi8AJ8eq8bNNhbyE
         Bzh/dZzCADL6bWoHLAvy35m3REGe6W2rd/0LdORhX95GjO5LZUwEH/4zOBwYA2IWJ6W5
         xNcLSkmFAecTZtKtHc+HBnDFBN39xJ/WigI5IdfLwM+27iosIP2VXc7dUcrtzw8lmdXs
         8NuA==
X-Forwarded-Encrypted: i=1; AL+hErEfYU0oUgxN4hgBFVEVUcpFt9Vxd0ViHDtsAkEkhlTvhpKA7+dB+JVnABnSeoVFp7gYoaUy2iulnkgJy80=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGzzyogIHNL5SH4YzWa4Wje3MOGpv7b983zOnAPY412y9lfXce
	kMBsEw521t89vuPISKB37Z5pwLWVLEsJeEg6ROsvhzZyqpP2qB9guzdXn5FSfA==
X-Gm-Gg: AZFdTZfTmR2pCJBlhw5o9KnUfXCaNiGGfD0xX4q7BGkqfDz6BSWJ3iT3IpD+021x66I
	yDou6fpseYMMkhxTXmpMAp7j7+ogftBwuiDAVeEWNiC6syxHj1j+XBZ1cVzRFT6OkWAp35uKOgJ
	v9Y9D+mO78Ma0yech4RNLGaHJE86txu6ddcni2P3Plfl/OjVKIeNT0gSSUK2h2pr7QFvNlY8SpJ
	icLy6L+Ftb2PsmagxBsX8N/oHKhNSN5GaN7Fng1BOiw5kVk+qITGaM2FSBqNyJ33NTxK552ESN7
	Tzmej+ytmQrVpqRRhoOXr6bF6JWySPFZ6hW2H+9lVdOb98rJEUqFJceQCh58bqTBPbt1e8Un9Ro
	jFXWPm7oqpBAeStsDzFPJMcX9goGBWxQ/VtOvND4rcNr7m+f+eXXuBYe9aM2OyHU4bjUvoaNdFc
	Zz2y/KdngziqnbfFjm6tQqG0e/0CkxtD9hYZ/hdVy/X0kjizO80lqmZMj/vK3FSZxxoI8FgvgFn
	dG7wX/5u4G1kFhn/Bi5ckiQorajd5f9uf/CowKGq9Yyks26inIVjyncx5hdEbUVsXYhBg8GLhXi
	Q5HPD1HlXVv6xMBGLsW8tnMtcyaYrN2Bqz1ctiVE+vRx3Z82d8gAKtPCHG9KM7Zjztog64RuO1a
	di9ud0LQq22nfi7MBHEUYrRaZvwT0slVYJaL4NIZzhJxnI+eljaAsjUTaFa3TV2077uY2iHvHUp
	M/okiWwuo9dEci
X-Received: by 2002:a05:6820:1386:b0:71b:78f0:73b6 with SMTP id 006d021491bc7-725d9183cb0mr2545414eaf.48.1797540645198;
        Thu, 17 Dec 2026 12:50:45 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm6624773a34.0.2026.12.17.12.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:50:44 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: jgross@suse.com,
	sstabellini@kernel.org
Cc: oleksandr_tyshchenko@epam.com,
	oleksandr_andrushchenko@epam.com,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] xen/front-pgdir-shbuf: allocate the page directory with alloc_pages_exact()
Date: Thu, 17 Dec 2026 20:44:51 +0000
Message-ID: <20261217205040.1285857-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The page directory is granted to the backend but allocated with
kcalloc(). If the backend still maps it at free time,
gnttab_end_foreign_access() defers the grant and takes a page reference
to keep the memory, but get_page() refuses slab and large kmalloc pages
with a warning, so kfree() returns memory the backend can still write.

Use alloc_pages_exact()/free_pages_exact() as grant_table.h requires,
like commit 5cadd4bb1d7f ("xen/9p: use alloc/free_pages_exact()") did
for 9p.

Fixes: b3383974fee2 ("xen: Introduce shared buffer helpers for page directory...")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
I used an LLM to help write and run this test.

Tested on xen/tip for-linus-7.5a (8ad9434335a2) in a KASAN and DEBUG_VM
guest running as an HVM domU under QEMU's KVM-based Xen emulation. A test
module calls xen_front_pgdir_shbuf_alloc() and then unmap + free, as
dbuf_free() in xen_drm_front.c does, and a test-only hook in grant-table.c
makes ending access to the directory refs fail for 3 s, as if the backend
still had them mapped. With a one-page directory (kmalloc-4k), without
this patch:

  WARNING: include/linux/mm.h:2318 at gnttab_end_foreign_access+0x6e3/0x9d0, CPU#0: insmod/78
   xen_front_pgdir_shbuf_free+0xd0/0x180

With 2100 buffer pages the directory takes three pages (large kmalloc).
kfree() gives them back to the page allocator while they are still
granted, and when the backend unmaps, the deferred put_page() hits a
free page:

  WARNING: include/linux/mm.h:2320 at gnttab_end_foreign_access+0x6ec/0x9d0, CPU#0: insmod/77
  page dumped because: VM_BUG_ON_PAGE(page_ref_count(page) == 0)
  kernel BUG at include/linux/mm.h:1990!
  RIP: 0010:gnttab_handle_deferred+0x3f5/0x5a0

With this patch both cases are clean, 3 of 3 each: the directory pages
keep a reference until the backend unmaps them. W=1 is clean.

 drivers/xen/xen-front-pgdir-shbuf.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/xen/xen-front-pgdir-shbuf.c b/drivers/xen/xen-front-pgdir-shbuf.c
index 428187edf85d..3326d016274f 100644
--- a/drivers/xen/xen-front-pgdir-shbuf.c
+++ b/drivers/xen/xen-front-pgdir-shbuf.c
@@ -123,6 +123,8 @@ int xen_front_pgdir_shbuf_unmap(struct xen_front_pgdir_shbuf *buf)
 }
 EXPORT_SYMBOL_GPL(xen_front_pgdir_shbuf_unmap);
 
+static int get_num_pages_dir(struct xen_front_pgdir_shbuf *buf);
+
 /*
  * Free all the resources of the shared buffer.
  *
@@ -138,7 +140,9 @@ void xen_front_pgdir_shbuf_free(struct xen_front_pgdir_shbuf *buf)
 				gnttab_end_foreign_access(buf->grefs[i], NULL);
 	}
 	kfree(buf->grefs);
-	kfree(buf->directory);
+	if (buf->directory)
+		free_pages_exact(buf->directory,
+				 get_num_pages_dir(buf) * PAGE_SIZE);
 }
 EXPORT_SYMBOL_GPL(xen_front_pgdir_shbuf_free);
 
@@ -480,7 +484,8 @@ static int alloc_storage(struct xen_front_pgdir_shbuf *buf)
 	if (!buf->grefs)
 		return -ENOMEM;
 
-	buf->directory = kcalloc(get_num_pages_dir(buf), PAGE_SIZE, GFP_KERNEL);
+	buf->directory = alloc_pages_exact(get_num_pages_dir(buf) * PAGE_SIZE,
+					   GFP_KERNEL | __GFP_ZERO);
 	if (!buf->directory)
 		return -ENOMEM;
 

base-commit: 8ad9434335a28a826943eed95420f99b19d69f98
-- 
2.56.1

