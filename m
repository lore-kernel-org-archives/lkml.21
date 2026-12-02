Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191591;
	b=uUjUnbe7pX3exPWH1R4hipt94wt4U7PwjWBB9nI9+TZTAkH5XomPyTigNJimT1pxy+m8
	 l5Ul0gfUFkbN3ioT3vNb1rcg6SUxZHO5F2J/rOLx40cV3GfzElqSrMYBvXH5jnf4Yw0s+
	 SQ9JC7SrSxubAopj34FSILd82gQOY/2iXgS8UFotC/uOC8UgS0MUKJ22itaca+gqjhW9u
	 Rkcb6OrPlvIisODbOb19WtqrJA/QmWEiLrgClwHOptrAp4BXLlgXPLUdXhUVvxk//2Njd
	 0exF5aTbqYl3OgEtHOXi0LOiW5detzJerVh4YhVBH3AXLLk485JDL7UqZJRq3gw1Mgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191591;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=rEzDiJ91EBd60audBBcKrWia5F/bd8qWB8nFikamAuc=;
	b=iKYIEILdcxqb7vsVb9nspK2rvBRZfN8jS0AGHWjlowDOwMKB1iE6rP8Z7dv/WIAV3CUi
	 mHNxPFA0V/ur5ND/d9a14vqVBtTRTaSrkVp0ODRsfARI8205HUfjoADMnHeOnWjQNsjpM
	 NM0G9Rc4QTkmjvZ4cLMVwdOyI4bVA/efqFjU99DwdTCZ2O2dq5M1B6h/sBPMY6J4Kx4GQ
	 gckN95wMyvRvN9chT6YIDjRlnrP8V6griFV0ITxo+ETQ3MMLprS+MatY4MkExwkeJXJMK
	 HgCBXDHj+Fyb/VVgY1Cl2w4DuaW8HX2WMcoRyVhT5buF00DeJS1f29h7uK1jX4cnFPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=aPVOIBp+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=dlezcnPv;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3551606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:06:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3551606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=aPVOIBp+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=dlezcnPv
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 01EBE1400176
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:06:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 01:06:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796191589;
	 x=1796277989; bh=rEzDiJ91EBd60audBBcKrWia5F/bd8qWB8nFikamAuc=; b=
	aPVOIBp+e5FYt05EYvY02f4l7G+2QOIRLM+EajYeYU+CssojljiRxzt9NDq9fCjl
	opvMK212hGcPCnlnDii+GdCRT/3W5Lq0ZXxFKDGZEHS4N4BPmhxjmTJ/aUOctieF
	7zhR8cnbdWN5AEzQnJAgOQRXk86b6B2MnPWhzGkWl0T4eGKcH0HN8Tq22PBHv/Vd
	Q/nvOrbdpn2bNx7gvEYjUcdee0PhNw4rdliHxybBka1xtdceHI85QBnQbiLEM/f/
	1tduoGdgLMfnxUDtxg4ppjH0v0VxcsnS9KUkMvjPVN8S5a+augKiJEE7DHnz6KAg
	37VnDpCtYk2PWZOPLsv5vA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796191589; x=1796277989; bh=r
	EzDiJ91EBd60audBBcKrWia5F/bd8qWB8nFikamAuc=; b=dlezcnPvkY4p8DoXo
	xiegXyT/DK+1r84+UeIMrB9XxQvaxVI5SuNQ64E4JZE0VrmyU/OiefoNjF8u+BdS
	J20mQGezqN4XotMeafp4jehW9TGJ2bvArdUhDHHk+x9NWFMwkOxXUfY9JDrv8xUw
	GxxYRviLpcn1qh72Mw6o+6jXjTXDeyfT/RrkwSRIldVZJ0r4LWr6qy8DRUU75Ouw
	He7Z/4zSdGExyh6/EGs7g6IFzbl1hP3aXqUHqVsELFrf9vgCVLqjHGB1mLMsODhZ
	Dme6rv7Cd/G240qdOsS7RsymdO9t0MLkNY16kfgG6XTvLbd80OXu+l+j/qzBE4Om
	V3wFA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796191589; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:T/rQguSF9ldyu3nSlabPQqxFaPtxTuyZj/PFUboUCKyA84t
	8Wpr7LHmBL0wwp4IaW1xvivn3te9oA5AsO4z/6+P8Ns2jQzawpXO9m47lsYvUUyl
	xOeYpKe1PHmcb58OLtteczGcmdbrZRGEEw3HdTKITjk/P2hqTETyQVZwTJgOAQ8a
	Nb1WvP+rIf52hQtq8WnA3V3Unv7H5FCCr9fx5raLqPl+l/8tmyh3fZlk0sM89lZf
	JaeRk9gRoeES9kRrV0+KFNICGoNtVcASlm4qxLuL4TqCvxgZWiJ6DixCRBTNnurz
	mDuT69HGwlyePVzd6QY5Q80OdAItXSnVok9GgTA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:yNdRmTCOa0uUdb2bTffgwpA0RqTnH4Tzh80Iakz6Dd8=:vKt1JCtiaYMyrG3Q1g/HAoe0lfoyqAIM6CIuT37YMTs=;
X-ME-Sender: <xms:ZbUPazxlFlefcXu2odVgeaWIkM6d0Wyw3SGemNa7SQSz29qsgCdUdA>
    <xme:ZbUPayMXbTW0XqQXbazHEN56yifJmK9NLDyvO0pGV699RQHwRqvszWGBE-lCSFGYc
    gvWDsGNaUKF69z2xRClqCS9GOIspkrTXHgkUimmAB1yU5B6-sg>
X-ME-Received: <xmr:ZbUPay-3ouytd15bkg91heGYUPu7zaYK37vzZ29Ig98ghU2LbQWUMdz_QvIxnVqadk3RaYLf2seTIae2_SiXpW5iwRJ_kls>
X-ME-Proxy-Cause: dmFkZTE3yiVLxYK42+gUVc7HGVov1LwIym7ckVXhOzQmSDGzgvnVOY8BBe/GemA26GgpmS
    exCy7yEPlRNGJhyykSBLSL4nLgyA7ZUXcxjiawv+EwdXS9WrxoQyzjmwXk39CQQ9TGCi+f
    HUvTkNde2EYwnVRonIEJG95sbHBI8uQb/mt++1p6tEOjnekZ63TYZpyS1znTRnopppZMH1
    T78arByB2n3UXYhbyAMPvgzHgu7WQDdEbptSXA2NwnLi+lcUKiGcqppy9dB/XhgGs1RZ3R
    n2zD5RZR0mVY1nArAnFdutZj7LzOvzqg31GfEdWwLk+YLNzwQLH++82YT8Sj5cCysy1tsl
    RK3z2mC/gUsSTa8B4cdv5tjA+73s/8F2AjxTDPd3VW5akIaQiIT+rEqWo0RQLW54HqE3Lw
    9v5YQ4nb1XIfiAqWMYWjnPsum6Mw1HVhY60kCoaeY6hILwOxScAuJhjv7dK8ERCvXyBiCo
    ShltgpGJbwIBYCA4zaIq8/6hNFBldZv1FNRpAxIvpm1EcbrLAcWUxtxePbB2Xkjnpmc7we
    7V3QSxo2HY6fHw3OzM8LuUA+Zo+DoGbytFTsYCEkTUYy5PqzBZ355cAsVrAnFw0knuCBXx
    OhvtKSD0KnghkvamGj1UZM+3sgO+n3q1lURk0sWngl5hHNayGeJKoO5GHecw
X-ME-Proxy: <xmx:ZbUPayq6pfvrnnVdLaFT6BtgDzoOs5vspZ69UR5akrqFHReG69xPsQ>
    <xmx:ZbUPa071rrafyrVGWAbBpJzYq92TK4t3EpQc6Cyr-Ma9za5N4XHK8A>
    <xmx:ZbUPayNzdYIXyvtjezXm-JYXaDzsmDP3yf7NQob8CgEt-_WJG_ZcUg>
    <xmx:ZbUPa2OBtp7lE_6rSz1PWEi0sHtWfEsBuRNc3ZEXHMgZE0tjM0CLbw>
    <xmx:ZbUPaxzohK2fZrOnSfuQmgtEnJ2eD2aFUFOwDzkR81SYj94w_-ktSc9A>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 01:06:29 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 5/8] vfs: O_NONBLOCK|O_CREAT open shouldn't wait for directory delegation
Date: Wed,  2 Dec 2026 17:05:05 +1100
Message-ID: <20261202060607.2627366-6-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261202060607.2627366-1-neilb@ownmail.net>
References: <20261202060607.2627366-1-neilb@ownmail.net>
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

An open() of a regular file can block if there is an active lease on that
file, but this can be prevented by opening with O_NONBLOCK.
An open(O_CREAT) of a non-existent file can block if there is an active
delegation on the parent directory but this CANNOT be prevented with
O_NONBLOCK.

If nfsd is to use common VFS code for open/create it needs to be able to
prevent this blocking.  It is conceivable that a user-space application
might need this too.

So extend O_NONBLOCK protection to not block on a directory delegation
when creating a file.

Fixes: 134796f43a5e ("vfs: break parent dir delegations in open(..., O_CREAT) codepath")
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index afd001fe4391..38b6eb37d08d 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4671,8 +4671,14 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
 	}
 
 	if (create_dir) {
-		struct dentry *res = vfs_mkdir_no_perm(idmap, dir_inode, dentry, mode,
-						       &delegated_inode);
+		struct dentry *res;
+
+		if (op->open_flag & O_NONBLOCK)
+			res = vfs_mkdir_no_perm(idmap, dir_inode, dentry, mode,
+						NULL);
+		else
+			res = vfs_mkdir_no_perm(idmap, dir_inode, dentry, mode,
+						&delegated_inode);
 		error = PTR_ERR_OR_ZERO(res);
 		if (!error) {
 			dentry = res;
@@ -4684,8 +4690,14 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
 				error = -EIO;
 		}
 	} else {
-		error = vfs_create_no_perm(idmap, dir_inode, dentry, mode,
-					   &delegated_inode);
+		if (op->open_flag & O_NONBLOCK)
+			error = vfs_create_no_perm(idmap, dir_inode, dentry,
+						   mode, NULL);
+		else
+			error = vfs_create_no_perm(idmap, dir_inode, dentry,
+						   mode, &delegated_inode);
+		if (error)
+			goto out_dput;
 	}
 	if (error)
 		goto out_dput;
-- 
2.50.0.107.gf914562f5916.dirty

