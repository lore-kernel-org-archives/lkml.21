Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206701;
	b=RQi3mXqJHyPoGag4eIESQAx+ajFUos8NFz0YevdwUdqfdKlcL9lp92L0jRxDhsqNx6bo
	 Rz90ij0+C9jXtBk8BphZH0cG7XM5pepwHySd1BdR7su1DemONToPcM7uHxTTnhlCSql2Q
	 ptlAz9rbceCs6o9jXuyFOKPGB1HRyTb+Su33HQLqwkbe6tPiLvdAnND1/jFTa8JOUfTzL
	 en0FjMPhcvRU/9IMLXcJaqz+ynMqOyT+S0Y1Cj18euZzQfjd6o4CMWaT5cKOpt0wbMb/L
	 j60O78Tent+NjFLx9y3DExutp2u8olsZtkPeBCOYEffVyHOGRQ1cAWo/5svetvlhAag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206701;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=Ay01kjDWozLMTmAV3zCPa05Njo+IF6s0ZrIE2kbsvjI=;
	b=0HYCCM7D/wWFqV0US0/Dc7sIHIP/TUppXKsDTfEz0gyl2ZJeVev9nsRBvUnLWeT1euNF
	 Yh98AqhKFsGKi2nHEHJbDlYeTgS5T8FLaW80ValohJGZ+YDHHJyORZ483BnRb/+NU9ykq
	 ww/tQduLxYFIWVZkqYQT6VFkiqb2Osqu2ZoAddQdB6XjDB/VbftAfhHlncxNk8vYluhNR
	 GjT+orKkUrjBk2fUiL7CrIkfQppeOl7HDYbQ1MkPSis8XVt3eNzL0tnBDNgD+10VGSL6F
	 AoFcB9RLEJJuSCdLobcxCUuBIhtICd6T3tB9+m2d9TSzUZmtR/npPX3R17zjePoUEMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=eFK6T1Gp;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=zvvg++aB;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C71F606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C71F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=eFK6T1Gp;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=zvvg++aB
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7C8BF1400171
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:18:20 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 05:18:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796206700;
	 x=1796293100; bh=Ay01kjDWozLMTmAV3zCPa05Njo+IF6s0ZrIE2kbsvjI=; b=
	eFK6T1GpP1do1AmEov/9ZAS61DE9L30E7SmpiO/bAnnY4zz7Dg2BgvKcUDe+BOL/
	Wq9nBYAKOw23bWiGZlDpkGJ/gOU3MV0F/iWlx4UkvGlT7BwUFOf+mMMuSfi/HmyP
	KlYYt7w8xA5wY9C7jnrvPsfLDr0k0I6OJxF6PXk3b1L6IUyiKsWm6wV7rLlfJuBT
	1x2cV+dIKVp/qpVcagA/BHPS/pzQkIPLWY+nNYEvLuidqL9Px/Ryp5fIiA4tfKiS
	tk5C2gupA2W3khr7gAT2q2lfF9096Oh55Xon5y7NAcfyIh42NTWMA899GqhVo85F
	q5aJ4LLw5U7jgbm/nBJ4VQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796206700; x=1796293100; bh=A
	y01kjDWozLMTmAV3zCPa05Njo+IF6s0ZrIE2kbsvjI=; b=zvvg++aBBd2TYRaRf
	rsvsNcITMOwMvUZSiOzyTvxzg0SKBuA2R0cTQua+fdFLN2JD7iGcBD5BtPUb/j6S
	kmaVdFG1/h1bxgpVDhnPAfNlSqAXVy6E8X6gKt6kN6NrpO5cIp7KpycyimX5cIJA
	xmG6ZqxTFPCMfUBeBeM2Jr0NrX5ZSP0yvT97/VtG6IvhYJVB1W06nwtbDC887hpq
	caxG+Ce4EWnYdpkM7WaF1ffqi7Sx9mFCIGcdIXxBtB9OCwXHh01PWtRUJUC1c5MY
	XhtjJr8sPs/ulgSKdfRbZTET1YSgvZuKRZYe6Aqkr6+nO4YxTYqnxAHKnsyF9/2N
	UVxYA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206700; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:b9VlTyEEHBsKIeiirGA2TWhf3onFxR+rudoHRgLj45aJKs1
	O09FDrH6s7DK0aODH6yFQFVXnLzFQhRzK7AXBX2he1WSc+y6RUh+WlgZKGVuXan2
	gAfrWSu0MAdN4u03gJZG/xa90quutzkXYWZGR3JWCtaD1A4SwGJ1W7aWttG65fvG
	e1aV2/Idy/b1MoodEwWssLyWohbB3dAIMPaivS1ROann80DucrY7ctaot4rzSp1v
	Y9b68ChwrTLNKAtH/UbVsEVmGCKtL7suG0IpHIIWFR4ildQcI94gLQ2kBE3HBfy7
	O8Zy6qbkb/nDYk0xKDQrpQUGYVA78L3TNZ9SY2Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:V4WFS4FgUFFR+w5wY0AAu4ekc6FOPm8D9WlYafjPdNs=:JP31bVUVqT5OBtjcf+BM+sJVDjQpWWzdLt03r2RfjCE=;
X-ME-Sender: <xms:bPAPazaTzbwO62CoXSICWax1rumuDpcDXMYtfOgXUhi0avm0Jb2UJg>
    <xme:bPAPa5VGMkZGahOHpVC4mgZE0OZqBijyLC6c8bBF_vHBTI3AnLOjH0W28aTaT153G
    vhKIKv1TbSPsKxzc5htTPPxOJfp7bCz3C_15aqezEhkwdiAgA>
X-ME-Received: <xmr:bPAPa7lWUNJCBIpBItbbN4DYvC-GQchV75uYYe2IiG9siz5bQ1TxtjSXhModxjcDTlMlUUN6K-cS7x4SevXou3hUv3dmsYc>
X-ME-Proxy-Cause: dmFkZTGNQ5DHL46vzDby3qpJQygaa4ZSPqsyO13YxGAof87XTgNOz5FZYy7qYS2ohzBNDq
    Oyd2JBiByIRGjO5Ed70eN96sC2k/ObmLNqK/1zd9vxDNGdHq25SqUsakr8EGA74wjnbYkQ
    T3XF+xhCZy/HNrzzg8EqygnVs+7eq/rG5cHNsmeoZeUbisfl/2odi6cSwrgWlZpQ+iWtds
    BCxNT8Y/A3EZsxOM3Z3+V4pQwnQi4+z6hEFzaA/DfucZsdaUTiyC6QhyJ2i4NOXBvhdp1T
    7+0v93LnqaabajDrO/q20MxMB65yXpnmHlhp8piSaHuOKH9DGbxtMeO3mmB1+9YxiW1QlJ
    QXdzigk2W7KzNNpfJu7ga4H5DSl08y3tpd+Np94fbDUKGFNNkx7CeGdkqVIQdfX1Rpwe89
    J0TnUrMtaSXNuXjdplA2PBQLkuMpQgkt+9A+ciyU59lNRKk6OTuxtFqnXlp4wvBrwy7K0d
    Uut7ygFo5z61zxcp56V5FDjuLR8+xotocQEvbel0cfv7GfKf/e7ClmsmqW7oLPKlP6Ohwf
    0jllxc0RSorT3RhfW6EMvCvBCSinP7fsWY3r18rSvkerGapiYVQ9H3ulBeAWpEu44SfCb0
    03/37nyIbkFx6MHdgV7oLmgSghuIoo5dt4724A4bVezOZ0xkBGGvcn2ANwDQ
X-ME-Proxy: <xmx:bPAPa-yjIIOPqqabAJmUUGMd3mvhQtG2VRgZtiGzPnFl8vWOLNP0XQ>
    <xmx:bPAPa-jI4I7Qn5e_6Iq8E6eqLNSP6BhoWYZnfYpFLOEQNTriLiqxeA>
    <xmx:bPAPa7XnwPETuM-CxpuU6-yd74uceRRC7l0WDfHOVlDDStGODkfd2A>
    <xmx:bPAPa41PKt_ZTfYaq6PrYqhXJkA-348_46TDKTJj-P_WA1nNCjBRAg>
    <xmx:bPAPa17GdbXKmxpG6Fwjce216PwXh1Vg-1Zl_Q9-p25-7tcjP4EChNLp>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 05:18:19 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 7/8] vfs: change vfs_lookup_open() to use do_open(), not vfs_open()
Date: Wed,  2 Dec 2026 21:16:40 +1100
Message-ID: <20261202101735.2750150-8-neilb@ownmail.net>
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

The vfs_open() call misses permission checks which should happen before
an open is attempted (atomic_open does separate permission checks).
This can be addressed by using do_open() instead of vfs_open().

Much of the code in do_open() will have no effect as the relevant
LOOKUP_ flags aren't set.  Truncation will be done (which nfsd is not
expected to use) along with some audit logs and security hooks.  The
important benefit is getting the may_open() check.

So change vfs_lookup_open() to call do_open(), having first set
op.acc_mode to the appropriate combination of MAY_READ and MAY_WRITE to
be checked by may_open().

As do_open() will consume nd.path on success (and some errors)
replacing with a NULL path, we must get an extra reference to the mnt,
and put whatever do_open() leaves in nd.path.

do_open() performs all the type checks that we need, except that it
assume the dentry is positive.  lookup_open() will normally return a
positive dentry or an error, but that is not guaranteed so we need
check.

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index 95cedf840b20..30e2809265ce 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4729,6 +4729,9 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
 	goto out;
 }
 
+static int do_open(struct nameidata *nd,
+		   struct file *file, const struct open_flags *op);
+
 /**
  * vfs_lookup_open - open and possibly create a regular file
  * @parent: directory to contain file
@@ -4777,6 +4780,9 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 
 	nd.path = *parent;
 	nd.last = *last;
+	nd.inode = parent->dentry->d_inode;
+	nd.dir_mode = nd.inode->i_mode;
+	nd.dir_vfsuid = i_uid_into_vfsuid(&nop_mnt_idmap, nd.inode);
 	nd.flags = LOOKUP_OPEN;
 	if (open_flag & O_CREAT) {
 		nd.flags |= LOOKUP_CREATE;
@@ -4785,26 +4791,22 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 		op.mode = mode;
 	}
 	op.open_flag = open_flag;
+	op.acc_mode = ACC_MODE(open_flag);;
+	if (open_flag & O_TRUNC)
+		op.acc_mode |= MAY_WRITE;
 	dentry = lookup_open(&nd, file, &op);
 
 	if (IS_ERR(dentry))
 		return ERR_CAST(dentry);
 
-	if (d_is_miss(dentry)) {
+	/* do_open() may consume nd.path */
+	mntget(nd.path.mnt);
+	nd.path.dentry = dentry;
+	if (d_is_miss(dentry))
 		error = -ENOENT;
-	} else if (!(file->f_mode & FMODE_CREATED) && (open_flag & O_EXCL)) {
-		error = -EEXIST;
-	} else if (!d_is_reg(dentry)) {
-		error = -EFTYPE;
-		if (d_is_dir(dentry))
-			error = -EISDIR;
-		if (d_is_symlink(dentry))
-			error = -ELOOP;
-	} else if (!(file->f_mode & FMODE_OPENED)) {
-		nd.path.dentry = dentry;
-		error = vfs_open(&nd.path, file);
-	}
-	dput(dentry);
+	else
+		error = do_open(&nd, file, &op);
+	path_put(&nd.path);
 
 	if (error)
 		return ERR_PTR(error);
-- 
2.50.0.107.gf914562f5916.dirty

