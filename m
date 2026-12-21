Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839593;
	b=zeDzXF/mP5XW7dURhKZiGVUhSA+enL0tawsKW2d39kTxAx5CQGxmI3RIKEYNYDIEA2Qk
	 71YjtW6m40rEtnDjuaYuAaOG6zSQ6loKTxTTKoX1ubmlTq72AKyGGYy89e4mmEnBTFTBJ
	 bJBXrUhFxJzE7bDifa3l4Tw+wnMRXOmpCgRkyQlLJITW2gU70pLdmqZsWWYO9lGGKJy3i
	 VdWbVMKEJaP7XD2IpI1gDLRdSTg5ebhHS6TAXQs4oBbEVVKFG2skutA7h1krfzsy/l4Pm
	 oS3W7ei1iPLwY5D5M7D4MGLWvLVKhGBhJ4dQBdjH3K2AAAWJuv/mwywRcMM7gXrDsmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qffPNiI/E6e2CGyT6qfgG2tUBVYQnfJzzl9+BJtP0t8=;
	b=TH9P/cCpi4cKhV6t7bfBNl30K8gJ4GMTxRDU3GWZxvYj8744dPRJmzWyhPafTXR7JsgR
	 g5PdT9FfVWRKsA/6DouhUFPjUwE/gYEyGXCou0+3GlHNduqrsrIZOgWbYoIaR88WB1sMI
	 bpmfMtOFGfrUFp9lyKLlfewAnDnZrgftmm0uYrGFQidQsxAVqoU1CoIlAEbwyN3OysqR2
	 As5vj/Q+k01j5Hygm/Cd7hM0DCTCMiCGF/Ci0XB/HwPJqNh63uE2jWrgHiW3Y4rYaBc7c
	 7UQp1n0ngc2Psk+TtBnA0LKqWIsQ/3l+8ezqWoFQnl9+f8IG9+ymdhxTtIwDcZXFgiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b="gSLb/7vB";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCFB606BBD6
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFCFB606BBD6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=gSLb/7vB
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso38871385e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:53:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839591; x=1798444391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qffPNiI/E6e2CGyT6qfgG2tUBVYQnfJzzl9+BJtP0t8=;
        b=gSLb/7vBbgdUE7TxNKK8mw0/jypmWkOQLrdTHZMTMT04QuqucLmNCkXZa5et6X0jaM
         9TkNb2XT4zL3llBe7SsBI/cVkG12ZZpB7d3cwwspKiTIKsNTMhXRwZBR1lOk5J6t7rGM
         brNepkr6+dtSH85bix0HmGo3+OCaFCUadfBk4DGVVSE8hhEVPtuXZL/HrfjGjrz6TUrh
         oKCxJcZwaTMVwaCWzsY3FPYefdHf2IVi4svyzin+Ivg32M/bzk5eIlIV4/wiD8rt8Riu
         +HQ7gz7DzWIURqEUmpkT2WDn3KclEdw6bLdeXKTKCDVusSxcC+I2kO3OMWi4Wn+VySkK
         Uz1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839591; x=1798444391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qffPNiI/E6e2CGyT6qfgG2tUBVYQnfJzzl9+BJtP0t8=;
        b=p/buqoq6N6TsLmHEBRVtMk4txUPPuvnBk1XuDYqybK8hKfPRXwiRp11HXO5tdnUcCl
         alevJXZtjpbJEtDA7h4mv6W07J6iTwuu4MvO3vJBOBNnC0g0fK7AK4hRtCkJ26de/CVV
         8qKGoYC8mDcIYL0eP5GpDKhJ40QR0IH3lxkPYm799VOp80MKk0FT8DdRYZLRivvmSaqf
         eAJmmYkZTZKayCsmZOPKGEyc1/i3jfBC7etS4Qb96gsHv9tjbWkR0kOIrw3n7sW02WLF
         53tPWnLJ9ssw1ABm7Vlm++cyEVdSMQtnKIicZqmRxixOpofNkrazdJyoghC2kJ2UJfJJ
         iLNA==
X-Forwarded-Encrypted: i=1; AL+hErFRWZuqZCARBfAdvvY5lxCby1GeUhWZEdhLBypXdEeg0bHN9kbpfmtLCxvFI0RoF2uwxH2ZwZpxPDtxQ8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1F7cgq0opF5XpP6kszjLZKKuiJRBOWYTdcA4O6uw2C61PUgq2
	9z7etiZTodVJvl5dhOWNH83stpqLgcf4EQfp/xcUYbowR5VSTzvgUnYcPYmN06RPzLM=
X-Gm-Gg: AZFdTZfPUxoqUjRUN2lsKI89ZOFjXlUSyw2x3JVTlKubGIc5FoBxBa3RiG4TwrFTm4+
	Tj+eomobwOeiccG7UslTnJ+5ldtfBxzYbCAxX8vuUdnInuc1Kix6GegIaX4jBmvtQoaYcLToPhI
	q86IBnz9AxvpaINvTq8hpP/sLQROsCes8f7ahsuUrs9IX2Yydyh7dC2SvY73KRIUFVcw0g0INBw
	ZjMXxpAhCDD5FoTXbJed4il+a/+iNUkmoKYM9xwkm0+iyIOOcCE8LgjnZXykoEYki7/PuXiR9kS
	79IoDwK1j/6OWk0Ipu4ZwWMvn2Ru8lFtlJilAW+eKdU14BCjXhUQqwy7AYFxD9mKoy8cmpJD39O
	jnCoDj67RdaL2ajHhxJgg/VzDEOQnEcVClGwPLPtNl63hrfcJrbePwaMx0l+fQzIWPjNoXVCfS/
	XCfk3NZDfKnYlEfhERaCvKlvTyr7He5LJhmelPC4ipZI/89u2kgjGrikiFpYL8vI+eR55FBcBkh
	GEeF3YAlMCJk0odmhaSmuY45b3jYFpCKgelTFM4UoOCPYxb6u/QZ8Dy3P0yz7FFuA53OyHWrYB+
	8RtZqg7FYGivUc8DEKTi+RKGyT57D9Bujy9rAXJ4LK/jeJL+xB4RA1EPGokrbFamxMYbxnMwKY+
	W5m3MhxzBonlab3GmrdGo8Motn5kzrgzTR+R1gnZjZjUMRoBWBw==
X-Received: by 2002:a05:600c:8b66:b0:4bd:a4e3:a6bb with SMTP id 5b1f17b1804b1-4bdb256b11fmr98482905e9.10.1797839591143;
        Sun, 20 Dec 2026 23:53:11 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.53.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:10 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 64/64] ceph: look up split inodes before taking snap_rwsem
Date: Mon, 21 Dec 2026 08:52:09 +0100
Message-ID: <20261221075220.308494-65-max.kellermann@ionos.com>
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

Since commit bca9fc14c70f ("ceph: when filling trace, call
ceph_get_inode outside of mutexes"), handle_reply() instantiates the
target inode before taking s_mutex and snap_rwsem, and the inode stays
I_NEW until ceph_fill_trace() runs under snap_rwsem.  Likewise, since
commit 27171ae6a0fd ("ceph: must hold snap_rwsem when filling inode
for async create"), ceph_finish_async_create() holds I_NEW across
down_read(&snap_rwsem).

ceph_handle_snap() looks up the inodes listed in a realm split while
holding snap_rwsem for writing, and ceph_find_inode() waits for I_NEW
to clear.  If a split from one MDS names an inode that a reply from
another MDS is instantiating, both workers deadlock:

  ceph_handle_snap()  holds snap_rwsem (W), waits for I_NEW in ilookup5()
  handle_reply()      owns I_NEW, waits for snap_rwsem

Other MDS workers that need snap_rwsem then block until the MDS evicts
the client.

The hang looks like this on a downstream kernel, where handle_reply()
takes snap_rwsem in ceph_handle_snap_trace():

 INFO: task kworker/15:0:5852 is blocked on a mutex likely owned by task kworker/10:1:200.
 4 locks held by kworker/10:1/200:
  #2: ffff8884156bc098 (&s->s_mutex){....}-{3:3}, at: mds_dispatch+0x1c61/0x6c20
  #3: ffff888192a613d0 (&mdsc->snap_rwsem){....}-{3:3}, at: ceph_handle_snap_trace+0x93/0x6d0
 3 locks held by kworker/11:1/201:
  #2: ffff888192a613d0 (&mdsc->snap_rwsem){....}-{3:3}, at: ceph_handle_snap+0x388/0xff0
 ceph: [85157a41-0d37-4e41-934e-bf96345b7ef6 74974529]: mds0 hung

Look up and pin the split inodes before taking snap_rwsem.  Under the
lock, look up only the inodes that were missing, without waiting.  If
one is still I_NEW, drop snap_rwsem, wait for it and retry, so that it
is not filled with the old realm after the split.  The realm changes
are still applied in one write-locked section.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Fixes: 27171ae6a0fd ("ceph: must hold snap_rwsem when filling inode for async create")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v2:
- look up missing inodes again under snap_rwsem without waiting for
  I_NEW, so inodes instantiated during the lookup are still moved
- allocate the inode array with __GFP_NOFAIL instead of dropping the
  SPLIT silently on failure
v3:
- wait for inodes that are still I_NEW after looking them up again,
  with snap_rwsem released, and retry instead of skipping them; look
  up again inodes whose instantiation failed meanwhile
- check the realm info before allocating and looking up inodes
v4:
- skip reserved inode numbers again in the second lookup
v6:
- don't warn again about reserved inode numbers in the second lookup
---
 fs/ceph/snap.c | 86 +++++++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 74 insertions(+), 12 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 9e8823c1b5f3..c576f977322e 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1053,6 +1053,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos, *split_realms;
+	struct inode **inodes = NULL;
 	int i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
@@ -1092,11 +1093,35 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (trace_len != e - p)
 		goto fence;
 
+	if (op == CEPH_SNAP_OP_SPLIT) {
+		/* the realm info is peeked at below */
+		ceph_decode_need(&p, e, sizeof(struct ceph_mds_snap_realm),
+				 fence);
+
+		inodes = kvzalloc_objs(*inodes, num_split_inos,
+				       GFP_NOFS | __GFP_NOFAIL);
+
+		/*
+		 * ceph_find_inode() waits for I_NEW, which may only clear
+		 * after its owner got snap_rwsem: look up before locking.
+		 */
+		for (i = 0; i < num_split_inos; i++) {
+			struct ceph_vino vino = {
+				.ino = le64_to_cpu(split_inos[i]),
+				.snap = CEPH_NOSNAP,
+			};
+
+			inodes[i] = ceph_find_inode(sb, vino);
+		}
+	}
+
+retry:
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
 	if (op == CEPH_SNAP_OP_SPLIT) {
 		struct ceph_mds_snap_realm *ri;
+		bool wait = false;
 
 		/*
 		 * A "split" breaks part of an existing realm off into
@@ -1104,12 +1129,52 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), fence);
 		/* we will peek at realm info here, but will _not_
 		 * advance p, as the realm update will occur below in
 		 * ceph_update_snap_trace. */
 		ri = p;
 
+		/* look up inodes instantiated since the lookup above */
+		for (i = 0; i < num_split_inos; i++) {
+			struct ceph_vino vino = {
+				.ino = le64_to_cpu(split_inos[i]),
+				.snap = CEPH_NOSNAP,
+			};
+			bool isnew;
+
+			/* reserved, warned about above */
+			if (inodes[i] ||
+			    (vino.ino >= CEPH_MDS_INO_MDSDIR_OFFSET &&
+			     vino.ino < CEPH_INO_SYSTEM_BASE))
+				continue;
+			inodes[i] = ilookup5_nowait(sb, (unsigned long)vino.ino,
+						    ceph_ino_compare, &vino,
+						    &isnew);
+			if (inodes[i] && isnew)
+				wait = true;
+		}
+
+		if (wait) {
+			/*
+			 * Not filled yet, and its owner may need
+			 * snap_rwsem: wait unlocked and retry, or it
+			 * might get the old realm after the split.
+			 */
+			up_write(&mdsc->snap_rwsem);
+			locked_rwsem = 0;
+			for (i = 0; i < num_split_inos; i++) {
+				if (!inodes[i])
+					continue;
+				wait_on_new_inode(inodes[i]);
+				/* instantiation failed: look it up again */
+				if (inode_unhashed(inodes[i])) {
+					iput(inodes[i]);
+					inodes[i] = NULL;
+				}
+			}
+			goto retry;
+		}
+
 		realm = ceph_lookup_snap_realm(mdsc, split);
 		if (!realm) {
 			realm = ceph_create_snap_realm(mdsc, split);
@@ -1123,11 +1188,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
 		for (i = 0; i < num_split_inos; i++) {
-			struct ceph_vino vino = {
-				.ino = le64_to_cpu(split_inos[i]),
-				.snap = CEPH_NOSNAP,
-			};
-			struct inode *inode = ceph_find_inode(sb, vino);
+			struct inode *inode = inodes[i];
 			struct ceph_inode_info *ci;
 
 			if (!inode)
@@ -1156,13 +1217,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 			ceph_get_snap_realm(mdsc, realm);
 			ceph_change_snap_realm(inode, realm);
-			spin_unlock(&ci->i_ceph_lock);
-			iput(inode);
-			continue;
 
 skip_inode:
 			spin_unlock(&ci->i_ceph_lock);
-			iput(inode);
 		}
 
 		/* we may have taken some of the old realm's children. */
@@ -1196,10 +1253,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	__cleanup_empty_realms(mdsc);
 
 	up_write(&mdsc->snap_rwsem);
+	locked_rwsem = 0;
 
 	flush_snaps(mdsc);
-	ceph_dec_mds_stopping_blocker(mdsc);
-	return;
+	goto out;
 
 fence:
 	fence_client(mdsc, -EIO);
@@ -1210,6 +1267,11 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 out:
 	if (locked_rwsem)
 		up_write(&mdsc->snap_rwsem);
+	if (inodes) {
+		for (i = 0; i < num_split_inos; i++)
+			iput(inodes[i]);
+		kvfree(inodes);
+	}
 
 	ceph_dec_mds_stopping_blocker(mdsc);
 
-- 
2.53.0

