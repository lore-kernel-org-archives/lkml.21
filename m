Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839560;
	b=g0TTMwBxSvfDK5istTKDDTq608JoH4Z2VgJdEouN3WOzt7zTHiF64WIv8Bd558Zvx5eF
	 Mg0DN4lzNQRnzz/P6iTIKb9hkqnR6cMd1E8cekDtkEM0NTlloUFQPITgqWJzVWX/BEeC7
	 Ac9UWR9qbUlrm9kxzzVNIUEq4y0/dcK32qhLOddgvqpXkga2X6anPlSavWv88kqWDTkCX
	 FREKJo9zJHf3NQ+BhW4KFrVbXEGUbiqkrHc0Dd+iuEWzmBgWdxwNPFYOE9+Cm/99Qhtnp
	 Y+XWprNGoStvKyOXAxKKVRYo2JJivsFRcOxNn28NquvuxS5FZyaglIPy0AEQTvJr83A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VNfozQwhtPjQP3YM6hLar7+VtxbzyiQa5kOuDpGX62c=;
	b=m553QMO/8Rz7gt/1Cb/6kew+KLasCJkm63va7uvYFsxlkx6IN9/W3po9yiiTf4GneW6E
	 3vbZJKHTznToyAvGpRdJaXGQLMxGuB9axSsBn6+FcZJ/Knq8wRpRezjloOT2L+wpRZ/Ho
	 oZtSRog4raoPQsEkLe6RYLKpiSVfVhY2wwZaGaG1WfCZX0cy9R+axQl5Ge5f7albRKkjP
	 MUSxtLLV8PKtQ8D2WDoJMZTiwg2C2QPkPUn3BESIWKqlUl8Ou2II4hBsF18y2+leo3Agr
	 Tx6GhUTpFIg2Ud7ZwGqIqDrl/GyUaIBJzoBDv5EJrpvUX6jc6piunjT8KA9gUhuM6LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="ErA/fylN";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F99D60A6F6F
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F99D60A6F6F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ErA/fylN
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so30734515e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839558; x=1798444358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VNfozQwhtPjQP3YM6hLar7+VtxbzyiQa5kOuDpGX62c=;
        b=ErA/fylN92ssgjAxBS//oSofhkcFa/EFYyxa1ITkHk9RBPZWNxuwjl3wEt0n4NBL7P
         tmaUnJgbU+haP5Owlfr+uoRrZxyQqT0fAOUQHIBoyb1yQs9iSr6xV8FjMI7Jfw5Sktoq
         ySs4/ZG7x6KrM5lypuCqyLc056bFoqT2xBx5WAa5K/9FtKx2sdf8jKRLpVvbzUg9bU25
         OjQBKA2g3oc1HwRpHlknMUKvRI1+IoqtUq0LXDruC4PeglZdk7Amwzj4fm+OcNFfVXh+
         L2LT7quDx1vLTEj+tvQB8FM1JOyO3wzs7OH+NfQMj66PtZqunrAYyMcPic/G2XlBVc8e
         DGJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839558; x=1798444358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VNfozQwhtPjQP3YM6hLar7+VtxbzyiQa5kOuDpGX62c=;
        b=Zeo0TRr3FkesdDE/QU5F/fwsC2GprvlEzEtJOg4s5yFT00hR2VByLf4w50KEXcXmqw
         ha1Fn4t9nUyYCcfy0WoR88X/gf/zQt5nxI1XXlXTFoU3lsrlPOthlDSZ++/6nQCrRAQk
         8n04bvgGR/BnYHc2nJRNlF8oco+XL5bVMoWiV6InEaqiwCfzSSw+F4XyLbkScFaKf6fQ
         BklvetRLGpy9eoRz9+w/aKeJx9Uhysbu7KXp0O80fSat4LiWahVa7CKlVA+vr+i45nkK
         F/NX95FsSL+8Q2e2bU0E52Ubh30eNmPNt77zN/y7kdIvDGIX6kxn0ND2mHqcefqVT9hp
         foDQ==
X-Forwarded-Encrypted: i=1; AL+hErGKK48/KSuAtwTWdP3TNjfECnYoGxTjpIhvEReKw3ujyFe2nKnip2kvS9Y4dmnQW799QFU/eltUeCbpBHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU84yWXv5+mzSI3fu24vE0w8cIaW3B381gfjHerc09WLVU69lW
	mIhYmxz355Iqjkrrkl0dYiFtKkXh4MSuXlgcZUMt+RXURdYtRKTGRaoaSp4xOlgPG1Q=
X-Gm-Gg: AZFdTZfWKg7ZaNiVDLLrTwb7rutD3+ImUC48vUPtVWNgQNziKvpjTHrAeMNNpysPnng
	hTkeP6O1UBEDkA8vrgpGZiLzs7xtpsKzzMO+6y+Tj6Qhc/6kT2usPK2drMS72FLVvebb2xo1T4i
	qaaXK3t9bX1Ddvk3F55lJvnuO0CzgurFvnClCobXmQz6d/l1mpAOv8cuyjhccc8kR7YpzYdyc5W
	zF3/3WeeYIJKj2r4UwBVKjU6vQ0eTtiNLUW13vXsgW7qtFcD8H6N7ppWXpZwUX1EwCEo3il1Uj8
	0a2WYsjZjdi/C53xu4bsoigbHHjiqXAtJpYdIuqA+8ZAHjF2EMnNQPvAtJwTkrVmnCw8ouc3pvf
	LXHwtPBx9BUtiz+mPnGeg9FCkSh+HW+ga9APdetO1IaBOH/VZQwSTzBKeSy3o0fHEa5cplCXIpZ
	DBUz0LAFkCYVBpMzOTFA8njLGCe9T8z+R8E675aJq22ubE/PlGYFacA+YOjys+NNCoQN6ow1TN3
	LOx/gYGMsYSJBUr1mT/xEBJQxQLczlEuxO39STDwiQ+6Wu7QuTIa3ByPYPXG365E1g8YlDvaQz4
	ltrG8YhlW+ZbOIiRaMFj2MUbE/Y+x+D8QqFf2ZbeWfAr1/ziWrpkCQ0/Q8beLSibk2lBHm/QT1b
	9fysET9HBsN5ymbpu+Qdqr3/LuIpJG9KH7ypRBQCofzsva9vrmg==
X-Received: by 2002:a05:600c:474c:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdb2555f4cmr104933955e9.19.1797839558494;
        Sun, 20 Dec 2026 23:52:38 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:38 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>
Subject: [PATCH v6 18/64] ceph: count only hashed inodes in total_inodes
Date: Mon, 21 Dec 2026 08:51:23 +0100
Message-ID: <20261221075220.308494-19-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_set_ino_cb() counts an inode in total_inodes when it is hashed,
but ceph_evict_inode() uncounts every inode, also new inodes that
never got hashed: the inode preallocated for ceph_get_inode() when
another one was found, and unused r_new_inode.  That makes the
counter drift down, and the inode metrics reported to the MDS wrong.

Remember that the inode was counted, and uncount only such inodes.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 4 +++-
 fs/ceph/super.h | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index 9992d144a814..ee7074f0b69f 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -59,6 +59,7 @@ static int ceph_set_ino_cb(struct inode *inode, void *data)
 #endif
 
 	inode_set_iversion_raw(inode, 0);
+	ci->i_ceph_flags |= CEPH_I_HASHED;
 	percpu_counter_inc(&mdsc->metric.total_inodes);
 
 	return 0;
@@ -848,7 +849,8 @@ void ceph_evict_inode(struct inode *inode)
 
 	doutc(cl, "%p ino %llx.%llx\n", inode, ceph_vinop(inode));
 
-	percpu_counter_dec(&mdsc->metric.total_inodes);
+	if (ci->i_ceph_flags & CEPH_I_HASHED)
+		percpu_counter_dec(&mdsc->metric.total_inodes);
 
 	ci->i_subvolume_id = CEPH_SUBVOLUME_ID_NONE;
 
diff --git a/fs/ceph/super.h b/fs/ceph/super.h
index fa99b0c2ff20..01ef9f778040 100644
--- a/fs/ceph/super.h
+++ b/fs/ceph/super.h
@@ -775,6 +775,7 @@ static inline u64 ceph_get_truncate_pagecache_size(const struct ceph_inode_info
 					      * the deferred work completes
 					      */
 #define CEPH_I_EVICT_ON_FINAL_IPUT_BIT	(16) /* evict at the final iput() */
+#define CEPH_I_HASHED_BIT		(17) /* counted in total_inodes */
 
 #define CEPH_I_DIR_ORDERED		(1 << CEPH_I_DIR_ORDERED_BIT)
 #define CEPH_I_FLUSH			(1 << CEPH_I_FLUSH_BIT)
@@ -788,6 +789,7 @@ static inline u64 ceph_get_truncate_pagecache_size(const struct ceph_inode_info
 #define CEPH_I_ASYNC_CREATE		(1 << CEPH_I_ASYNC_CREATE_BIT)
 #define CEPH_I_SHUTDOWN			(1 << CEPH_I_SHUTDOWN_BIT)
 #define CEPH_I_FLUSH_FORCE		(1 << CEPH_I_FLUSH_FORCE_BIT)
+#define CEPH_I_HASHED			(1 << CEPH_I_HASHED_BIT)
 
 /*
  * Masks of ceph inode work.
-- 
2.53.0

