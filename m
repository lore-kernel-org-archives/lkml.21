Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441168;
	b=X7nI4NyQwtRjH3nVCQ+YlcRYh18LQCYcb0LL+d/XfaKMgIFKrphbLKKrYMq8mVAE5Vj8
	 p/Dw9Z75jukOGllEQusoisrglVE7DsJCQF70ASLTHBgVdw5wy6BSnQQExIP59MROx7Ctc
	 uQ1tRB22jIQiXNfHbA1CBdbcEWtExnComhn15GCzPoWNnkmn0YWFAIozlbshDFPl2daIW
	 5s9egKelGv2tmC2sY6UTJ5QrqBJ+EdvJtqTOUf/AC3oZfaNHvOztYOe6GbY3lRsYoNOac
	 6p9fJTNwuEzEDD5V+O3YSXIRog0clD0PnJvcUfSvbIC1NNRr2hYsn0rovoY1Br77G5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n0ez/WxSgueC6tgyMMO+Mz1x8TiGTRzlGt/u7bU4T78=;
	b=GdLnjnFc/1u6LvR74XcfEtcHUbLhjXf82dd3CwzKZvKttL9cOinMzTetNnGHvUM7qtIq
	 7VvEVFDPr2g5SJhWL/a07yYVV50qxNuYC8tvoIXrfHxyf4oKGaB2p1oOh/cOevJsiujm5
	 2r5axHtSLNzDqpcPN4Y4iq4sUDRy8Cvqy2hKuBAN1D481fU/DrXwAtITlOp8jKWI6P0xI
	 mTBga+BLEPAceRRsjb9tYag7VOUaKrNPQOhy9xjtDhKu5FOxq8E3EVhINWJvUcKxH2Zfr
	 a0wMVxpgSLKmsMYSEgzPf1LF/c1Q9qbiKkkEif0jnpE2+/Qwl34qaFJykJKReLoKMTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RqVlos+B;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B63E606B77C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B63E606B77C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RqVlos+B
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so13352165e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797441166; x=1798045966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n0ez/WxSgueC6tgyMMO+Mz1x8TiGTRzlGt/u7bU4T78=;
        b=RqVlos+BWu39p0C/mmvGZLJ2dPvxaJxubxdXxXN54r5XNA9O+dMiU3yvDCSooA3Lya
         xct6i/7Zpgiwd5gm0ByUC/QCspYW0hViuoiM3eQHVVzsNM3+sO9K7WurhsjnL30IsR40
         ilYcemb6zEbvDSXwKAxPgaIbGbjqYVhcJ8KmNH4ZumjN8iS7W4QmEix+ejpePVWM6cS+
         Sj0SgrKqU/GLVyiAwn+U/JagUbcmfyKB+hXpoomBVzVQNh2Secgw2DDZqWx923fhE2YP
         NPfPmzZLvyMKkGsTxx+grZdnel2wD+PT0cCZzrFMOHchfTWuQ/PdzteQFXltnUYMeaiS
         NJOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441166; x=1798045966;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n0ez/WxSgueC6tgyMMO+Mz1x8TiGTRzlGt/u7bU4T78=;
        b=r5OCYbQtCJeEolF+6mxDZ8kO0SFJP1oJnJ2Ouif06xecVzxHDJsXyg4q8a4Of+ckkH
         qVy5byRZetmYcnNemK53pGD4Gqbvzofe6EDWx9jJILXdoU1GvaosaVLlINI21AEOdeW+
         /tbztzwxDSimVQx5iPVhsbmUPg5LSwa1GV9o91STCLvikMcGw/724FSg5NjYWixbw7G9
         LUEIQYhP0ii47JuG4FC6sdTs8GTpP2U9wxBIx5TbURG1Ri31fq2kpsaoSQPm/uT6T77R
         qlmC3HAxYgp6ergpYESoUYUE5TbhXyJfn9YkaomB9sb3LTycJeGoX6M/QjIoeL0nf1x6
         +fQg==
X-Forwarded-Encrypted: i=1; AL+hErFPqDusm3OevHHeGr41oscPGQROC0IUGTNaOONNCgyVKyqRXtom5WHecjk6mqL5JlM7zxCKLZX+sBGvPs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdFpu29HYnR51gwd93W2Mr3UfK0iPQ/cvgL0xQNL5xqMS/evNB
	aWN52BXsUx0O4fJptEkeAtUwxdxGRwA46Dx820NH8mjOWne+0JH5eNA3FEJPzLkfxK4=
X-Gm-Gg: AZFdTZflFzO8xdDbcLSMZYGd814k5hZkdj7FA+bbxXOKH9YRpLGDvyZ68idMiWdhdXZ
	vKicRmWGzryE8es5lujq/oxSYBn3gWtwzfBhqpznJZCh7oMHP3Q1fOG6dVum5KlO+pImpHsKpOM
	Pbc37J/BK72BQqqbIq5U9k4JGgmnQf2hzOH/08HEEktrYRGbs1Qrk8CATUobOFml5fnZEuY2mzq
	UNkfpN+8ojJHQbvL9i2SF7T9EkX8/7FuDXPZV7WMyGN1WzTos4EFjzx2TDACtUYNpbEQhVuo46c
	+ARDeA34z9KPWX7jDsMH5/bVjCJ8nT8al1cwU9oloN7IADgfPWAgBVCVj8IBxVgXT/EH8aLmdjx
	9XAbvTOuhW4acdEVrIh5MrYUWXcLtsR56nVswrkWvzOqNDSeNZyXjhmc/Jvtp51EZRs/t8AElzB
	PKN9tH5Uw9mmmEEkDqTkT4GnQA1Cy/PmxxLmaq4jqsASgxU258o+oMU6EOZN+0A887D3q/UC0Le
	p+yA/vUFY/KsHJds4qTeQhtRat8TTftOtKcRucQP4iO+FqOgMl7K/cMd4mg0S7iSHD3QrRyynSZ
	4p3qnGRmQvSNM8bk0jQQC2jmkzb0jUnxtU8TksWOjzDekf/LbzKbtt/ryhGef0gsW6rt0lGZBvb
	SmDIlJH9ylLIxGZ8NlzyliLxSjRerTNhd33JTW9/aYLe8Hw4uiumki/ibMAJqGFegprS5DcI=
X-Received: by 2002:a05:600c:8284:b0:4bd:7f96:5f0d with SMTP id 5b1f17b1804b1-4bd92d3c0e5mr62198535e9.24.1797441166391;
        Wed, 16 Dec 2026 09:12:46 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1e6csm115803335e9.6.2026.12.16.09.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:12:46 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 16/16] ceph: look up split inodes before taking snap_rwsem
Date: Wed, 16 Dec 2026 18:12:24 +0100
Message-ID: <20261216171224.1546604-17-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216171224.1546604-1-max.kellermann@ionos.com>
References: <20261216171224.1546604-1-max.kellermann@ionos.com>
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

The deadlock (and the eviction) look like this on a downstream kernel,
where handle_reply() takes snap_rwsem in ceph_handle_snap_trace():

 INFO: task kworker/15:0:5852 is blocked on a mutex likely owned by task kworker/10:1:200.
 Showing all locks held in the system:
 1 lock held by khungtaskd/164:
  #0: ffffffff8fe5ee60 (rcu_read_lock){....}-{1:2}, at: debug_show_all_locks+0x2c/0xeb
 4 locks held by kworker/10:1/200:
  #0: ffff88811eae6958 ((wq_completion)ceph-msgr){....}-{0:0}, at: process_one_work+0xdd5/0x1390
  #1: ffff88810e6b7cc0 ((work_completion)(&(&con->work)->work)){....}-{0:0}, at: process_one_work+0x745/0x1390
  #2: ffff8884156bc098 (&s->s_mutex){....}-{3:3}, at: mds_dispatch+0x1c61/0x6c20
  #3: ffff888192a613d0 (&mdsc->snap_rwsem){....}-{3:3}, at: ceph_handle_snap_trace+0x93/0x6d0
 3 locks held by kworker/11:1/201:
  #0: ffff88811eae6958 ((wq_completion)ceph-msgr){....}-{0:0}, at: process_one_work+0xdd5/0x1390
  #1: ffff88810e6bfcc0 ((work_completion)(&(&con->work)->work)){....}-{0:0}, at: process_one_work+0x745/0x1390
  #2: ffff888192a613d0 (&mdsc->snap_rwsem){....}-{3:3}, at: ceph_handle_snap+0x388/0xff0
 3 locks held by kworker/15:2/4552:
  #0: ffff8881001db358 ((wq_completion)events){....}-{0:0}, at: process_one_work+0xdd5/0x1390
  #1: ffff888269857cc0 ((work_completion)(&(&mdsc->delayed_work)->work)){....}-{0:0}, at: process_one_work+0x745/0x1390
  #2: ffff8884156bc098 (&s->s_mutex){....}-{3:3}, at: delayed_work+0x37a/0x640
 3 locks held by kworker/15:0/5852:
  #0: ffff888192ac2d58 ((wq_completion)ceph-cap){....}-{0:0}, at: process_one_work+0xdd5/0x1390
  #1: ffff888310fafcc0 ((work_completion)(&s->s_cap_release_work)){....}-{0:0}, at: process_one_work+0x745/0x1390
  #2: ffff8884156bc098 (&s->s_mutex){....}-{3:3}, at: ceph_cap_release_work+0x24/0xb0
 1 lock held by stat/7173:
  #0: ffff888362e9b1d8 (&type->i_mutex_dir_key#7){....}-{3:3}, at: walk_component+0x2a5/0x500
 2 locks held by less/7760:
  #0: ffff8881d092a0a8 (&tty->ldisc_sem){....}-{0:0}, at: tty_ldisc_ref_wait+0x24/0x80
  #1: ffffc900068502f8 (&ldata->atomic_read_lock){....}-{3:3}, at: n_tty_read+0x37c/0x1230
 1 lock held by spawn/7761:
  #0: ffff888193a0f268 (&type->i_mutex_dir_key#9){....}-{3:3}, at: walk_component+0x2a5/0x500
 ceph: [85157a41-0d37-4e41-934e-bf96345b7ef6 74974529]: mds0 hung

Look up and pin the split inodes before taking snap_rwsem and drop
them after releasing it.  The realm changes are still applied in one
write-locked section; skipping I_NEW inodes instead would lose their
split update.  Inodes instantiated after the lookup are looked up
again under snap_rwsem; if one is still I_NEW, release snap_rwsem,
wait for it and retry, so it cannot be filled with the old realm after
the split.  If its instantiation failed, it is looked up again.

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
---
 fs/ceph/snap.c | 83 ++++++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 71 insertions(+), 12 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index d1fcc06284ac..5187e9646f4c 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1045,6 +1045,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos = NULL, *split_realms = NULL;
+	struct inode **inodes = NULL;
 	u32 i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
@@ -1084,11 +1085,35 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	if (trace_len != e - p)
 		goto bad_lists;
 
+	if (op == CEPH_SNAP_OP_SPLIT) {
+		/* the realm info is peeked at below */
+		ceph_decode_need(&p, e, sizeof(struct ceph_mds_snap_realm),
+				 bad_lists);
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
@@ -1096,12 +1121,49 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 		 * (with caps) and child realms that belong to the new
 		 * child.
 		 */
-		ceph_decode_need(&p, e, sizeof(*ri), bad_lists);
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
+			if (inodes[i])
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
@@ -1115,11 +1177,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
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
@@ -1148,13 +1206,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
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
@@ -1188,10 +1242,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	__cleanup_empty_realms(mdsc);
 
 	up_write(&mdsc->snap_rwsem);
+	locked_rwsem = 0;
 
 	flush_snaps(mdsc);
-	ceph_dec_mds_stopping_blocker(mdsc);
-	return;
+	goto out;
 
 bad_lists:
 	fence_client(mdsc, -EIO);
@@ -1202,6 +1256,11 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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

