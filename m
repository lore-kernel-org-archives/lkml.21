Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796845511;
	b=aVf/Om+fLlh1Wmypz2ozG2MS0jo3b7T8fdLDRFWNxehNmxY2nP+0bz6nNxqcu1oJQhPU
	 gm0EfNdA2AbyFAkKervg3i3/FnYhAxQg9fycc6BIYYYerD47VguHHQ++aHWjvH+5RKO2z
	 owN6Pd1DehK62JdH2jNjEQ3cGq3PQEMap9/Ef9ya7XWqiewyYfzgV228N5/MZHq9qh4v0
	 uRnVilGLUHJsIlWqCauC6EOGk7Fqa3cTRsBjz0YG+lj6e65CoIY+w5O/NmMExGweXcnTC
	 un6w+Nxs792iy7OaQRd58BC2ZZsMbxqxDyo1aeZP+8jD7XBjMHHlVvv1NtmX6dMR9Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796845511;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PiH2+0/RX2q4cL+9sTVLHkogGGHJZB97FNEgLihds0Y=;
	b=06NW7uopAbb7XpTm+968yFULNYK53cfV26n+f+BqDgFkbEQR1V9WT6Z4+l2EMhL1wF8s
	 eSnbpqHeg4S0thFIc9lE88+/PYzGKU2fth94tjwdUP0pTTW4N9QsPcK6l+UccqgYXfTRl
	 yDed9wCdJt5k26S/NKccqCZu9qVfpq7Jupeq/lZsK2YxCUYZRdFo/Fpk7E8yZm6lpVMBM
	 tvzS4oRTXzz5FBe6k0uiq7WOLS8T5YUZoktaWGnI6KqHVCHg2vGBErre0uIsOPXUqboQo
	 U5jvfvExHi3CbDPZaa+LYkmUpSRgh291euT2gE4DwMXxr3NvJ7on/ePc2uG6tGN2u1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Q9gggb9R;
	arc=none smtp.remote-ip=109.224.244.26
Received: from mail-24426.protonmail.ch (mail-24426.protonmail.ch [109.224.244.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D505606A325
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D505606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Q9gggb9R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796845505; x=1797104705;
	bh=PiH2+0/RX2q4cL+9sTVLHkogGGHJZB97FNEgLihds0Y=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Q9gggb9RO0YwNxMHKwRPOO5oSurcHrrpgAYXl9+YIkxeLz6cUXslAvPeLfx1uZxZy
	 gR/ZAfMKaaLzpPKt6A+Povj5DQ/zOuPElNJU/JDhegsBFugoS9dH88FHzSQlJ66WmP
	 F6Z4spv6j0ZF3gxVNN7QMymgkxMdOu8sdPlHfanTG8f1ES84oPSaMWGs9rgzoVQ8mX
	 0UBNVVmuS4qFOfkfhlDFYb9nyHenRI+/LrBlSBbF6QA7nHh3orbm5Bgo2tnALGEnpP
	 HlmLOA7FRj9Pk8jvyuqKurAwWE/8BMZQ9ypqkXy8PRP7ShQEMeKQklCbCFvjdzGeZW
	 A5zsjDWEhROyw==
Date: Wed, 09 Dec 2026 19:45:01 +0000
To: "jaegeuk@kernel.org" <jaegeuk@kernel.org>
From: contectforbusiness@proton.me
Cc: "chao@kernel.org" <chao@kernel.org>, "linux-f2fs-devel@lists.sourceforge.net" <linux-f2fs-devel@lists.sourceforge.net>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] f2fs: don't BUG on dirty inode in f2fs_post_evict_inode()
Message-ID: <Z7_HtD9O-0A4QEzke0nlG-yJv_wWjU1d-GGMTgyPnC7VacVAh7QhcHQWyvNZB60LhKYoGaVnEV6aMNd3AP3ABmA2p_uAf2WNhfE1GdQ42rU=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: d2dcb03883b348bfd009b004cbb789b2a3dd0153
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

f2fs_post_evict_inode() calls f2fs_bug_on() on FI_DIRTY_INODE ateviction ti=
me. With CONFIG_F2FS_CHECK_FS=3Dy that BUGs the kernel
(fs/f2fs/f2fs.h:33-34), under the existing !f2fs_cp_error() /
!SBI_CP_DISABLED guard. With CHECK_FS=3Dn the same macro is only
WARN_ON() plus SBI_NEED_FSCK (fs/f2fs/f2fs.h:36-40), i.e. a
tolerated warn and fsck flag, and no SBI_IS_DIRTY.

One inferred route to this state: f2fs_update_inode_cache() is
void and silently returns when its internal node lookup fails
with -ENOENT (fs/f2fs/inode.c:766-767; fs/f2fs/node.c:1504-1508
returns -ENOENT for NULL_ADDR/NEW_ADDR). f2fs_write_inode() then
returns 0 (fs/f2fs/inode.c:810-813), reporting success even
though FI_DIRTY_INODE remains set, and the f2fs_inode_dirtied()
short-circuit suppresses VFS re-dirtying from there on. Syzbot
shows this crash via umount (generic_shutdown_super) on the bug
page, and the latest crash on 2026-12-09 on master a881f0a8 via
kswapd prune; the callers are proven, the exact mechanism for a
given crash is inferred.

Keep the guard: dirty-at-evict is expected when checkpointing
has stopped. Under cp_error, f2fs_write_inode() returns -EIO
without clearing FI_DIRTY_INODE (fs/f2fs/inode.c:798-799); with
SBI_CP_DISABLED and no space it returns -ENOSPC after
re-dirtying (fs/f2fs/inode.c:801-804). Warn and set the fsck
flags only under the same condition that previously BUGged,
matching the CHECK_FS=3Dn tolerance under the guard (warn +
SBI_NEED_FSCK), now also setting SBI_IS_DIRTY for persistence,
and stay silent in the excluded states as today.

Set SBI_IS_DIRTY together with SBI_NEED_FSCK (precedents:
fs/f2fs/file.c:2579-2581 sets both; fs/f2fs/checkpoint.c:1919
re-dirties the superblock the same way). SBI_NEED_FSCK alone is
in-memory only; SBI_IS_DIRTY, the superblock-dirty state, makes
f2fs_put_super() run a checkpoint, so update_ckpt_flags() copies
CP_FSCK_FLAG to disk. On read-only mounts the warn still fires,
but no checkpoint can persist NEED_FSCK (-EROFS), so there it
remains in-memory only.

Use plain f2fs_warn(), as both delete-path precedents do: the
restored guard bounds this to anomalous cp-ok evictions, and
plain warn avoids the single global f2fs ratelimit bucket shared
with footer warns, which could suppress the only signal. Leave
f2fs_inode_synced() below unchanged: it unlinks the inode from
DIRTY_META and clears FI_DIRTY_INODE; it does not sync anything.
Do not change the producers: the silent -ENOENT above remains a
follow-up, and a crash before evict already lost this signal
today, so there is no regression. Leave the adjacent
get_dirty_pages() BUG in f2fs_pre_evict_inode()
(fs/f2fs/inode.c:877) untouched: it is a different invariant,
checked after truncate_inode_pages_final(). This patch carries
no Fixes tag: syzbot's cause-bisect points at acff9409dd40
(lazytime revert), but that racy AI bisect is unproven
attribution and re-exposed rather than introduced the state, so
it is not cited as established.

Testing: syzbot still crashes this on current master (latest
2026-12-09, a881f0a8). Locally: git apply --check clean against
36727e33dc6a; checkpatch --strict 0 errors (1 justified Fixes
heuristic warning); QEMU harness in
https://github.com/thisisforlearn/kproof builds the pinned
kernel with F2FS_CHECK_FS + fault injection and boots the
syzbot image with injection armed.

Reported-by: syzbot+5c81eb8c0a380fa578b5@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3D5c81eb8c0a380fa578b5
Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
---
=C2=A0fs/f2fs/inode.c | 10 ++++++++--
=C2=A01 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/f2fs/inode.c b/fs/f2fs/inode.c
index 9164a2b..00b0e15 100644
--- a/fs/f2fs/inode.c
+++ b/fs/f2fs/inode.c
@@ -984,8 +984,14 @@ static void f2fs_post_evict_inode(struct inode *inode)
=C2=A0 atomic_read(&fi->i_compr_blocks));

=C2=A0 if (likely(!f2fs_cp_error(sbi) &&
- !is_sbi_flag_set(sbi, SBI_CP_DISABLED)))
- f2fs_bug_on(sbi, is_inode_flag_set(inode, FI_DIRTY_INODE));
+ !is_sbi_flag_set(sbi, SBI_CP_DISABLED)) &&
+ is_inode_flag_set(inode, FI_DIRTY_INODE)) {
+ f2fs_warn(sbi,
+ =C2=A0"%s: inode is dirty, ino:%llu", __func__,
+ =C2=A0inode->i_ino);
+ set_sbi_flag(sbi, SBI_NEED_FSCK);
+ set_sbi_flag(sbi, SBI_IS_DIRTY);
+ }

=C2=A0 /*
=C2=A0 * anyway, it needs to remove the inode from sbi->inode_list[DIRTY_ME=
TA]
