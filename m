Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002374;
	b=HIE8p67KYebCN9QUm0KerfQydBQppnTip2nGlasIHWhrwRbelxp6qdJADvrA+b4NLNbI
	 DjvJQcqks7g75iq94yNKIzVdXhyJ/eo7wxHXBY+Fix+hIu3u10OcQmF78H9sMDwSmuG+4
	 Kcpr78DgWWmM1SrK1Pl0K2GUQnGNoAHq0avlOeaPMh1CfKRpbLnWqcC8UtwcdN0X26Fe1
	 RXRGFQUjlORH1VSLyjStOD4vPY+nXGxWa9n3o52B4AeFua9lXngSMz1vogBgydajtNWtS
	 kznPbPL1Dg6l8RbbbVtnr4el7MVf0LC7AAM5ss4zDD4M8JdNFNK0BGPUQIt4G/LhGiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002374;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UkNDITDvcDlsDkRK5uAwE18drUqTwxpUi5WaoV3VzqQ=;
	b=oU+yIjKALbcvzU8UvHiajQStuKSWN0WBgjxq/3kpkCEMV5aVD2fD5vJzhUM57kRL08PV
	 M+CJbhyaBX3zSla8aEFzbvuOEWG5toj8K2S03wl178ihsQwYi8f6daTAXWU1bERhEOQN7
	 awK7p/fcE3wv/eDhUBfUniGZecHYpOVHjn9OrKriXYH2rdtFeZVR2L8FrSXh2YyOxjPUi
	 ClxszG31LbpgXJL9Nb7253u4hci6SDW3D2Db2Dgo7JFvrWsPwJ6LVmDxcQ5me/Xz621pq
	 WBGtdkJrUAoabICXCupQzG9xbivnIqYtqW5KNv7tKKKVcAeypFSDF4jhMIY3neJ6d1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="R/ig7VA5";
	arc=none smtp.remote-ip=109.224.244.29
Received: from mail-24429.protonmail.ch (mail-24429.protonmail.ch [109.224.244.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA17606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA17606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=R/ig7VA5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797002361; x=1797261561;
	bh=UkNDITDvcDlsDkRK5uAwE18drUqTwxpUi5WaoV3VzqQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=R/ig7VA5/4AIXkATbSMKIWL7VS4/R2t4dc0il0QL+lh7YYRaOMnVGCuuVvzTl7tyC
	 KGsglNWRtbP22U+BxkDNf23hwUfRO/BNbLPsUqN7cBiV+Rqb2wBSxCktV2NwMDRmaC
	 ji77hq8cEM51fylIFU0IvFJE1q70kQvzA7tYPrzWsMzAoBilTeNQkellRCyHUUKKuQ
	 +n/7MT0ypRmx0RE8wuYI6YGpFWcXAu9tpAx/GxdzXGMQnC5Q6pYQ5eww8uh75P++cB
	 yDOVI9UHyOOEe25ymVn73X2MyLdpOTsNr/YRgnfPYusiePcU3pNQEc9+kRFx0cULfl
	 oU2nySS3WAAUQ==
Date: Fri, 11 Dec 2026 15:19:15 +0000
To: "agruenba@redhat.com" <agruenba@redhat.com>
From: contectforbusiness@proton.me
Cc: "gfs2@lists.linux.dev" <gfs2@lists.linux.dev>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] gfs2: validate lf_depth against inode depth in get_leaf()
Message-ID: <dDIXfrdZh-y7n5R7OFObc94Q4BgjSbQsAM4sU1NE7TrnVDTgwqPwfBnlrHhzB5BbzuPp1jG1f3SAsXizIY7hPTrvXiEjho5Vils6q_BXO6U=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 101e3296d635a40bc9fb1ddaf806cdcbbcf430f1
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

    i_depth is validated when the dinode is loaded
    (fs/gfs2/glops.c:453-463: gfs2_consist_inode() + -EIO for
    di_depth out of range), but lf_depth read from a leaf block on
    disk is never compared against it.
   =20
    With a crafted or corrupted leaf carrying lf_depth > i_depth,
    BIT(dip->i_depth - lf_depth) underflows to a huge shift count.
    The shift is undefined behavior, and on x86-64 the masked count
    truncates to len =3D=3D 0 in the u32 destination, so dir_e_read()
    never advances its hash index and readdir spins in-kernel.
    gfs2_dir_exhash_dealloc() likewise never advances and repeatedly
    processes the same leaf. dir_split_leaf() performs the same
    shift, and its !half_len guard runs only after that shift and
    after new_leaf() has allocated a block; a larger depth delta can
    mask to a non-zero wrong len and bypass the guard entirely.
   =20
    Validate lf_depth centrally in get_leaf(), which already takes
    the dinode (dip) and through which every lf_depth reader obtains
    its leaf buffer: dir_e_read() via gfs2_dir_read_leaf(),
    gfs2_dir_exhash_dealloc(), and dir_split_leaf() (get_leaf() at
    fs/gfs2/dir.c:1030, before its BIT() use). Reject
    lf_depth > i_depth with gfs2_consist_inode() and -EIO, following
    the di_depth validation in gfs2_get_inode() and the existing
    depth-inconsistency handling in dir_split_leaf()
    (fs/gfs2/dir.c:1053-1056).
   =20
    Legitimate images are unaffected: kernel-written leaves always
    satisfy lf_depth <=3D i_depth (dir_make_exhash() starts at depth
    0, dir_split_leaf() returns "can't split" when lf_depth =3D=3D
    i_depth, and chained leaves inherit the head leaf's depth), and
    lf_depth =3D=3D i_depth remains allowed. No Fixes tag is included:
    no introducing commit is proven.
   =20
    Testing: reproduced in QEMU (GitHub Actions run
    https://github.com/thisisforlearn/kproof/actions/runs/48776777043):
    guest-created exhash directory with one leaf byte patched to
    lf_depth=3D9 (i_depth+1), mounted read-only -- the unpatched
    kernel reports a UBSAN shift-out-of-bounds at dir.c:1569 in
    dir_e_read() and readdir spins; with this patch the lookup
    fails fast with -EIO and no UBSAN report. checkpatch --strict:
    0 errors. Harness: https://github.com/thisisforlearn/kproof
   =20
    Reported-by: Guikun Yang <yangguikun19@qq.com>
    Link: https://lore.kernel.org/all/tencent_B367A2067C2EA3845289BED747449=
C264D09@qq.com/
    Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
    ---
    =C2=A0fs/gfs2/dir.c | 7 +++++++
    =C2=A01 file changed, 7 insertions(+)
   =20
    diff --git a/fs/gfs2/dir.c b/fs/gfs2/dir.c
    index 52248d7..2375aab 100644
    --- a/fs/gfs2/dir.c
    +++ b/fs/gfs2/dir.c
    @@ -768,12 +768,19 @@ static int get_leaf(struct gfs2_inode *dip, u64 l=
eaf_no,
    =C2=A0=09struct inode *inode =3D &dip->i_inode;
    =C2=A0=09struct gfs2_glock *gl =3D gfs2_inode_glock(inode);
    =C2=A0=09struct gfs2_sbd *sdp =3D GFS2_SB(inode);
    +=09struct gfs2_leaf *leaf;
    =C2=A0=09int error;
    =C2=A0
    =C2=A0=09error =3D gfs2_meta_read(gl, leaf_no, DIO_WAIT, 0, bhp);
    =C2=A0=09if (!error && gfs2_metatype_check(sdp, *bhp, GFS2_METATYPE_LF)=
) {
    =C2=A0=09=09/* pr_info("block num=3D%llu\n", leaf_no); */
    =C2=A0=09=09error =3D -EIO;
    +=09} else if (!error) {
    +=09=09leaf =3D (struct gfs2_leaf *)(*bhp)->b_data;
    +=09=09if (be16_to_cpu(leaf->lf_depth) > dip->i_depth) {
    +=09=09=09gfs2_consist_inode(dip);
    +=09=09=09error =3D -EIO;
    +=09=09}
    =C2=A0=09}
    =C2=A0
    =C2=A0=09return error;
