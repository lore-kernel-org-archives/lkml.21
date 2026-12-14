Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246371;
	b=nFSBRL3IuewLCIKHLMT1RvBO4LSwneCMxXoogTyFbTcQFwgovB8hzH9JYWQIHOsczNGZ
	 AyZVRlQiM0dB1XXWxBK4zxs4sTGkkQgjBKHBjhHf3kXZXa7p4nlHQNxqrauGbJjjYRB9i
	 EpvQG27ifqAVC3m/jQiOlJTPCapFr94dDgEV10Os/9xqlOjYXQ/Ie3BftprlHbeTtrchh
	 RZyb+R0C1SA9YJX5tb51rSzmWnYeC5rzVyMXidG0R62oButMhAYSSotTW9QghTnWqVnVy
	 ZUVIooiC9QzWzhIxM9UF3CrxbjJDnRkGaI9Y5cm+5UMiq4Am6QQMCe9MXkzWqPCXPTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2SVfyeKv/ifVBhfBQZgvH+i9wPPMTaMSwSYv5zTGTjA=;
	b=oE0QKgpi42MPkwKO6qDm4qPFJYNtz4ZLt/CSorDyuPxoWUQOgMlkTmoRR7BAUlJk7hgm
	 jp2Gla+lP7nygIHL3ltO7wNXuFywch7AvJ29o3zlW1EXTtRIXFuUcuqJbPALmHn6VLVO5
	 vnBmdB3tTTWvWnnTnRRRPK80SI8MK0gR8y7uoz1vkXE8PxS+QErMxtlHTJKKUMz81oIaU
	 p0GVw5Zs5YqRVawBPKSf4Q8B0Ia+pPPdv7lrq1oQMMV+bQmg4+IFmj6SbGC88BcGfCl+4
	 F7U65DLp/efai31k48Y/acwhgXioLZL1uTwO49lWN4v131P0TT0Z8osY6eT5A8vrB2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Yng7oGml;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F18606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20F18606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Yng7oGml
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so25973645e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797246369; x=1797851169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2SVfyeKv/ifVBhfBQZgvH+i9wPPMTaMSwSYv5zTGTjA=;
        b=Yng7oGmlVYPMipT9FCPC1mIlbSngyymDrIyAzaAaRMb5TAJ0lpcDAAkrEdbZSUIqlV
         DA32Ce/mr59Ypm75E9XCWDLa1hoFA2duDuNATlML1PRZr+vet/6fq5qUx3zOG8KjuR3h
         yIP+ghRO01kGDoY7LVyb8TnfjBehoUuJp0nvBuihQJt2us6ECXFlSYeqn2x72VmFeKhg
         7GiYYNK3TtO969u+S/r32KR+TkuAMaX37jIq0ke6gUo2N/XW0PFhroqbQdgt3vCWFg4b
         JecGJ6lj9/UiAbhaO9dTm2SfvNQt8lXzbWh20JTJAxG1TWTVWPPi4ckEASddS9w8d+cy
         CiCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246369; x=1797851169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2SVfyeKv/ifVBhfBQZgvH+i9wPPMTaMSwSYv5zTGTjA=;
        b=bQ4Z78Vi1AiO8dtbMs+bbHb5zJsMXIuDQpl830P8Jg1xPSYF4KeNSg98CV6NI6gLKq
         2/kgtKOtp0Bhz4INSI59GnIxp993l+6QJDPc3Alm0+LIJAN5YgjoyJ02Rqqsv1czVb/M
         uFGHGl1sXK9FB+TyOa8hEbjOPICX7Vge2HdwMOOGSHV0Z6x/7+sbdhYXmWvLw+ulaPNH
         X+az6vrUjJqdXC9UoVmdZHKlY3j0OtKSEwIiM7/E2yCJfnPTcpVne79w6yeXqWR9j42b
         3lrjZ1i4/pf02X6R4fxMspfcdNhjWBqESLdjztP/czKJPVcbMk4nI61K5s5YxhJZVtcX
         FQ9g==
X-Forwarded-Encrypted: i=1; AL+hErEWKwnQrae1Ng4iXaOc6iZBb2qvw2fmKsWSLItq26fl3cq6fNrHdiqx+/y7sPmnwf4HZn5HjQcJBwB0F9k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zaM8recQ3vbLXDou2FMkw4ZiOy3emkKCkf303HbOqhTqMr562
	i1+/KL+zKstctdx5j+ZChz4PNwHTsEvj9IwsZARkhUJH/eCqN/PMMpT93Q1eC868KKU=
X-Gm-Gg: AZFdTZdAYkFCotWP1RBuWQOwXg3UaXgdNg8iTd9SE/M3qNll5Smr35vGjdeCyObNWxv
	9sE7Vpf/WPmSX4rYLjar5Y2oVS2CiUaVNL7yQs9Qm+9TJxH1B/668nnuSdLo2Y5M4ADXsAkfslN
	T1bitHLqyjmMXuI9cXvw4ggbkxeKgXHJuAOEfElkJZ+IxE307aRfwtIywo8EAAYcKrlR7Lpn+sh
	0eqqg0BUMd4u1PerpSTZhwcuPYOBvSQ79Hp5FAcu5UtfatiJ05gjEdvFIY4huuDuWL0p1EdBkLf
	HPtU4Pp8ZECWhziRYdFuiiJsMA6tmIhJUwCq7LMHzh1+DjejYIp6a30Tv7If7YWXgxYbRHV5RWt
	M71hKwJCNcGtq0LOcf8c88f2Hy3B3VceF4qsjnELYVYTkJMJ5snuojUIFBXcajfYnJdlAP303xD
	eLTXkWVm5GUyDeGWQ7N0SwzDs984l3eGOp2BkX3TM5I7nwv4cYwtz5wRELHE21LDQiHrL+j3tC6
	U/YtLypfeV+ycBRe6HceeBmpfMDlPz38ERrCEKFvP4gMGcLlnWCCLr5e/4nj4OboUojBZWUi9HQ
	OyPWaRAHjsHVOoE6JUo48E505nOQLvThEwIbs6+wsLvIVaBPSfv4sSkbDxH4rmqa4O0JlCEH14f
	RhcCwElTefn/SBHzAzO6XC4MwZSdK
X-Received: by 2002:a05:600c:b8d:b0:4bb:6a2d:b438 with SMTP id 5b1f17b1804b1-4bc3678689cmr114159235e9.0.1797246369475;
        Mon, 14 Dec 2026 03:06:09 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm231559385e9.15.2026.12.14.03.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:06:09 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] ceph: look up split inodes before taking snap_rwsem
Date: Mon, 14 Dec 2026 12:06:00 +0100
Message-ID: <20261214110600.3744103-3-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214110600.3744103-1-max.kellermann@ionos.com>
References: <20261214110600.3744103-1-max.kellermann@ionos.com>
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

All other MDS workers then block on snap_rwsem until the MDS evicts
the client.

The deadlock (and the eviction) look like this:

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
again under snap_rwsem without waiting for I_NEW; one that is not
filled yet has no realm and is skipped.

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
---
 fs/ceph/snap.c | 61 +++++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 48 insertions(+), 13 deletions(-)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index d8903fcb41e8..0ae4064bf0e9 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -1036,6 +1036,7 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	struct ceph_mds_snap_head *h;
 	u32 num_split_inos, num_split_realms;
 	__le64 *split_inos = NULL, *split_realms = NULL;
+	struct inode **inodes = NULL;
 	u32 i;
 	int locked_rwsem = 0;
 	bool close_sessions = false;
@@ -1071,6 +1072,24 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 			   array_size(num_split_realms, sizeof(*split_realms)),
 			   bad_lists);
 
+	if (op == CEPH_SNAP_OP_SPLIT) {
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
 	down_write(&mdsc->snap_rwsem);
 	locked_rwsem = 1;
 
@@ -1098,15 +1117,30 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
 		doutc(cl, "splitting snap_realm %llx %p\n", realm->ino, realm);
 		for (i = 0; i < num_split_inos; i++) {
-			struct ceph_vino vino = {
-				.ino = le64_to_cpu(split_inos[i]),
-				.snap = CEPH_NOSNAP,
-			};
-			struct inode *inode = ceph_find_inode(sb, vino);
+			struct inode *inode = inodes[i];
 			struct ceph_inode_info *ci;
 
-			if (!inode)
-				continue;
+			if (!inode) {
+				struct ceph_vino vino = {
+					.ino = le64_to_cpu(split_inos[i]),
+					.snap = CEPH_NOSNAP,
+				};
+				bool isnew;
+
+				/*
+				 * Instantiated after the lookup above?  Don't
+				 * wait for I_NEW; an inode that is not filled
+				 * yet has no realm and is skipped below.
+				 */
+				if (ceph_vino_is_reserved(vino))
+					continue;
+				inode = ilookup5_nowait(sb, (unsigned long)vino.ino,
+							ceph_ino_compare, &vino,
+							&isnew);
+				if (!inode)
+					continue;
+				inodes[i] = inode;
+			}
 			ci = ceph_inode(inode);
 
 			spin_lock(&ci->i_ceph_lock);
@@ -1131,13 +1165,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 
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
@@ -1169,10 +1199,10 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
 	__cleanup_empty_realms(mdsc);
 
 	up_write(&mdsc->snap_rwsem);
+	locked_rwsem = 0;
 
 	flush_snaps(mdsc);
-	ceph_dec_mds_stopping_blocker(mdsc);
-	return;
+	goto out;
 
 bad_lists:
 	fence_client(mdsc, -EIO);
@@ -1183,6 +1213,11 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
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

