Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002486;
	b=lWbcVOxgJDti/bL87iSKdz42ilGf3+LEIaJpNBwgRQzrMqmnjNDkn9IAq9wGi1IaYBNN
	 weazxSSPxUIAgnzcWfbDFw0KCWTUOq26QfpgnLrs0+zgFLhkjLcJNfl/utrO1RHRkn16+
	 4IDU7hHTa7/M2DXEZ2oC/C/tRb/nt8vUTlVzPhqV3lQRJpMFs9xSyk8oCupp3LqoxXbYq
	 xlM5IIM0+/DBU5nbDCKWbry7lUlPs3hSzWU94YgW4RYzQJ4m7YyKcjqt7OCcqLZW6MJmJ
	 cmjEXo5pPLdfluMtDgmEyvpZgSKSe7ud8dziYbawoZAJqXUj5RYSqMoScir/IPGOw7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002486;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yc9pntbEzUHuUtY7IUjySVjJfiL3v1g3p9nv9TEs+cs=;
	b=2UtrMxgCXJvTd2I2DZ4VwoAidu/fMJEilfkb/sA/NLmMCh9rNnpOTiNEk40HCNMEIvAs
	 6FvP1wxpSpP+BmbntcFejnPrvH59J7/oq7TXPCMfdmdmlASkBcTHDXUwHF8md2JfCYEQr
	 FO8jZ+MTcEUAn0ZGIRJbboixCxYN/y3WAN5NzcUsyOqZVvWVZ9QSifMNJBxhfb1c36rNk
	 aei4Uh62U/UNFNPsCV5PilT2tePMIJdGB+wJn8Cv5NAPsAo/AlHH/zm3TSpEkzQqactOp
	 44DhDZdobGf/bcspvxuxETKO8Tbl+Yio+pzcj03PXSzNBqqgvVecrjjBytDhHH3jT5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=zdjf5bls2baoberw3sp5tzqrpe.protonmail2 header.b=B2xNOoG9;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D2FD606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D2FD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=zdjf5bls2baoberw3sp5tzqrpe.protonmail2 header.b=B2xNOoG9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=zdjf5bls2baoberw3sp5tzqrpe.protonmail2; t=1797002474;
	x=1797261674; bh=Yc9pntbEzUHuUtY7IUjySVjJfiL3v1g3p9nv9TEs+cs=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=B2xNOoG92nDwuJTXNVYoXvd81ak0SG8iEQA+2D1vvTun18hQcy2stLvXd3dvbiHaw
	 mumXnka+AnQp2eOlwGMYwG/jcRGVKz4VlR7U41+KxzSDyuffJmCDW9O706/Kn4t2p7
	 dU0056Lh/3TiPvr6CRaE0RoNxWnfzGDn3tuVysGRd8dHx5QhCh3dkubY0lrlXuggvA
	 4QYNtbREJdSEvi8UyB+GkBgO7fMpDCAX5LIML2Z+KZ9wDcqBTYAiIF0HC0F0nviXb+
	 D3f9/wC3CQkuKTPi9lYHALVtK76o9n4r6L2uZc/I36D/TlZPwRn46c6Sah0i0tu/s2
	 Zpq9B0W0BRuDw==
Date: Fri, 11 Dec 2026 15:21:09 +0000
To: "dwmw2@infradead.org" <dwmw2@infradead.org>
From: contectforbusiness@proton.me
Cc: "richard@nod.at" <richard@nod.at>, "linux-mtd@lists.infradead.org" <linux-mtd@lists.infradead.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] jffs2: handle INO_STATE_CLEARING in jffs2_do_read_inode
Message-ID: <I7H0xcKSNpM_kis-TYCDzlbn6kFRFlJVMiob7R8KvykKKhh8384YzhYeztOrrnvQ88xHY0sFAiIIqtkEKTWTC6zqC4vhMA4-ts_g8PWMgHA=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 51c18e38c941cf8b1dd3c7b91bcd9bbf92ffaf8e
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

    jffs2_do_read_inode() switches on the inocache state under
    inocache_lock, but has no INO_STATE_CLEARING case, so a concurrent
    reader racing jffs2_do_clear_inode() falls into the default BUG().
   =20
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
   =20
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
   =20
    Mirror the same handling in the two jffs2_garbage_collect_pass()
    switches, which also lack a CLEARING case: the CRC-check phase
    BUG()s in its default, and the main phase falls through to
    jffs2_gc_fetch_inode() -> jffs2_iget(). =C2=A0Group CLEARING with
    READING there, dropping alloc_sem before sleeping exactly as the
    READING case already does, and return without making progress;
    the next GC pass re-evaluates the inode in its settled state.
    Neither switch dereferences the inocache after the sleep.
   =20
    Testing: reproduced in QEMU (GitHub Actions run
    https://github.com/thisisforlearn/kproof/actions/runs/48776777043,
    4 vCPUs): the syzbot C reproducer BUGs at
    kernel BUG at fs/jffs2/readinode.c:1365 in
    jffs2_do_read_inode on the unpatched kernel; with this patch
    repeated reproducer iterations complete with no BUG.
    checkpatch --strict: 0 errors. Harness:
    https://github.com/thisisforlearn/kproof
   =20
    Reported-by: syzbot+40179a6b1f86287d2848@syzkaller.appspotmail.com
    Closes: https://syzkaller.appspot.com/bug?extid=3D40179a6b1f86287d2848
    Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
    ---
    =C2=A02 files changed, 4 insertions(+), 1 deletions(-)
   =20
    =C2=A0fs/jffs2/gc.c =C2=A0 =C2=A0 =C2=A0 =C2=A0| =C2=A0 2 ++
    =C2=A0fs/jffs2/readinode.c | =C2=A0 3 ++-
   =20
    diff --git a/fs/jffs2/gc.c b/fs/jffs2/gc.c
    index 1b833bb..3fa07ba 100644
    --- a/fs/jffs2/gc.c
    +++ b/fs/jffs2/gc.c
    @@ -209,6 +209,7 @@ int jffs2_garbage_collect_pass(struct jffs2_sb_info=
 *c)
    =C2=A0=09=09=09BUG();
    =C2=A0
    =C2=A0=09=09case INO_STATE_READING:
    +=09=09case INO_STATE_CLEARING:
    =C2=A0=09=09=09/* We need to wait for it to finish, lest we move on
    =C2=A0=09=09=09 =C2=A0 and trigger the BUG() above while we haven't yet
    =C2=A0=09=09=09 =C2=A0 finished checking all its nodes */
    @@ -395,6 +396,7 @@ int jffs2_garbage_collect_pass(struct jffs2_sb_info=
 *c)
    =C2=A0=09=09BUG();
    =C2=A0
    =C2=A0=09case INO_STATE_READING:
    +=09case INO_STATE_CLEARING:
    =C2=A0=09=09/* Someone's currently trying to read it. We must wait for
    =C2=A0=09=09 =C2=A0 them to finish and then go through the full iget() =
route
    =C2=A0=09=09 =C2=A0 to do the GC. However, sometimes read_inode() needs=
 to get
    diff --git a/fs/jffs2/readinode.c b/fs/jffs2/readinode.c
    index 1caabff..70df024 100644
    --- a/fs/jffs2/readinode.c
    +++ b/fs/jffs2/readinode.c
    @@ -1344,7 +1344,8 @@ int jffs2_do_read_inode(struct jffs2_sb_info *c, =
struct jffs2_inode_info *f,
    =C2=A0
    =C2=A0=09=09case INO_STATE_CHECKING:
    =C2=A0=09=09case INO_STATE_GC:
    -=09=09=09/* If it's in either of these states, we need
    +=09=09case INO_STATE_CLEARING:
    +=09=09=09/* If it's in any of these states, we need
    =C2=A0=09=09=09 =C2=A0 to wait for whoever's got it to finish and
    =C2=A0=09=09=09 =C2=A0 put it back. */
    =C2=A0=09=09=09dbg_readinode("waiting for ino #%u in state %d\n", ino, =
f->inocache->state);
