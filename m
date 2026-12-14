Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266811;
	b=jz6BBT5c1fjO6o/2ZUpnFoAx/yGbY1JPqKqXKkRidwVXBETfn2gNLsdoRajfeL5YZZmu
	 kILaPiN8uJKTxK3tBSm9jZTRvwS5fyJ2qnvZYN0VNinflmbTTVjtSuxE7BVojU3NOgc29
	 iglzFzDD4aFJksdUozh8qrl1OdjePE31Q3ng2XcMunCqTCact4Fig2XcdnLmlxxJzaeN6
	 7fZyhvEncy8V7bKNcQlaVZOknPGZvLwPgKfJ2DfYnRyaI1nmhRo2R1Wob7/+0IBrhMW/z
	 PlVGK7sbxoFeGniX1PuLKk/fE6CnuJUr/5gxRbJXh2bj/iBLBjXfZvWnC3w63nRQ9dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266811;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sxmUrbPqlHBLW3OsI8gKRi4Rm3rpGqMaL+M/V4b1h24=;
	b=vlj3v/0xUdIknPvfeNcXuGM4uZZWJ0cm5kF2NYQIL46GpZSZEAK2vLj9kWUKWwkB3kif
	 sqpwcmVNIIyrf/KlemSLgvS5/yxjUyDwdS61pyC1ais03s6WzpSpW+Z23bO46g1FhJ/gT
	 V+nN2LrXXkdt2i6AsomZIIY7s7em5EeZHSLxbYZ2T91BOMdcYVjVnMcjHhsgpx0z9lqFt
	 QqD2mXIWjfpTHJHAiHPjb81UTqZ2hVC6ae1p2brjB94Pi/14JOOkJNQA8Flrnge18HoPQ
	 3Xj/vXx/nUSl+4Wr+ZexFCMJOpe+NKpZ0AGZxKRcK2LH/b4Ow/bFzio2KQXRmFZt9GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSf+fB4M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 420AB606A686;
	Mon, 14 Dec 2026 16:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XSf+fB4M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DC031F00936;
	Mon, 14 Dec 2026 16:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266810;
	bh=sxmUrbPqlHBLW3OsI8gKRi4Rm3rpGqMaL+M/V4b1h24=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XSf+fB4MTpO76V3TNTR4jUuPEfOug7560FS9towiZaHWCHJkmba7f6aqTwUKuHO2y
	 Acjygo8FJX/qY6wduqYUsytaGndUe0jfsWnTzEuw76fDMji34GIM2ftlR+3kcML4tu
	 HKxlNkm9yl8NmIPHzYeDAnezkhs4UMB0YI3gLUBtYgdiXFH0db8DP/g7OJlYVhWyZC
	 dpfR4Mf79tgp6bOtjYFOIgxovDtRGZ/60MhOGazQfIyTOKTCpv/l4WnrSNHKx8DUjp
	 CRwY+Oc8T8Ly1eo62BzvrbXyZ4nMs84vAXu05MxPIDEcmhX2G3k5EVlYSjSem91gP8
	 8NYAn2IUnbUsg==
Subject: Re: [PATCH net v6 1/4] octeontx2-af: Check NIX block lookup in
 nix_bp_enable()
From: netdev-bot+sashiko@kernel.org
To: nshettyj@marvell.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 rkudurumalla@marvell.com, sgoutham@marvell.com, rkannoth@marvell.com,
 gakula@marvell.com, sbhatta@marvell.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org
Date: Mon, 14 Dec 2026 16:46:49 +0000
Message-ID: <179726680955.3136.15057036285059091399@kernel.org>
In-Reply-To: <20261210160712.2112829-2-nshettyj@marvell.com>
References: <20261210160712.2112829-2-nshettyj@marvell.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message describes a bug that cannot be triggered in
  the tree being patched.

--

octeontx2-af: Check NIX block lookup in nix_bp_enable()

This patch replaces the unchecked rvu_get_blkaddr() call in
nix_bp_enable() with nix_get_struct_ptrs() and returns early if the
lookup fails. The commit message says this stops a negative block
address from being used for the NIX_AF_RX_CHANX_CFG register accesses.

> nix_bp_enable() uses the result of rvu_get_blkaddr() without checking
> it. If the function has no NIX LF attached, the negative error value
> ends up being used as a block address for the NIX_AF_RX_CHANX_CFG
> register accesses.

[Severity: Medium]
Is this description accurate for the tree being patched?

Before this patch, nix_bp_enable() already calls rvu_nix_get_bpid()
before it touches any register. rvu_nix_get_bpid() starts with the same
lookup this patch adds:

drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c:rvu_nix_get_bpid() {
    ...
	err = nix_get_struct_ptrs(rvu, req->hdr.pcifunc, &nix_hw, &blkaddr);
	if (err)
		return err;
    ...
}

nix_get_struct_ptrs() returns NIX_AF_ERR_AF_LF_INVALID when !pfvf->nixlf
is true or blkaddr < 0. It returns NIX_AF_ERR_INVALID_NIXBLK when nix_hw
is NULL. Both values are negative and fit in the s16 bpid.

The channel loop then rejects a negative bpid before the first
NIX_AF_RX_CHANX_CFG access:

drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c:nix_bp_enable() {
    ...
	for (chan = chan_base; chan < (chan_base + req->chan_cnt); chan++) {
		if (bpid < 0) {
			dev_warn(rvu->dev, "Fail to enable backpressure\n");
			return -EINVAL;
		}
    ...
}

Nothing between the old rvu_get_blkaddr() call and the loop uses
blkaddr. So can a negative blkaddr actually reach rvu_read64() or
rvu_write64() here?

The check in rvu_nix_get_bpid() appears to come from commit d6212d2e41a0
("octeontx2-af: Create BPIDs free pool"). Between 27150bc4286c and
d6212d2e41a0, the unchecked access appears to have been the
rvu_read64(rvu, blkaddr, NIX_AF_CONST) inside rvu_nix_get_bpid(), not
NIX_AF_RX_CHANX_CFG.

The message also leaves out a visible behaviour change for a function
with no NIX LF. The mbox reply changes from -EINVAL to
NIX_AF_ERR_AF_LF_INVALID or NIX_AF_ERR_INVALID_NIXBLK, and the "Fail to
enable backpressure" warning no longer prints.

Could the commit message call this hardening instead? If it is meant
for stable, could it point to the pre-d6212d2e41a0 trees and the access
in rvu_nix_get_bpid()? With the Fixes: tag, the current wording reads as
if current kernels still do a negative-blkaddr access at
NIX_AF_RX_CHANX_CFG.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210160712.2112829-1-nshettyj%40marvell.com
