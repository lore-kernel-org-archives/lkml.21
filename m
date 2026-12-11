Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007203;
	b=rm86xnyy8UsEBJ87JbgE4usnor/XIqvemr75VcygT+s5o61jTEMY/hakpVqsmqdkTWIn
	 1TG5ad4KuR4t8L7bo3dapMWI3xv9EZe6BoWbD+wLkG+XZhV1vih8z3mou1fu5uxRYY2Xy
	 hgEjg9htD6kb8vn62/Y88OBQehphdHu3KNFD59tdgcqByMDLpyXVwDscFfDyRRIhx4gzm
	 fp5J1d5ZwDsx/dH5/rEwApqv/Ts5Ux/IhnVSYKhHwnNDXVQXcBHWj6spV2IhedjY2CdzQ
	 uSF5GnLYL+5bmThnNpqclAdf4p+MMsuoUDbhUb+DiM2nWdmSo0xvxppbI6jpRYxmKUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6CxPiKYkbD765ss7SH8APFSwNJFyu4Iadwe4mYjY8F4=;
	b=sWoH0yoBsoA4bWTrt0wj91TtAAMNZJnsIDoRZaXDnwlEk4Y3QuHgHX/SrjSRCp/W5kTF
	 Kb50PZZEGza1DQan/bMT34C7QIzyZToD/M5c9gI+Kr0kuCARusVukh0sxxC/vG91BEAUl
	 Q56NqhFbXlyzVDTyIAYUAIPAXZAs4/AjzwQN2VobPogZsoP2u+Dd6UJrUuKZqQ2Kg8Gzo
	 R+0aWQ5Q2f5YUB6Ow1izQQwgS/NXD6v9xHCENZO7j3PSNnTvHo8xZy8Fy9aWeLv3WqtK1
	 zGrFdnhgyWmW7Of1CC3OovZxhjd6D2gB7BNO2rLmpO2Wd/Ag15tGE+ioyv+453Oyciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTsAXBmo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF632606A339
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fTsAXBmo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 401DD1F0156A;
	Fri, 11 Dec 2026 16:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007203;
	bh=6CxPiKYkbD765ss7SH8APFSwNJFyu4Iadwe4mYjY8F4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fTsAXBmo2rxBepAtYajdIXAhIhrcmD/KUF+qWcDvJPmHjxwNg9mLXOCt5M1dh1Qv5
	 +Nl2Ac3hcdujAlXZVtzskLr6KqEEIdEujf2GB8DYD9PdmBQA0+Helen3vxk71cv/Ov
	 QIStdbbJ3FANNfe4V6FGLwF+iceMKbula1kn8KLFJ0BUhpW6HjGGe1Wm1jbcUoW6N0
	 sUzB1tccTjU/owTWkH/0KZAFqLJuszt1SCkCohFkWul37dSm8KTZbfmbhfVxelG9OU
	 3Aw2cF+LJvLZglqCzItNh7qzeiJJSGjDvOOCYpslTaJJdUX8FOIIlGT5Y2ByeRyRiV
	 x0Hfe3ULstaGA==
From: Yosry Ahmed <yosry@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Yosry Ahmed <yosry@kernel.org>
Subject: [RFC PATCH 04/10] mm: zsmalloc: avoid nesting class->lock under pool->lock
Date: Fri, 11 Dec 2026 16:39:48 +0000
Message-ID: <20261211163954.2782889-5-yosry@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211163954.2782889-1-yosry@kernel.org>
References: <20261211163954.2782889-1-yosry@kernel.org>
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

In obj_class_get_and_lock() for !ZS_OBJ_CLASS_BITS (32-bit, UML), drop
pool->lock after resolving the size class, then acquire class->lock and
re-read the handle to obtain its zpdesc and zspage.

This is safe because:
- Under the pool lock, neither page migration nor compaction can move
  the object, and the handle remains allocated for the duration of the
  call (i.e. cannot race with freeing or rebinding), so looking up the
  zspage's class is stable.
- An object's size class is immutable for its lifetime: page migration
  keeps objects in the same zspage and compaction only moves objects
  between zspages of the same size class.
- Both page migration and compaction hold class->lock before moving
  objects or updating handles, so re-reading the handle under
  class->lock yields a stable PFN and zspage in that class.

The tradeoff on !ZS_OBJ_CLASS_BITS is resolving the handle to its zspage
twice instead of once, in exchange for shortening pool->lock hold time,
allowing obj_class_get_and_lock() to be unified across configs, and
simplifying new code that has to handle both ZS_OBJ_CLASS_BITS and
!ZS_OBJ_CLASS_BITS.

Signed-off-by: Yosry Ahmed <yosry@kernel.org>
---
 mm/zsmalloc.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
index f263bd2b8d468..3abfd5947ead3 100644
--- a/mm/zsmalloc.c
+++ b/mm/zsmalloc.c
@@ -1452,10 +1452,14 @@ static inline void obj_class_get_and_lock(struct zs_pool *pool,
 	read_lock(&pool->lock);
 	obj = handle_to_obj(handle);
 	obj_to_zpdesc(obj, &f_zpdesc);
-	*zspagep = get_zspage(f_zpdesc);
-	*classp = zspage_class(pool, *zspagep);
-	spin_lock(&(*classp)->lock);
+	*classp = zspage_class(pool, get_zspage(f_zpdesc));
 	read_unlock(&pool->lock);
+
+	spin_lock(&(*classp)->lock);
+	/* Re-read under class->lock: PFN is now stable vs migration. */
+	obj = handle_to_obj(handle);
+	obj_to_zpdesc(obj, &f_zpdesc);
+	*zspagep = get_zspage(f_zpdesc);
 	*objp = obj;
 }
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog

