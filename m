Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206685;
	b=39y0L05git+FUYYEtCGruHyT7jYrF1yfS5C/Qo/LsBphVuJqTZo579C8ULJjED/s76NT
	 LDSkh0FMxda1KMyo1QH84JGkTdAa9msd3iLrOPOJJQO0FkFxa163Lk0xr4Q3+ajzU11Wb
	 lEOhV3swsaO58fQuRKdtgenwhpIm+OlPVXvAlHtGLWMWJK4l+3Ps1PHBLydb3e1vzVAGt
	 mMYBjsUCayWv8VgU9Zpl4yB+xj8A6cG0GQxIsA0ZNJYiNasztmNvBVMl6ubxRMUgSZLeQ
	 8kH9iWcEzI9sCNCR/uu28nHiQm8MjVBUPlDeaYpnh755oX1hOqPHJNI8+8AEkLum11A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206685;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=h5ZqOWpE3q4572DIXZHeXTtLli3JKgS/49Rfs8wXypA=;
	b=QdFpuk1yXT2IpdJumCIda6l5jJ/q8ltKDM+h7ht+5KkDkQnqw9S9DKH8mmMju2Deq/cr
	 XjH5L0aJ1bjqkIZCFgxEmciRQH+UTsi9p7UVV7/1I1k0VpcTVA+f98MgRCHbKhwi+3IgH
	 i9mNtoJfISciF+BMtLwSWmjFkyxAqUJ7jZFZHPB9s0In8p95CB4ZV7mjiqJ2iK8f53BJl
	 80UKNQZeQspLnvdOz36C8bwZmtMMIFzBwUTHl9eNm+2BATYY/tmALAMjbpKS7JDRiZ5i8
	 diY32M2YmD6BnACI2zvt79IlPI6CU6TNDrEaVGt18+BpcLJX9AtUjnFRV8ZoxKsp0KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=KJx8oEjn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=BTxoKNiI;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB92606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CB92606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=KJx8oEjn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=BTxoKNiI
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 641AC140016B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:18:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 05:18:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796206684;
	 x=1796293084; bh=h5ZqOWpE3q4572DIXZHeXTtLli3JKgS/49Rfs8wXypA=; b=
	KJx8oEjnbuYTVDILh0aQHD8meop7H5j4AG2aTjklQBU9773e1UTDVVNRv9n/qXdL
	6TIs7Y+CcuvwWMPMNYWnooINN3pIAQ4/fEcMRbODor4w6sxwyy2oxd8J3rdc24ej
	8ptTiYnaGkctPYv8SnL4ghouVwEGrU0U0+QrFhldfKAsuVH7mhnmXdnHzv4cJeJp
	5DMfkdLZFXTUBWM1LRb3akVHUuvwdgUZ9mpMQkLLVUOo/hVlDMSkJ6GaHigRld3Z
	JMMS+UjtBwEIbrY9mhphOuc/+e7zIWcYdR2KzwscJK3Q0hpPn8tAq2veIChPsvf0
	WJoN3j0o1Xy5u4CpM9a/Nw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796206684; x=1796293084; bh=h
	5ZqOWpE3q4572DIXZHeXTtLli3JKgS/49Rfs8wXypA=; b=BTxoKNiIL+LIZd/g3
	WPdSdolk3q38krDr38kVZX0EN4KqrmNIxxGttEmsjlk/Z/UHf13UVxDO2UOegk1S
	9kVUU3QtvyFYMnzhpkaweUVzybq6ExEAEfbChWj1CkpncvXnsYLMBsDP8Ti+YSw3
	s5pgHFX4dTpSK4OkX1ouqmwrF9Y6oJ2Xmzy2epgloUnmyXfb65VAOaqcviKNC2tH
	aCtXE9nx+WfzPP1pFEiK5FmBpzZfq2CW5xoy4wGvnk3blSgW8ZMajeooqaKtaav8
	FrV3pfaOVj+Rfi3FGKU+KOAVTan1AKgsUhblQLJeBL18c+fzBOsH42CamkkZCpT/
	jy04w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206684; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:MMJY7WM5lhT7g+exzVg/QJS5nFvfeU55fOXHC4hc+DyWeIy
	eQAko+1LD3CP7cXjtexfEfGjhmbodFG06Kxcnz0KUD9IeUR/yjUy2apZ1m/UVQPH
	b+80TKySvt9DkHeUsA22ykh7diIrDMHr33eGQQb/SJIQNXWAOUvH4do2QRGdVX1D
	srqkjlz4895ETWuD1cA2bKavbVK5kdpseNIbw7I25t+UUeb/jAFVLria46sLXa24
	szB1xQ8SKYHV7vgOAzEWo0xkjSz7zC3jgWSlOlFkOmXYPUVBjuC9JGSPWxQsyAS6
	k8Fk1LRHEzTI4JRK59dKMsZqyun0VSdYEqT5wgw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:r3jLHFeDn5eTrCjlZoYL6mWINGnDKisJbF36zt3kZ9g=:yzqOwFqAZGrVg7cjqUDLyEFXg6kBY98tDBvTCA/iKns=;
X-ME-Sender: <xms:XPAPa8zyQT5ho0fQf6kKu3O4dw41Qf-oXNT-MhL4kZ_xY-vcXcQ1VQ>
    <xme:XPAPa3O95yRWVhCQsL_IulvJxEvlnMxU5DvxZ3qhLdDD4k76g_JJMNn9VGSDO-KZE
    t_9nmP_yJAlaq6mWLwYIhDZASH1Lb8Gz5lLrF5Kbn2bdfWbtQ>
X-ME-Received: <xmr:XPAPaz9nB8dOlK6kvPf5Z9JVN992HQS_1q4RzvDoCHCmVbHcs6D1QAHS_Exo7jdDSp_PRVqrbLt9Kf7MFcabRovDzBW42vs>
X-ME-Proxy-Cause: dmFkZTGkhgPtipmoKUHzO1jr/SJDMGp4+IDAPcqE28sSOV7oduamCQyhU4HqzsIVnqBi7K
    5WjYU2HbnwjPR60ZGC8ka1iqlnkCi96ybcZY8Wzw/YKH206O9efQTHX+ycWtxSynGIqnXo
    OhIklGsRj6trIvD5a87LcVPvsPth5eQ0rl4iHyfasvISD6pJvyXV3Bi6OLBQfu5BJwtoXl
    ZF4mbVNHapP7zcYNYISqrxcSsVv3iawkhxMm4phpNEmlZSY1fQKgNYJzEhcsuG+yrVlZke
    ixIvbFke0axyvlOP6GiBgWWHkDPCcVvxW4IqXgd3+mOLXJ3sTToHxzWBwdMe3XoNLHCjUZ
    +8NSoq2oGWz9Vc/S4n+kkmO2UjTkdXB26fVLhwsf4Jp+imBfsbinDKRB/6VKfFMqYk3yL+
    3FvLs43bgJdP8JCp54W9O3SpPGr3D7G8WeMt1RBGQdnFoMXCe9tcNoAR6KQTP1UnGjgWiY
    8Nzy5WkUGFHDlFVVQu8nrb7WyO0fyHKch4y6PM+hV/tYtBiicEFKyvrNR/nmwOaVMTePJ1
    /T0NdLjuCMMfpaSWZncFhKCyvTMbSVicJsEo/KoPny9j947+HxE6MPy31bFW/WhNynmUlX
    oQe22CislP+5zXpEkAo/ZcagNqBOp3FcZqJfahbjy0Z8KoDTZFz8tO+93jlA
X-ME-Proxy: <xmx:XPAPa_oQc53uXU4ooIYfQqz4eTr6dd9fFi0n4FJNaMXm12GjuuqIJg>
    <xmx:XPAPa97L2350tdUHXUr0nl9q5BU_dteLfMC973RiKxplepx5NulvXg>
    <xmx:XPAPa3MuErNmZ5x595YCB6hTn0L2RLVabJSe475iWfj_tY9EiO5kZg>
    <xmx:XPAPa3MifC-9Sh6R3fDeBC732gFSoLXmVDi2DeQW2w07jF33uUlFMQ>
    <xmx:XPAPa-ySlbN0kKh1KItvAgRTgQCs7od7dzA6yJ3UcOcj7iAj3LWeoDeK>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 05:18:03 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 3/8] vfs: don't call ->atomic_open with hashed negative in non-O_CREAT case.
Date: Wed,  2 Dec 2026 21:16:36 +1100
Message-ID: <20261202101735.2750150-4-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261202101735.2750150-1-neilb@ownmail.net>
References: <20261202101735.2750150-1-neilb@ownmail.net>
Reply-To: NeilBrown <neil@brown.name>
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

From: NeilBrown <neil@brown.name>

If lookup_fast_for_open() finds a hashed-negative dentry and O_CREAT
wasn't requested, it will be returned to open_last_lookups() which will
bypass lookup_open() and no call to nfs_atomic_open() will be attempted.

However if it doesn't find a hashed dentry, but lookup_open() does find
a hashed-negative, then that dentry *will* be passed to ->atomic_open.
This is inconsistent and somewhat problematic.

When O_CREAT was requested (even if it isn't passed to ->atomic_create
due to permission issues), ->atomic_open will have exclusive access
to the dentry.
When the dentry is d_in_lookup(), ->atomic_open again has exclusive
access.
The dentry cannot be positive (that case is handled in lookup_open())
but if it is negative but O_CREAT wasn't requested then ->atomic_open
will not have exclusive access.  NFS currently has code to handle this
which should not be necessary.

To provide a more consistent context for ->atomic_open handle the
hashed-negative-without-O_CREAT case in lookup_open().

Signed-off-by: NeilBrown <neil@brown.name>
---
 Documentation/filesystems/vfs.rst | 13 +++++--------
 fs/namei.c                        |  4 ++++
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/Documentation/filesystems/vfs.rst b/Documentation/filesystems/vfs.rst
index c1f3ea7aad67..d1d32540e85f 100644
--- a/Documentation/filesystems/vfs.rst
+++ b/Documentation/filesystems/vfs.rst
@@ -648,14 +648,11 @@ otherwise noted.
 	needs lookup.  Cached positive dentries are still handled by
 	f_op->open().
 
-	If the dentry provided is negative (not in-lookup) and O_CREAT
-	isn't set, then there is no guarantee of exclusive access to the
-	dentry - another thread might call ->atomic_open() on the same
-	dentry at the same time.  If needed, a filesystem can ensure this
-	doesn't happen by returning 0 from ->d_revalidate when that is
-	called with LOOKUP_OPEN on a negative dentry.  This will ensure
-	that ->atomic_open() only receives an in-lookup dentry, which
-	always ensures exclusive access.
+	It is guaranteed that this method has exclusive access to the
+	dentry.  If it is not in-lookup, then O_CREAT was requested
+	and the parent is locked exclusively.  This will be the case
+	even if O_CREAT isn't still set in open_flag (it may be cleared
+	if permissions checks show that creation is not permitted).
 
 ``tmpfile``
 	called in the end of O_TMPFILE open().  Optional, equivalent to
diff --git a/fs/namei.c b/fs/namei.c
index cd0ae03b7673..3d4411d73824 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4608,6 +4608,10 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
 	if (dentry->d_inode) {
 		/* Cached positive dentry: will open in do_open(). */
 		goto out;
+	} else if (!d_in_lookup(dentry) && !(open_flag & O_CREAT)) {
+		/* Cached negative dentry without O_CREAT */
+		error = -ENOENT;
+		goto out_dput;
 	}
 
 	if (open_flag & O_CREAT)
-- 
2.50.0.107.gf914562f5916.dirty

