Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174128;
	b=hQ19VkMGYwHNplgVH0TPKJ1+wOJPDhOwQvNVBwf+n4+lS/JV1mZP28Phs1w2LYzjLJba
	 Bzmwe5oNv4xhGES25L2tGz5UUVwI58e8UrhVzx3HtExZsWJWnovsJfF9t3nfXEqNAH0/2
	 YfASNU0BowSyusTRQXMiyk8MAvJDlhIUrnPyu5XALz2k+X/p19fRBdnXdJtd0VyYFnR9H
	 h66194SYJc9hAqCIeDEpr5TgH0PDvytG3s0SvJ7lfTf6kgidVGp2EqKODZQomn0luxAy2
	 uhR8i4ZMOvA8t0ZMMhWPmRDgmfXiJGivZh5fZJwnqhhCk3rYjLxB+BzUGLEtrRB5wQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FL92ouyEcNhn9ijGEusM64Ec3zaxcl7Ef9w9K06QMxw=;
	b=LjtFvDc4wLmq5/5272aFBwwve8n3OZqNlkiJxcNHbPjGdC+blNiJ4ZFNGRxlSHtSJugq
	 pKprQ96pYoVJNfpBuMdeo8h+AVVt4iRJKlsVlk4bw429RFkQ6g/5I+phYy1BngQywfMOw
	 rqmbii5EafQePBS/DF9qrdhLFPqI/IqgfHjoFtyNr/Hrb13B5xzSwNDN/L20oQh7gCPlv
	 HYlp1egLg5/t8qxBORZYFM6AHjm5gddRO/ctKFRDgHrWRwQIgTbmVJuKH6Tqitr0BIOOI
	 c1ScEEHsaKS4h38EFj+kCNIZlkCaizSN1oOB3MRz4IsynLd5U25DizVvXCT700QNV1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaXGoDtX;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C320A606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C320A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PaXGoDtX
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f07a960666so96233365ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796174127; x=1796778927; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FL92ouyEcNhn9ijGEusM64Ec3zaxcl7Ef9w9K06QMxw=;
        b=PaXGoDtXEgLpvxSkiWHO7VZ1L+tpF/lzo+WJqZxvOjKV0epM/qJB69pFCT2tEyAcwD
         iQ1F1spU2O6CuWgtvSYs1YAHLYpBe5zFI9pn15WYon1p2+5nnpt4fjmM+2ah1ij0208P
         NCUGRUVFaV2Yqcy5aLB7d0/53MVBmjuSwgbeP8Ozn7QOeb56y5Qb7mKHO4mwJBw91059
         ggdwuQVLjl/E5Jq+1ismWixTa8vXFwGlgoAypu31AR/oJACDRGR5hcZ3P0DkcGg0OcjO
         R0BMXMYrFaRccqU2arFvt1IRU7/2C6OOZ3ItXkwyaVfVq42zwUTuuTLTCkRGmCQ1iZqJ
         C4bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174127; x=1796778927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FL92ouyEcNhn9ijGEusM64Ec3zaxcl7Ef9w9K06QMxw=;
        b=CpzRLRK8dA/jcTlTz9ewmVzxY2kOkUrpS4C7np5+ufX5pMtYxbynhonnOEJB21JWz5
         YH1SN7Q++LuWk7CZ5y3+IeS4wAbS+jxXx4jx7/OjDQjrdFbREU/2TPE8Bqz09YxRpp3+
         m5FKwAGGbm3iXAoDWNjokCcb85HAgfbgmmIGlrmNEBWQPgZoZI3sXXyTaqDzJsEuK0Ai
         XNXSV8k5Rlo4JrwDmlWAe+3c2DtX9HSuay8hZAtqRHGy6E4GFvbGlkuj+EtFhBYPLh/R
         Req5JZgFyOmzi95bvuP8yaUe4S5TkkNARgnObSlLkOcEgUx4DURUfIPMu4HdDkZoWGl0
         Bwhg==
X-Forwarded-Encrypted: i=1; AL+hErHQKDxBCKk3oM1Hu0h7bhOx010m5SK5qyPZlbiHpEoNlRj4OGpSdOkkSbrva7ZJBWYR44p8lynXpIv7MU0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+R2flP+eOVyhH3OaBDjZQwniKMGAejD/63BjweIsjGnob0gneO
	OvaQc/PLy7aKiTtA+EwWnX/3jVAvQCalBK1LPJu1l2G2//T8k8ogOjmq
X-Gm-Gg: AZFdTZclAc1RRJ3Lsz7/CKpZiPH9gwxJRHXMB5P54rdCt6dcLO+Z33SGTXL2TSchq14
	pUrtXwlzWfLsPQF7e8Zn4XW7WCrXlNFxCkAzGgGQT5XaInDtE3HPnmTSmQ8OOdwgPbH5Qy6FT3e
	MGGpeVy5M18VCMtcyzWezJBQ4TGjO9VIOQTM2HSuev0AXTIyDseAOTvJVFdnuno/k9Yu/sEK770
	I3wyVhmcOmkW9QZOYPlPqmwP9t2sZ/0ZEKwHpmGRFSva5IERe50GNyNvrHTr1biiQLj6UVDYQeY
	eT4gdHks9ESh1ydNidkmIW8jO4L9DVqsV4Tiu3hEoXrVJGXXjdWClLZlJPe6WdLP/eFiAXoQev/
	g0pmurWHgjVf1X6JNaoy1zGo+O874HqWeiEC4rH16PpiY7QS4PFWzWUQRHJoBDB+1JUabKFgvWv
	/O13FU3tGnZ2rl4LchpGfXucf6U27MFt5thc47vDC8DpQUZ268bcwpttFDAd9hLBx47GdpiGILx
	usPyh/+KUgndE6UP9oSUBfBZSWo8iIyacBQDv7hUSC4Xi7vwsZVBhoBj2uZjqY52Oyr5YlxJIaT
	d22JeA2rFmh2uwIkJEgTSciLmWPkmVXVO5OyWNVPaSTaH5oOHma2ON5jSlncAke3YtfC1C290Zb
	2
X-Received: by 2002:a17:902:f54c:b0:2ed:146c:cbb2 with SMTP id d9443c01a7336-2f03f0fcd67mr409393145ad.21.1796174127012;
        Tue, 01 Dec 2026 17:15:27 -0800 (PST)
Received: from O1PCCC03033100.cn.corp.seagroup.com ([143.92.127.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0f5a31dcasm94132015ad.66.2026.12.01.17.15.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:15:26 -0800 (PST)
From: chenglong ma <longpareto@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	=?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Xie Yongji <xieyongji@bytedance.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] vduse: don't set VM_IO on the domain file mapping
Date: Wed,  2 Dec 2026 09:15:18 +0800
Message-ID: <388b521bc7ce839edcabc01c0998fee0711e6e17.1796141756.git.longpareto@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
In-Reply-To: <8c051ac47f91aa3c6583ab306b9b48f39c4a75d2.1796141756.git.longpareto@gmail.com>
References: <8c051ac47f91aa3c6583ab306b9b48f39c4a75d2.1796141756.git.longpareto@gmail.com>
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

Commit bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page
fault path") set VM_IO on the domain file mapping so that
vhost_vdpa_va_map() would skip it.

Commit 99fd6bf43d5d ("mm/vma: enforce that mm-managed mappings may not
set VMA_IO_BIT") disallows VM_IO on mappings managed by the MM. On
v7.4-rc2, mmap() on the VDUSE domain file triggers WARN_ON_ONCE() and
returns -EINVAL, so VDUSE userspace cannot access the mapping.

Drop VM_IO to restore mmap(). This relies on "vduse: reject imports
backed by VDUSE domain files" to keep VDUSE domain files out of imported
mappings. The coherent page fault handler checks that each entry is
backed by the faulting domain's own file.

Fixes: bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page fault path")
Cc: <stable@vger.kernel.org> # requires "vduse: reject imports backed by VDUSE domain files"
Reported-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Closes: https://lore.kernel.org/r/awWOpS3HR_2FTN3I@gremlin
Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: chenglong ma <longpareto@gmail.com>
---
Changes since v3:
- Keep the VM_IO change on its own and restore Lorenzo's Reviewed-by.
  Together, patches 1/2 and 2/2 produce the same code as v3.
v3: https://lore.kernel.org/r/20261130095135.862-1-longpareto@gmail.com
v2: https://lore.kernel.org/r/20261126062915.209-1-longpareto@gmail.com

Please consider this mmap() regression fix for the 7.4 cycle.

Stable backported bb2e6f166547 in v7.3.5 (4c8fdb725614) and
v6.18.64 (1b46b4182d3d). Please apply patch 1/2 first when
backporting this fix.

With the combined changes, QEMU testing of v3 on v7.4-rc2 confirmed
that mmap() succeeded and a coherent vring page could be faulted in.

 drivers/vdpa/vdpa_user/iova_domain.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
index 9955d66d9e83..8acd0672fd30 100644
--- a/drivers/vdpa/vdpa_user/iova_domain.c
+++ b/drivers/vdpa/vdpa_user/iova_domain.c
@@ -588,7 +588,7 @@ static int vduse_domain_mmap(struct file *file, struct vm_area_struct *vma)
 {
 	struct vduse_iova_domain *domain = file->private_data;
 
-	vm_flags_set(vma, VM_IO | VM_DONTDUMP | VM_DONTEXPAND);
+	vm_flags_set(vma, VM_DONTDUMP | VM_DONTEXPAND);
 	vma->vm_private_data = domain;
 	vma->vm_ops = &vduse_domain_mmap_ops;
 
-- 
2.45.2.windows.1

