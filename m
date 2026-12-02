Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206693;
	b=Pn7YveRNt4wgNwn2KrXhcH8pXnpZvOHV9LM6gvufw88DVjEIKt9cjDCsE/JKqYolFTZs
	 /zkKpTasb1y5/VjKbicT7t2G8vh9IpLRizb1L/iAydvQAwlYBPWGt6WUtN+bAnPbEdmr0
	 Bc+E9IfRgea0MmSe4S9svgLkji41Ci7gpgvjdaOp3h2xhN+4GZtI5D0DGrJLfE6W765wv
	 hvEZzIl95UJ3oBfYMpQX5RKaVXcbATEmM4iZqEyCzsqCO4rUKT3fCNLbfYhmhac/U6r/p
	 sP57qcp/ygJHqPXkarxq4VLrpTwOrrjbrYCpW+5Qy9tgL2Ci6dDtAe1Uln9SN/iTWpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206693;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=/Yj8XkG34lnbVQt/CS4Sphs5X/ZZ44kWat0A7vvWeKw=;
	b=X3pJvq3xGJVeycTWntlNj4LGmb+l/kqz44iH3opq1a8GpJxgadcVura4w+ktCCPWdGwf
	 hFJHf7I2XeRlcsPITGmi6sRLeviDVpb77YwMpdKSMqFMeqTNpEdfS9RhaIG6Io4oKI23A
	 SFuUbco9BwyJrPfiIK78xKshiVQNhzxc9h94xz/HJ4EE/IUxsOwmfaZqpRhJvKU++2AFA
	 Q98PgHBTgiBWGnA60zsqngzAn+aDH4FAPS4kMk6diKu7zHe46NNzbecwz1rHiSxxqlpQI
	 QTIKFlwJVI5nPoAclta4jwWh7ZjSLeAvbuVk6QcPzUBnLOo7j4TIYaafYudwhBXbh9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=wjtKWy+1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="qs/4P96j";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77EF606A338
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B77EF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=wjtKWy+1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=qs/4P96j
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id E2679EC0402
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:18:11 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 05:18:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796206691;
	 x=1796293091; bh=/Yj8XkG34lnbVQt/CS4Sphs5X/ZZ44kWat0A7vvWeKw=; b=
	wjtKWy+1gyTc8NC2KVeCTtjnsX3frjqwmjQ24+GFSEfWe4SSoxg2tvqawHoXbu2B
	ykxistu/NkeufrsXx7oQUt6mmZ00f/Xoi50ZNykT8RZNa5DdQWGYeVtEdA+G414o
	wh3Az5yfn4N18g9gu1xldeZv4rzUR70rAzroqlt+psOAZvOpVhrwCPS53CmDogIu
	vpgHof5EtqF8oxocKS6RjUjr0Zc5GYR2Ua4cQuzp9fMqWPzuNkm1PEXFuBqdksat
	2PKI437e2d8NplzgrZTCl3AUEjnSD0cSSdu/8qN10hQzpaOfKnIqOZHYBoxywEKc
	rw4NyW03T2qZtzhujTgOgw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796206691; x=1796293091; bh=/
	Yj8XkG34lnbVQt/CS4Sphs5X/ZZ44kWat0A7vvWeKw=; b=qs/4P96jHpLLAuIg0
	XgEV2LhhFRL+x2VH3QnsnmRMDElO5wGm4YkScTj/Xu8tNJzYnXrmHYIy/+24VxuR
	WrdhVJ2FIb+6hD8k/1kBc2u8tsQPvu/6OiPFOOYA+ZCKn3UW1NMmhQiLucX1/bNq
	Jpn5Opz4y8x7mSy3zcTgB6ZYWyeVGlYyycquBoqyHeLc+ZHraHJOsA0Rts3o2mEq
	FwWa89Fw7YNhavEP4LY/I5NJWfojYr6BF48+zQlVVMK6n1mW6XSWPgeS/ToXZVkt
	pIUaisqikKy6UoNluM9PKNix6+yXBRaKq8bx3bGjGcG4b++nP8igW4jgxcysz4lJ
	oSqIA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206691; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:scUX5sFpRrjfIVaj8pRKkBnaYXJ1XS4zSV/Xa0vRlDD+/iK
	fMrqrtiW6X3fh+rWavMCUwqy54aaGddYlOSunWoXS1ZSqgawrkw88AsNKeq71bpu
	eA8N3RycwrcIs0khzhgYqaUqAn2idN/HEfX1DCYENOfbWnBjlk6GFXM8JINzlMvE
	UjJ16G0fnwi/8Te5tPhk0pY+EQvkE+Tba9LKvha+Srzs2DInb73AZnAC559lPJfU
	DXeZK2BzLAq08f3m/ZitMsiaE7lRTXKboFVXg3HhgqyzjCopw+5qMgML9Jm9evIR
	bg9OHOHOz6Qo50j/pOM9PFfZZg1oJreO5PHyA2A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:9AROffLw7xSB88NbqUnwkJVdajqvrl7h9MzQBW6YZok=:YOvQedsWvGaNWfeKxsxfv0tPF7iKtC7RHfwaWnOZbyk=;
X-ME-Sender: <xms:Y_APay8NRQAYuj6YnYFzTXdXKmIA8rWRoJWuKDnjcpfWJks8qdzzKA>
    <xme:Y_APa5rrMreEyp1DAw6yUXsyGspUdYRmbSGnL4k6JIiQyZLXYrF5wM2VqnaOlyOLG
    gJojuu3vftYmLElRjlSG_zwbC0EV6y1iKq_1b_RcaUz2Qrwtg>
X-ME-Received: <xmr:Y_APa9oXdfqjt4Zl4yC9p3zzPLyJcxfC7xIcmyciz5Zx4pUKiN5CnSQ9SBv0OI7MOrU1HWamru3Md9M86uU9tCyLr62D3ws>
X-ME-Proxy-Cause: dmFkZTGkhgPtipmoKUHzO1jr/SJDMGp4+IDAPcqE28sSOV7oduamCQyhU4HqzsIVnqBi7K
    5WjYU2HbnwjPR60ZGC8ka1iqlnkCi96ybcZY8Wzw/YKH206O9efQTHX+ycWtxSynGIqnXo
    OhIklGsRj6trIvD5a87LcVPvsPth5eQ0rl4iHyfasvISD6pJvyXV3Bi6OLBQfu5BJwtoXl
    ZF4mbVNHapP7zcYNYISqrxcSsVv3iawkhxMm4phpNEmlZSY1fQKgNYJzEhcsuG+yrVlZke
    ixIvbFke0axyvlOP6GiBgWWHkDPCcVvxW4IqXgd3+mOLXJ3sTToHxzWBwdMe3XoNLHCjIe
    yXhwOidPuPv0Pl0D+BMAO89+hMLsJ/A7lhXK1/vUo3xtwGyds7vypp85vLAVhiasoi0XpL
    cgEc3CjqJCYtabCkZpoTGKD1uTHQ5xOAXtPDP4huqet+nteI9alsrizN7AlzIJ+hZ2WH1t
    jPcx591TeknnXtNLdjujN03Km+XFuNPl2yZt2u1fH7oKLF6DYVBrKEBWFK9GK5isWIiuBy
    TxgnTcEZc5AYnuNgoBpS7VkF1GnRaLxM3yD31HOZZXWMwQmp1cAMf86yhVHDQAje34J5T7
    5Q/TuZrIu7jfODerEFa7jWW58rXZMJD1Mlbo+fsspvgmZvnHICKac9fFrkxQ
X-ME-Proxy: <xmx:Y_APa_mEtkhtzd1WiGKYifZX7wpk_orLkAP-vxCpABl23sor6gCQYw>
    <xmx:Y_APa3FJ3xUK10AuT1KNyqILyVsgM4EIlhfkN5UIn4gq9uvD48358Q>
    <xmx:Y_APawq45F_-4uqui_D8wEt5CJJGp8kHEUuUF8hmzev4u3NwiVJ6Lw>
    <xmx:Y_APa75h8rUwjU5k48GRY0UlmVHlmHMcRRxDTO2H07TbgOUrHJRLmg>
    <xmx:Y_APa6sEKuYwc4EuObyN8-_5jmvh8NLCYEYREaz2Ab6PAdLeNB6whLAM>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 05:18:11 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 5/8] vfs: O_NONBLOCK|O_CREAT open shouldn't wait for directory delegation
Date: Wed,  2 Dec 2026 21:16:38 +1100
Message-ID: <20261202101735.2750150-6-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261202101735.2750150-1-neilb@ownmail.net>
References: <20261202101735.2750150-1-neilb@ownmail.net>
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
index abb5a5a7894f..de6a2a1e0ddd 100644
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
+		if (op->open_flag & O_NONBLOCK)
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

