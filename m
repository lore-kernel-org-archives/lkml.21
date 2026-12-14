Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255337;
	b=yQbH82mTddj/Ple/RWWPkDfpZOqDPTAhZ8DREML/EAJ0E3sZ9RYf1IIRAXLJpgUXwAnz
	 wW+DUwQN8jV99ode/9LwXwUeQs9jMEldEzp5pEr9p5yIXY1UIt0+r/qAlUTj0vs0/Kvjw
	 DqcIIdT+6/zFu7TYwLC88hlF+AMvhL3ZT/ofEkWusGYr3qBg9441GDWjbnOG5KxonpL6f
	 X9tRIARmIpf5BwyxNF91G0V7q2S14RepyPfPublXO75piOQunLVVN1qcJBRg7BJEdaWNe
	 C7mh9f+J6QT+9fKm8ViU7lDz3Z+zbMwiQGHmpW6Pa2LNip0DMAtLfYsjQrZF5U9PmZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255337;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7EnuzH5KA+UE8JqB39a3ZQsE0npCzLjElLIEEhx9izw=;
	b=bCn0pBCzQbi7lvw1t4JLjN73GRHiFke2YBdw2uuJ+XV6oyUttPNKUJi4C7u65aNNzmdG
	 bFlgBA6kZVBJlxpv22iHCAA4cy/EIHONsp9308r77UQdBH/+9j82NBDAxaZ7FG+4Ky+6S
	 oVk3Q4FyrM/fY32OGuXE7qVel5SZMcv45+bKSOUMjM0aJKbGB83tInSGOlovDLznnPztu
	 VC7hwRVnkAvf8NMpm10r2IqCUdSNT+F7vkVA3zyXMcFTQWlbUa/CpcbzEjvZFtUFbllfa
	 Q9Ktd0zt+8j111oB/fFhtKeaG0G4zJnamX3JhPEaULEicEI36IxXrs9R0u7Eq6BNcYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=v2hbkflscfbhrptxbdtkplzpra.protonmail2 header.b=Q92p8DoB;
	arc=none smtp.remote-ip=79.135.106.102
Received: from mail-106102.protonmail.ch (mail-106102.protonmail.ch [79.135.106.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82480606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82480606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=v2hbkflscfbhrptxbdtkplzpra.protonmail2 header.b=Q92p8DoB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=v2hbkflscfbhrptxbdtkplzpra.protonmail2; t=1797255330;
	x=1797514530; bh=7EnuzH5KA+UE8JqB39a3ZQsE0npCzLjElLIEEhx9izw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Q92p8DoBwlkaPIFt5ijQlf8qPpq9/AzhYfT1McNqwYGDV8BN4wAzZQqxKz8K2uQ4Y
	 85sCmMDbjbz5ykR0X44hwsANjv2PvXs7+7WRdYG4Y8DyP04kKVtPbgZeIkCFaJKVmj
	 uwMQRiQURmWAEkVhAvtTCj9kdiTLw44xxk2tUl4dYsNkAJoRf23a61xwTKg1Q2/K3b
	 NvouSTimwmTZUVVheLJyjR8DtuJ3peA5n9BLSyJhXgnScy0r0/S17tnmAZkmWTQt90
	 7VFft9VHYFZNwafqgfT/DjmO3GbRYh7GAjtOZ63ZRzyIQIv+w+NRLTdF4FiXFNKn0n
	 5rUbLpCOHdHGg==
Date: Mon, 14 Dec 2026 13:35:20 +0000
To: "dwmw2@infradead.org" <dwmw2@infradead.org>
From: contectforbusiness@proton.me
Cc: "richard@nod.at" <richard@nod.at>, "linux-mtd@lists.infradead.org" <linux-mtd@lists.infradead.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] jffs2: handle INO_STATE_CLEARING in jffs2_do_read_inode
Message-ID: <_69nITVsyRBqXuP8ZkjaSuOokoQZdP-05KpD-hGDMNRl5bBzJYr4ss0VxagpS07ewXLlXNo30XN_385czbdf-xxqF16j3BOlJwDm2s3wmXc=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 12da30028bd38dcdf7bead8625fb22412c65b4f9
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

jffs2_do_read_inode() switches on the inocache state underinocache_lock, bu=
t has no INO_STATE_CLEARING case, so a concurrent
reader racing jffs2_do_clear_inode() falls into the default BUG().

CLEARING is normally unreachable for a second reader: evict()
calls evict_inode() while the dying inode is still hashed with
I_FREEING, so iget_locked() waits in __wait_on_freeing_inode().
It becomes reachable via iget_failed(): make_bad_inode() unhashes
the inode before iput() drives eviction, bypassing that wait. =C2=A0A
failed first read (e.g. a symlink with csize > JFFS2_MAX_NAME_LEN
leaving the state at READING) followed by eviction therefore
exposes CLEARING to a concurrent iget, e.g. via open_by_handle_at()
or via jffs2_gc_fetch_inode() from the GC thread. =C2=A0Syzbot hits
the BUG() at readinode.c:1365 in both stacks.

Treat CLEARING like CHECKING/GC in jffs2_do_read_inode(): sleep on
inocache_wq via sleep_on_spinunlock() and retry. =C2=A0This is safe
because jffs2_do_clear_inode() always leaves CLEARING via
jffs2_set_inocache_state(..., INO_STATE_CHECKEDABSENT), which sets
the state under inocache_lock and wakes inocache_wq, so the sleep
cannot be lost or last forever, and the sleeper releases
inocache_lock while waiting so the clearer can finish. =C2=A0The retry
then either claims the inocache from CHECKEDABSENT and reads the
inode afresh, or finds it gone and fails cleanly with -ENOENT.
The waiter holds only its own new inode; it never dereferences
the dying inode, and jffs2_del_ino_cache() already refuses to
free an inocache in READING or CLEARING state.

Mirror the same handling in the two jffs2_garbage_collect_pass()
switches, which also lack a CLEARING case: the CRC-check phase
BUG()s in its default, and the main phase falls through to
jffs2_gc_fetch_inode() -> jffs2_iget(). =C2=A0Group CLEARING with
READING there, dropping alloc_sem before sleeping exactly as the
READING case already does, and return without making progress;
the next GC pass re-evaluates the inode in its settled state.
Neither switch dereferences the inocache after the sleep.

Testing: reproduced in QEMU (GitHub Actions run
https://github.com/thisisforlearn/kproof/actions/runs/48776777043,
4 vCPUs): the syzbot C reproducer BUGs at
kernel BUG at fs/jffs2/readinode.c:1365 in
jffs2_do_read_inode on the unpatched kernel; with this patch
repeated reproducer iterations complete with no BUG.
checkpatch --strict: 0 errors. Harness:
https://github.com/thisisforlearn/kproof

Reported-by: syzbot+40179a6b1f86287d2848@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3D40179a6b1f86287d2848
Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
---
=C2=A02 files changed, 4 insertions(+), 1 deletions(-)

=C2=A0fs/jffs2/gc.c =C2=A0 =C2=A0 =C2=A0 =C2=A0| =C2=A0 2 ++
=C2=A0fs/jffs2/readinode.c | =C2=A0 3 ++-

diff --git a/fs/jffs2/gc.c b/fs/jffs2/gc.c
index 1b833bb..3fa07ba 100644
--- a/fs/jffs2/gc.c
+++ b/fs/jffs2/gc.c
@@ -209,6 +209,7 @@ int jffs2_garbage_collect_pass(struct jffs2_sb_info *c)
=C2=A0 BUG();

=C2=A0 case INO_STATE_READING:
+ case INO_STATE_CLEARING:
=C2=A0 /* We need to wait for it to finish, lest we move on
=C2=A0 =C2=A0 and trigger the BUG() above while we haven't yet
=C2=A0 =C2=A0 finished checking all its nodes */
@@ -395,6 +396,7 @@ int jffs2_garbage_collect_pass(struct jffs2_sb_info *c)
=C2=A0 BUG();

=C2=A0 case INO_STATE_READING:
+ case INO_STATE_CLEARING:
=C2=A0 /* Someone's currently trying to read it. We must wait for
=C2=A0 =C2=A0 them to finish and then go through the full iget() route
=C2=A0 =C2=A0 to do the GC. However, sometimes read_inode() needs to get
diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
index 1caabff..70df024 100644
--- a/fs/jffs2/readinode.c
+++ b/fs/jffs2/readinode.c
@@ -1344,7 +1344,8 @@ int jffs2_do_read_inode(struct jffs2_sb_info *c, stru=
ct jffs2_inode_info *f,

=C2=A0 case INO_STATE_CHECKING:
=C2=A0 case INO_STATE_GC:
- /* If it's in either of these states, we need
+ case INO_STATE_CLEARING:
+ /* If it's in any of these states, we need
=C2=A0 =C2=A0 to wait for whoever's got it to finish and
=C2=A0 =C2=A0 put it back. */
=C2=A0 dbg_readinode("waiting for ino #%u in state %d\n", ino, f->inocache-=
>state);
