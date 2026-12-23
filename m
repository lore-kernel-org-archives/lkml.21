Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066312;
	b=HVp2AR/fJMfVWFxHGwDAYytZ1JHKqD6qmKP56nHgMhKqxzXuqrUSfvC/G6X4JY9pq4K1
	 H5m4Vs6qVJjTgf855JYghNPrWs31DLZQAeGS7IUG4De6u+2KWU4Fx6j1fNk3Gd4B2KEKC
	 b800k0NbRpRneubRtFoyEa2ui+Vusu0jD7RbIUuNOWFart+z29AGa2s3hw+/aKCSy911q
	 PMVJNCOn0PUK9EDwPUo2mGpGd2bE3XoBWp7xTVBQC1l6uUH1PNV8AbZsIku7lYgpa7Vd9
	 /mj76oVQIsWscEfkeqizNNu2umNqNeeDphDAZqnA1RWCXUSfJmRT7dQ1lyYcBQEuBoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
	b=yGe4ltS38lWzAXK2LwzeKoGqI7IE1FxiZw1K8F2TGyuWFCgVGZc2K45bcjdcVzNEYDiz
	 k2PfMWFNAYdW0mKYFVB5WuCXwNkZU/fijBljYebDgLRrTWSg5qDkYDRjTnOa+xqHpyA/W
	 OjKc+lzmNwQ0CQhRNX56YhsOHPSr05OjK/JyY8RG8X5mZoHzX5MGLSjm+YwyG5b0LbR4C
	 bkHKgMwza8citvdZ0NfFFeloYWrBpNATCIFabHq7gH42guVThLHURpUjsKNLuomzKEFX7
	 p13mU3x8mX0YFux1ccKLYv/mZG4+LKTNRjF9sCzXDgnztPXWLphzMF/zyRls0EArd5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAPGEU8c;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCDFC606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCDFC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAPGEU8c
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56081eabd66so30935281cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066311; x=1798671111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
        b=dAPGEU8cuXdNUnuJ41Wesv5T7+IvJegyAHAfwxKCdvWkZgL0rKvih3aR6jat6GdaQA
         wrBs6ZzTbBEm+OrZEBLPDe4c5AViio8/wuVxB+WNV2Y/S7AAbbSiQjf8U7kEaG8kQtVh
         vWyZL/fcP74s4RriX87AZiJXhsNnSvT1R/R8TVF0Bg2zMZz7/FfXQmV2e4XavUj4yWuk
         rT1gxuRtiigzrol4QzfK0MlOJl+Eot23mxap4Kr0+ytJ3apopIMhEJ8V7DdrK61ZB+KG
         i5GaJLveCLWxzV2AqQM1CY88iqwmE1MnEckIyVsyiN1cNYFd9G2tlM5ydtbSSJBHTAgc
         cUfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066311; x=1798671111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+RPbYqCeZ4AHfwxTtzCaeoO1rXZdL2+lPVBtCSPGyuo=;
        b=OdVBZeXGpqdcHNC6NGvXdm8OS+U/93dGlnbSOPYH9FINhyo0EQWTB+91gE+E3Zvz3i
         7rA+qRdqdn5b/EsU85R5Cbf9MVdhf0f3N/PMTeAuDfOU+hhNHXEqDfRX8k3a3Wh4eFEZ
         W13GKe1kdlHKmejQN2b1bYY31yHjdnPCOdlpT6O341RUGXf6lR4i1o03VVmPCreS28Kz
         VJjGVUIwxlbO64C+7GjxK0sKBk2PMNLsuL6rCitxdU7tA72NdcV1h8X46nj5oQLfbqxd
         P41ucPIQOC/la/c0eWfQEN8Hhe/H5hWAAvv0sofev2OpRrGQGtmVvr5H8VubcRkWow1B
         zDJQ==
X-Forwarded-Encrypted: i=1; AL+hErE3HkxwoOoGrVlX+ZFnNmBhTYNUn26+LoyTi/i+n7VciWzcfezNv1ruzdC2y5U/Wz24YPbocnKnyQlN8p8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFm/jGLxA5hAGVu8ew/QKScfrQrr7bq+HHCcUlAOHG6VRwEfXB
	2HfK3BMnL0MGu8AE/A5MbDHDcWLdVYscnL820chpn1kH+WXdxhUU2OjL
X-Gm-Gg: AZFdTZfqz4+F3k51xrfGIyGM/Kje2J2A27T0stxU3qTUKK4FNqTbDLj7EzPQOum7NWg
	ElKbJkMKvpx9xdWVbAstE6YId0ThlDj7hr/cAvftNH2ilKDAqDKjrdxOWLTYebVATwQFpyXEym2
	2q+XmTLyBhckQuPiEhNAiDq0ix9iUcbjTof4EHPErsCUo87++ueRKAdOMINkShSoxSxmj7dEAQp
	NhIlcET3tpwW7fDCyN1u/ZcYM0kkGG/BnLaghtRyQE505eG9xAhEhE0CDvepMS9mnGQZ1bear8p
	IxIjsqiT+IJ9CgkEXDciTgwJ0kBGcbh1yGGT4zMwjb0q3FPtJ4XKJGyFgRYJ4vhc2V11zkFLAFY
	2uAJUmIDlYQoMEBUYCu9vR72qZ3ipWyo2bgOXlYRw2V22bzSoFcl1pDfVF2De3KCwYLrajLavNb
	m8GSUUJe+e2ZNvKaDZl/fuy0Xh19Rs/VSwf6jiPXx+beRIZS6mrpEU+IMGo2bzQH5jeBRJiuirn
	rkZXkOABhcVTTCtLaHlMxf6BmGTybg4adFVj+q6qR0me5AUnNaIPvIiwqLonCnGQIaA16OBfu8W
	8FIcle/79MiaN6Drmqw/0Na56af8l8ruB/AJPSk1m9/QOfRBS171yuN6kT0Eb5iNCd30PdgGjDb
	TcnAlLxF0ApEJ3Y39fjkHQhlmVUnehw+SgNPvG2R2M8GNfYRC
X-Received: by 2002:a05:620a:44c7:b0:953:2649:e4b9 with SMTP id af79cd13be357-95627c1e89cmr1333727385a.10.1798066310964;
        Wed, 23 Dec 2026 14:51:50 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cffasm1184391485a.8.2026.12.23.14.51.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:50 -0800 (PST)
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
Subject: [PATCH v2 10/10] fs: fix 32-bit truncation of directory page count
Date: Thu, 24 Dec 2026 01:51:21 +0300
Message-ID: <20261223225121.304-11-ndokutovich@gmail.com>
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

dir_pages() computes the number of pages in a directory as:

    return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
                           PAGE_SHIFT;

The cast to unsigned long is applied before the shift.  On 32-bit
kernels this truncates inode->i_size + PAGE_SIZE - 1 to 32 bits, so a
directory whose size exceeds 4 GiB - PAGE_SIZE reports a small wrong page
count.  On filesystems supporting large directories this can cause readdir
and lookup loops to terminate prematurely (UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB).  The preceding patches fix
the 32-bit page-index-to-byte arithmetic in ufs_last_byte(),
ufs_readdir(), nilfs_last_byte(), ext2_last_byte(), ext2_readdir() and
qnx6 last_entry()/qnx6_readdir(), make minix use a 64-bit readdir
position, and reject directory growth past the on-disk or s_maxbytes
limits in ext2, ufs, nilfs2 and minix, so that those paths are correct end
to end when dir_pages() starts returning the real page count.  The fixes
in the preceding patches are prerequisites for this change.

Use DIV_ROUND_UP_POW2() on one i_size_read() snapshot so the arithmetic
is 64-bit and overflow-safe, the numerator is evaluated only once, and
32-bit SMP does not see a torn i_size load.  Return zero for a
non-positive size so a corrupt negative directory size cannot turn into
a huge page count.  Include <linux/math.h> directly for
DIV_ROUND_UP_POW2().

Do not send this patch to stable on its own: the arithmetic fixes and
growth limits in the preceding patches are prerequisites, and the four
growth-limit patches intentionally carry no stable tag.  Queue a
coordinated backport of the series after it lands.

Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pagemap.h | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index e180e6ef21dc..57a783b2519c 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -8,6 +8,7 @@
 #include <linux/mm.h>
 #include <linux/fs.h>
 #include <linux/list.h>
+#include <linux/math.h>
 #include <linux/highmem.h>
 #include <linux/compiler.h>
 #include <linux/uaccess.h>
@@ -1580,8 +1581,11 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
 
 static inline unsigned long dir_pages(const struct inode *inode)
 {
-	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
-			       PAGE_SHIFT;
+	loff_t size = i_size_read(inode);
+
+	if (size <= 0)
+		return 0;
+	return (unsigned long)DIV_ROUND_UP_POW2(size, PAGE_SIZE);
 }
 
 /**
-- 
2.43.0

