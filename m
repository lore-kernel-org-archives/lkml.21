Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735148;
	b=GrKMZIVu0RJtLhwT26H3In6zXhZ5n4/CJNtVu//2zaU3VXjRzbH9Ss++vpJz2/Dx1VRe
	 XcZmXjNjVzgji5NcCWlDNkZMJciasDrSqKvTV7cf0lRtiZwJAh/0BkXNdcfGhzj3BL4TT
	 DwUhIYfYKJKR673VmloWU8Em3urB9YInk2hfUp1BVQ/HD9CaN+lnbq13lvH0UP5oHRxrs
	 VgF//BWt4Qmjsd9k5LTIAhlzRx6MRkEhI3UOFyV8liKZsGV+mGDndIQ+PHNIayCvdA9eq
	 yCHRFFaNjL1Ee39xfBVCQoelUJAhXo3bLRFl934f8296pFsvb6Ey4q4bAbLnEcrUGpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gFApXsVPD/P582qtseMMKUThw2HX9q38yYt8ZZjQOE8=;
	b=vNVLkxZQbZuHaZyGaDJuvaad/PAU1OAVz5zOQFpwUhxr6w0AkuS2fXTrxmTo4w2Ebovr
	 Vzz6quHK0OlDrIy8w2OikIrsrtJitN/7+99RiTA0kNeS9fqizKFc2bstYyXl9Y6hTOZSs
	 ruVjqh5pznuNJ71Hway8mUHRKly4bPXhfbPm6ngFjfLC98btWJ02MDrHTNGOGAmh8/w3y
	 LcTCDg6dBKnnIrPUQgU7dPKeoeHwEmNHlluGocptZBInVcZYEEA74TeQoJxuZP2+yhVL6
	 BpeoS3jEYZLznv8uUOmLieVy1odKFI47oKrC1qp56a3i/J3V3epN2X0tereMOs5DT3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnURX1g4;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7C3606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KnURX1g4
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so2080434a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735147; x=1797339947; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gFApXsVPD/P582qtseMMKUThw2HX9q38yYt8ZZjQOE8=;
        b=KnURX1g4KuT4A8nej/jPPCEgIIq9rNSeYiBNAYCftXNwU7OAWo35MmM66rQ7qa5zEP
         8XZnxQYkUxy9p8NznjAKPRyjIcdc4uqbCHkegA9nkHgzy/oEYj5dp4z2q2tMzAuS0iPp
         yh8UYj7Nzrg9ExBQMnSArXf30C3aerAYSuq/Eb0GVPhSCVQ2V1ZGCjx39JB65KPnr3hM
         yf/IfZKCbjXKLO35dXfJLwN0MpJoR9YwLUc3dKvAPZNyv9mtYDSQZTPXpyKV72VYB2Ym
         3O9jF7GUSY/0eWPhKpAJoDPe31UhUcL9QwS1dmmKrmQV6Zfq7EPSg5gLs0y2kFA/ImAV
         0WDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735147; x=1797339947;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gFApXsVPD/P582qtseMMKUThw2HX9q38yYt8ZZjQOE8=;
        b=xb10Fyg9jzfIEGu+Tir/3ejtF/v612p2KoFTQRycdla6yrA1gWNO7woQIrsC7lpVoh
         88jULVl/1L5tk4gffv9uHpAVoQztWqHSHwtI5uPWXIRRpzY39glNWNydDDGzwKHqUnAz
         Fv9K16cUOuRrepZDBSgFwDJPsM8u0x5W5YbvjBojRWLyp3Ptv5qhm/iz1X07+QVCdy6x
         yR6u/VCvszR8ZLFmlMU8+Bh81Xf5lgSUfXYgGwBr45U5DRoKxO0pmJUGj8hanf4Yiar6
         69jGWoihzJTuaXMdIQqkvXGef9cGae2vGs5Qt/GusZaEYZF9up27UuYLM0Lkn2ZboR9r
         jADQ==
X-Forwarded-Encrypted: i=1; AL+hErF7f3OuSttapU5c/dsm3oJhUyH9QKeGSkj979o36p/hmBAvzikjWmF5CVqa+dwFs7elXB61quunlnTQlsQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU7DJMzgSU7yJ8Guo6JeWG8BaiTQb1KkD5ZZk2dY6nI6yJamdU
	hAkdweuNNwVW9awBkeosYl/zO7OTmIfaCDQXLPXX+hTFUrnCLjMJjSm6
X-Gm-Gg: AZFdTZekasdonpPhN3sixifUeAhQBqfT0vJMPSZiFzkNlUOLQ4g2z2VR3z9obiii3oO
	1ujG40a+Fm9gTG8+hMElz4krGq0rf4/7Uwf1K4xM6tPSeXytJG51o0tZ9gWgnfXbDKdTrf8zsQn
	AWHqB37lc/0ZOFfO2cPHXxDI4XgN5wnqbcr0UQb+o4skIz8UgyLWO0l+iosyTqOjNAaRwfRwh9I
	px7G/0M2RLFQHr1BRIzw012ZskzEk6WnFXy+PCcCLvuidiYhd1lv4gdl0Jbf4oj+iie6caNxgT6
	hcrMBlfioyLM7L0F5y4Dfq55B8S5L48hRjjfgH+FJfnq7zv2ho0RwpxHdo5/wO477HR2HngJEYc
	oajuyKgIOTrdSeFX/fR8mFQpW0WVfydB111hwgTpl47peiCjXV6eRlt0FDn5pH2A6d5K85i37M8
	mW+9wSjALW19xoARNI2cj8ZtAmHlw90+qztqMLx3K3xmi3t+SOcjpLlvTEB1YQLH2Rm5Im/uGsG
	+Y4+EHsRJ05MR+OfRbk8cyEvIbryR/EIzHV8ZX38ljVbS6rJtA57TdDmzZFoRxHhRqqjJ7RGSQY
	LvpYphvWw4nSQNr2SuKA1A4Uwn+hofVSHVwUYTyG0Cpu
X-Received: by 2002:a17:90b:2f06:b0:3b0:9976:c1c6 with SMTP id 98e67ed59e1d1-3b5e0650b2bmr13006981a91.66.1796735147290;
        Tue, 08 Dec 2026 05:05:47 -0800 (PST)
Received: from localhost.localdomain ([240e:b8f:1df9:a600:c693:b19f:ada0:748])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1235ac4d5sm6709645a12.15.2026.12.08.05.05.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:05:46 -0800 (PST)
From: Vernon Yang <vernon2gm@gmail.com>
To: muchun.song@linux.dev,
	osalvador@suse.de,
	david@kernel.org,
	akpm@linux-foundation.org,
	manfred@colorfullife.com,
	dave@stgolabs.net,
	nao.horiguchi@gmail.com,
	hannes@cmpxchg.org
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vernon Yang <yanglincheng@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ipc/shm, hugetlbfs: fix size overflow in newseg() and hugetlb_file_setup()
Date: Tue,  8 Dec 2026 21:05:36 +0800
Message-ID: <20261208130536.291507-1-vernon2gm@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Vernon Yang <yanglincheng@kylinos.cn>

Two missing size overflow checks on the SHM_HUGETLB path allow shmget()
to create invalid shared memory segments:

1. In newseg(), hugesize = ALIGN(size, huge_page_size(hs)) can wrap to 0
   when huge_page_size(hs) > 16 MiB (e.g. 1 GiB) and size is near SHMMAX.
   This creates an unattachable segment backed by a 0-byte inode with no
   reserved hugepages while charging ns->shm_tot.

2. In hugetlb_file_setup(), unsigned size_t size is assigned to signed
   loff_t inode->i_size without checking MAX_LFS_FILESIZE. With
   SHM_NORESERVE and size > LLONG_MAX, hugetlb_reserve_pages() succeeds
   and leaves an inode with a negative i_size.

Check for ALIGN() wraparound in newseg() and return -ENOSPC. Also check
size > MAX_LFS_FILESIZE in hugetlb_file_setup() and return -EINVAL,
matching __shmem_file_setup().

Fixes: af73e4d9506d ("hugetlbfs: fix mmap failure in unaligned size request")
Closes: https://sashiko.dev/#/bug/linux-839d5886-6759-40eb-860b-64bf7599f112
Cc: stable@vger.kernel.org
Signed-off-by: Vernon Yang <yanglincheng@kylinos.cn>
---
 fs/hugetlbfs/inode.c | 3 +++
 ipc/shm.c            | 4 ++++
 2 files changed, 7 insertions(+)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index f83c85caf874..023fa25af383 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -1531,6 +1531,9 @@ struct file *hugetlb_file_setup(const char *name, size_t size,
 	if (!mnt)
 		return ERR_PTR(-ENOENT);
 
+	if (size > MAX_LFS_FILESIZE)
+		return ERR_PTR(-EINVAL);
+
 	if (creat_flags == HUGETLB_SHMFS_INODE && !can_do_hugetlb_shm()) {
 		struct ucounts *ucounts = current_ucounts();
 
diff --git a/ipc/shm.c b/ipc/shm.c
index 83ac223352ba..cb7b480a3a42 100644
--- a/ipc/shm.c
+++ b/ipc/shm.c
@@ -748,6 +748,10 @@ static int newseg(struct ipc_namespace *ns, struct ipc_params *params)
 			goto no_file;
 		}
 		hugesize = ALIGN(size, huge_page_size(hs));
+		if (hugesize < size) {
+			error = -ENOSPC;
+			goto no_file;
+		}
 
 		/* hugetlb_file_setup applies strict accounting */
 		if (has_no_reserve)
-- 
2.56.0

