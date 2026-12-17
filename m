Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526813;
	b=v0BImGEjJPP0tB57K9Ar7U5UUs2VKDYr3ovVwpyeHsrJLQ+3/qVLdQxX8e/3Gno54Rf6
	 aPZACr9yvh/4G9bB+zcfk98EZIhcIMpyhyBaPtYh06BRBIfrI3UL7ly32M3rRhz3GdQiO
	 hkdYuwEkAhleVsIe1VkyCK18gKepn+GJtluV0Zzr3gTGxJ6lKi6b7BK9in0jIIf8OowfO
	 FQvQJADWDQvSfzmeRvvsxArGqoOdOdJjl7aVinizuzZSC4fYf6ml+hiByWU9eM6sZrAoa
	 coak8qrW/KoI9GsOO5v/xUOt06BnZ8RV52oRBNwdoh+TqRPZCkAvVECeMIq8CsgvLHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
	b=2eZq/Ki+2rFMH0rM6UrjmsvVDegz/08K87JeMi3wQp4Up1okraMcVZnGS+ekCk5yHwV2
	 yj5XHuIYVDJ+Bc8FlTQ3AQ97rpVNQdsrv6G8W72tIEpm/jhrwWjjDsai95aIM6an7vzTn
	 VR20b5WQ9AyODaC+V0wx8NHiuHemiGAtPuM0JkLH/VeuzKtK5QN/pCF+YEGD0ow9XvWMh
	 4QGKXCs0aTm06Qd07SaYm+wv7sY8eI1URAp0d/NtROYQ1x/iCdk25vnU4SVwse/Nm1BKV
	 dPZvA6fK0FjyytSJkadUpqLpi2XKKRC7rmqeRDL4AxQcJROnrOR2wABNwbbtcuoNf1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=HmI5x04h;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84560606A33F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84560606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=HmI5x04h
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso768972f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526812; x=1798131612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
        b=HmI5x04hCEppkbJMTcR/13EUy0EhRlklj6orz8ZE+ikLufri13eCAbnHFlrdgArwd3
         4ZQMHhejltMu7NSXOLUjbzN9rLCy3gi9g29GnZ8plYbE6qTMa2yk/m1cg0uMxNX6e5DH
         UjfpHFPjVJKVU1WrX/t0gYwDS7LXeiFl7UD6JoM8CabqXR9bW5faC4mHz/vJk/vD1PXK
         AuTajVFOSXKzkGqEAY1ftYtbuNDKnIbJDl7OYwerOwHseQIIAUtWGYezcpB3VRbJZVE9
         EUbWLwPITKfDabBhuP3QrKhnxBs7KF+a4f4dG7RbyRkyQmnFSRBuxjBoqJ2u8S0fRFW3
         RbAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526812; x=1798131612;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYBY6Eo/7I73nPC3gTEzgtM/e/CwwWZsVSz34SLJYbk=;
        b=AMYwCINWcVRrhax7d6S0p/l1qImJ9zfjNBiBynPTAlbVFX4l8uoYX97sX68Slp62vg
         aUXwCuND+x4r28FtlRLR3GoqFiwprdTNbBHx6DLUWgeNoeSZgx4eu8WHbGvo0docYwdU
         G8iQA27LUgiq/Illtlpg+0IMzConzQczcCLEZvpO1vIxyUM5WT+kYISS3Zsme1lF6uFX
         ovvrs2yirwpANgjmdRzv/ig0CKU5+ca0G7n3Gdr4WskVWl+/oP9mNJVNgQmRBB/c4ZMt
         5n7jPQhgGVOjTsvYiXr3H16SEHS3GUIqmrVoDg2RIOv7qxj7YoBEfW3zs149Kr9TtssB
         MKBA==
X-Forwarded-Encrypted: i=1; AL+hErHC/PQh/t2DvPXdGSvVhs6wJH8SvyS2nnh+r0ZudLAHqwbdoymh44jW91i5N8oNDZPhFYdO4LSoq6Y4ZGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZhSlgNnh4eRLIBEs0ld+3VlNUs+IDiNcg3IQMfRoSky3bm2I7
	LlG51LjJ09KLdWstswSIGDI9P1XSK2OtOY9CSd4clVSutdjZ/N6o2JUwjY6m+VMiWcU=
X-Gm-Gg: AZFdTZdEFcnqPzDwzcLnOufBzUe3CBJ1krvOOKLEMa0sff57ODo3CIiDKf8+s1eOnvQ
	Ego+AXzkVpYdEEDkp76AQVGKJgWrBv9Z0IG4jaWAGyg5pRX3yaOIPIpeUQHXDWScVoxN4KmVR2i
	e5Uihku+hyh4aPpIF7tZ8wqVWQoSX3zy2IokmIyj2yuCPAZfeIQR/iq4+Aw4dpjZtBB5nH3uNVD
	bgIg/OpmzxB9ilJD6z7FkmT4Fith/roC8yv5oorS7ZaOwNphxzvU9X7MTUqyRPRnq7u15esrZTq
	nvebXJ/VsIj5h+TX6487icP48yPcrpJPQrI8FKShnugKd5UE+bDs5zXSVBsYGP9aBseWYM/k7h2
	hrw6qerWBV3C2NAQIVdvJoSWAYHm2e7zNZRyjstypCSaenU1UPCyjjuWmPKlRVSLC5q2m5yf2eU
	TZOkGZp6IgNdLOfr2N/jtKnwZxzHDPaq8ws2h44PJJsXZegcKJHwwHksu9DyVrm0K3pAbgC8kAk
	da12umL0NE/i3wwPdAIFWlIx5EsZj0OtPNGrtcfTuT4EF8CqH+fgl34C1KFqj/pScaCNTmrkOtT
	i4UIsHOuQg8pVQwrN0fsmzvOD7EwJDUvcS5+QJKPInSh9j/Hhw4hC9V+hpyljxrfYXni9pDL9jc
	MZZr0EekErK/4oIbO8dIRZIGNy2Vs9ozbY40FQ2Ke+YX6QTDrhX0U+LhX1ixNjhArDEmv8Lpq
X-Received: by 2002:a05:6000:41dc:b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4ec1f1aa869mr4586283f8f.42.1797526811883;
        Thu, 17 Dec 2026 09:00:11 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:11 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 10/43] ceph: don't wait for the reply directory inode under snap_rwsem
Date: Thu, 17 Dec 2026 17:59:22 +0100
Message-ID: <20261217165956.2732454-11-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the directory of a reply does not match r_parent, ceph_fill_trace()
looks it up with ceph_get_inode() while holding s_mutex, snap_rwsem and
r_fill_mutex.  If another worker is instantiating that inode,
ceph_get_inode() waits for I_NEW, but that worker may need snap_rwsem
for writing to finish, e.g. to apply the snap trace of its reply.
This becomes more likely now that create_request_message() leaves a
stale r_parent alone if the dentry was moved again.

Use only an instantiated inode from the cache, and fail the request
with -ESTALE otherwise: the parent was renamed meanwhile.  For a LOOKUP
from ceph_d_revalidate(), this invalidates the dentry, and the VFS
looks it up again.

Fixes: bec324f33d1e ("ceph: fix race condition where r_parent becomes stale before sending message")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index b5ada477f1e8..b50a99f30c15 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -80,7 +80,8 @@ static inline bool ceph_vino_matches_parent(struct inode *parent,
  * moved between the time the request was issued and the reply arrived – fall
  * back to looking up the correct inode in the inode cache.
  *
- * A reference is *always* returned.  Callers that receive a different inode
+ * A reference is returned, or ERR_PTR(-ESTALE) if the reply's directory is
+ * not instantiated in the inode cache.  Callers that receive a different inode
  * than the original @parent are responsible for dropping the extra reference
  * once the reply has been processed.
  */
@@ -89,6 +90,7 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 					struct ceph_mds_reply_info_parsed *rinfo)
 {
 	struct ceph_vino vino;
+	struct inode *dir;
 
 	if (unlikely(!rinfo->diri.in))
 		return parent; /* nothing to compare against */
@@ -113,7 +115,12 @@ static struct inode *ceph_get_reply_dir(struct super_block *sb,
 				   ceph_ino(parent), ceph_snap(parent),
 				   vino.ino, vino.snap);
 
-	return ceph_get_inode(sb, vino, NULL);
+	/*
+	 * Don't wait for I_NEW or create an inode: our caller holds
+	 * snap_rwsem, which the owner of an I_NEW inode may need
+	 */
+	dir = ceph_find_inode_nowait(sb, vino);
+	return dir ?: ERR_PTR(-ESTALE);
 }
 
 /**
-- 
2.53.0

