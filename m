Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032304;
	b=dduQ0TwvvA0v74XF7mc03Zb4/Zuih4+SU4N/hf2tHIx/t6Hj5MiIhdKL4j7K2tOWIj9j
	 WTps60IMABrXsGt+fCo7NjXiw/ajLODzl/jUEXdUKwuOeZLVQ0kMFBvNc9O/BWpD7uF/U
	 /wTQfI6hogWTDArfCNJGlhdhsV56zK/gHm7MEW8pPEES7oxqqlFc2LEz98Eh8FoksVDsd
	 NjioJgBXf8rtx5xzfhIAcCq5RUn9DwKsAqvhdJy4WjAZ1JqgX+KUoujNwz2h/slUd/qgz
	 V7Z9qzBci7bgwQCWEAJLH8aJj1iSDiPTgvkPV0EuxbzWM++MGtH0TU4EJsMG9c/8r9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4+YaiVR3ogqcQDSZzRnOLG534ztUe0BXH07LjIfA5zI=;
	b=W5LhJ9I+pvPGp641NdLt5TzsjutvYrUb4OBOyQMXFyoY/scfBOdUEgaGq05/XCFxh36K
	 Z3vDODtlnhHelYuTNcwDEPxEfy5ODBY1z+c4XM8B4WeGy3zxi/gd1L0vd+3KIgcaPjg2g
	 C6J/a/Kz/CjvL3xYh2hFYx14fBce0q3o/4E0FuYqvNVwJblmGjObMld+dDdoeY/sED9JK
	 JKkPN87R2Uuhpa2CzRmpQ9Ens5xgXtAuW5h+Xi8aL13pMgMbM9FwFqyF6QI32Vv/dtOPd
	 qg49PiYML5jIkhACz+JmwVvZ31t5ugzJLslqcVbpKz4keE53ZGIdNQAywyFCt4tU++w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4oEuHlj;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4508560A2612
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4508560A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M4oEuHlj
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b439e37813so5223414a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796032304; x=1796637104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4+YaiVR3ogqcQDSZzRnOLG534ztUe0BXH07LjIfA5zI=;
        b=M4oEuHljfTSrUeZkBBxcZFtAEDlXxgaV/ZaN0I+bJFPSA/bcwFPuGzJ94TY/UZKxH7
         QQRiT55k/D+ib/Gdq9fVmzYpubD20CNrkT+A8R0NVwvoIDOKsv3PdNeKKWSbioKlK/bG
         CNFnMuCfJ2asxBwgkhKUyNBSanxwix/N1ty1fVRRanovf/yAXTEswc5mi6GwLGplU51F
         Z3kucg1uxyd+8UYM4ce78lWMlOXpfj2cBfKXxWeD+BHLjPlq/zMIeLdC8JWuUDLSFJEd
         jUDI8abPzv71wC3fUKowkd7+zEKIjOtnN7VwFNKBSCvg5lQNpf7OL01YBlMmH61qECIy
         0Icw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032304; x=1796637104;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4+YaiVR3ogqcQDSZzRnOLG534ztUe0BXH07LjIfA5zI=;
        b=FkLbDjXAdshcMW8clec+M6fzPoqXG2J5t02Ao4bMC6Faa0PumL8Ib/dioYJWu4PtYw
         t0JTgL4od8S2Vxr2NifT5Ly9ilyjNre6JTZU9w5GY/OiiUp7ufhV+69ymP8V//TZv+hO
         OpuSuqOPkqss9ScumPR+cr4b+9eSzGqYMLcPSXA+2yX7nJhGpyJTabwi7N5KU1W/ymJh
         NOFit+xnBDbQljcOS392cxU8O2/HmlP1uT47rQGjcrB5h7RwvzdqZ+ykH+p5S3YpTrMG
         uvKL1I5ygnDf3V6RmPWuaUztbEEDN2Yd0iaj4yYnLU6YsmMqh1m73uQRyO40/0nP/dHz
         BeQg==
X-Forwarded-Encrypted: i=1; AL+hErHeii+4A/4a4VdkP9GVovWMGz39PAO27hUYEKFpJa2KTHPo3psnxVBspsI0Q4+382+svSaeOFObtdqxVdQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VETOirwoE0Od3X46jIAGhjjgCSRcI62QQOGO6Wi2yld2j7cT7
	x3jo+A5m9OviEp+G3qzTVPEINjyGdhnXtNxgqeWAxLv3KkpmPeeSNhgc
X-Gm-Gg: AZFdTZekI/CZ4IBIjpsXa+VWr07y9xJOmriFIh4/9J5ROsF8A842u0cUq1ipcUdrea+
	fG5IL72Qx7k5IqSZiob9xwrzy13/ZUEYD7bQ4oXuZJ7lVAPXEvAfNnA2kq3yL+eIDzCOYq9+B/a
	njVRyo7TuMqhO8h1GLmoTTJMyitv9bEP7NL/InmHTKH/QUS5piYxbKITkwCxqX2vkv1iNmj2ja3
	EeaADfM+g6ROCaF3rzJwNEG7AqfCFF5tfcG7CMZfr00MCPfUPq6Bq/2CQURTguBLfGCooqocuPD
	Tw8dYbuoYn4PZ8tRy3tgnTNgK2wHt0vQneK6N94Fuo0j2ffsOPOKild6ODdCUq0+p/FsjBl7rwU
	oWQJVJF1m1Pg/rICxi0Vn+jj+JCRnRUwtiMtbXpr1bxgAaBn0jv0uBdquHKmW6YPWN65D9sWH8t
	gKXKKyeD4jhd2Xs+kKwwxDpMI/VIMzbcXxbZSBnmgsI4wlwNMf8pnEZI5On3nnm9oCwrG7ZrMGM
	4e3OqoOsLGhlbCFmdRcT8s+MUiyyJl/dgGObFugWk3f+nHQepQdiwxONm5Qls7eWTouHcLLpy25
	ZC12osiyXzU9g6PttpYmYGfXoKoXhG/wSugOWfm8mO+Ko1pEmwIs2DbNdKFUjvGUt7im08AxO9q
	0
X-Received: by 2002:a17:90b:388d:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b41cb235d6mr31650630a91.56.1796032303588;
        Mon, 30 Nov 2026 01:51:43 -0800 (PST)
Received: from O1PCCC03033100.cn.corp.seagroup.com ([143.92.127.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b50234fb25sm11619112a91.2.2026.11.30.01.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:51:43 -0800 (PST)
From: chenglong ma <longpareto@gmail.com>
To: "Michael S . Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio Perez <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Xie Yongji <xieyongji@bytedance.com>,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] vduse: don't set VM_IO on the domain file mapping
Date: Mon, 30 Nov 2026 17:51:35 +0800
Message-ID: <20261130095135.862-1-longpareto@gmail.com>
X-Mailer: git-send-email 2.45.2.windows.1
In-Reply-To: <20261126062915.209-1-longpareto@gmail.com>
References: <20261126062915.209-1-longpareto@gmail.com>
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
fault path") set VM_IO on the domain mapping to keep vhost-vdpa from
importing it. Since 99fd6bf43d5d, the MM rejects VM_IO on mm-managed
mappings. As a result, mmap() of the domain file warns and returns
-EINVAL, breaking VDUSE userspace.

Drop VM_IO so that userspace can mmap the domain file again. This also
makes shared mappings of VDUSE domain files eligible for import through
vhost-vdpa. The existing file pointer comparison rejects the target
domain's own file but allows a file belonging to another VDUSE domain.
Each imported entry holds a file reference, so accepting another
domain's file would allow the two domains to hold references to each
other.

All VDUSE domain files use vduse_domain_fops. Check the file operations
at import time and reject any such file before taking a reference.

Fixes: bb2e6f166547 ("vduse: fix VA/PA confusion in the coherent page fault path")
Cc: stable@vger.kernel.org
Reported-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Closes: https://lore.kernel.org/r/awWOpS3HR_2FTN3I@gremlin
Suggested-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: chenglong ma <longpareto@gmail.com>
---
Please consider this for the 7.4 cycle. The mmap() regression prevents
VDUSE userspace from accessing the domain mapping.

Changes in v3:
- Reject imports backed by any VDUSE domain file, as pointed out by
  Sashiko during review of v2.
- Drop Lorenzo's Reviewed-by because the import check changed.
- v2: https://lore.kernel.org/r/20261126062915.209-1-longpareto@gmail.com

Changes in v2:
- Move the hotfix request below the cut, add stable and Lorenzo's
  Reviewed-by, and update the sign-off name.
- v1: https://lore.kernel.org/r/20261125152800.485-1-longpareto@gmail.com

Tested in QEMU on v7.4-rc2. The domain file could be mapped and a
coherent vring page faulted in. Imports of both the target domain's
file and a different domain's file were rejected, with no entry at the
requested IOVA. An ordinary memfd mapping imported and shared data.

 drivers/vdpa/vdpa_user/iova_domain.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
index 28a977248a0d..8acd0672fd30 100644
--- a/drivers/vdpa/vdpa_user/iova_domain.c
+++ b/drivers/vdpa/vdpa_user/iova_domain.c
@@ -76,7 +76,7 @@ int vduse_domain_set_map(struct vduse_iova_domain *domain,
 	for (map = vhost_iotlb_itree_first(iotlb, start, last); map;
 	     map = vhost_iotlb_itree_next(map, start, last)) {
 		map_file = (struct vdpa_map_file *)map->opaque;
-		if (!map_file || map_file->file == domain->file) {
+		if (!map_file || map_file->file->f_op == domain->file->f_op) {
 			ret = -EINVAL;
 			goto err;
 		}
@@ -588,7 +588,7 @@ static int vduse_domain_mmap(struct file *file, struct vm_area_struct *vma)
 {
 	struct vduse_iova_domain *domain = file->private_data;
 
-	vm_flags_set(vma, VM_IO | VM_DONTDUMP | VM_DONTEXPAND);
+	vm_flags_set(vma, VM_DONTDUMP | VM_DONTEXPAND);
 	vma->vm_private_data = domain;
 	vma->vm_ops = &vduse_domain_mmap_ops;
 

base-commit: 44293796526f4343639f87b2acc53811c78b5d54
