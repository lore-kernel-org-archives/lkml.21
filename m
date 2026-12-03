Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269921;
	b=vVYJiNY0F6CE/eHL8FDelgd882Z0R0/uvZkWPkUzysEjADMTGThrI1H2zu6xjTRFGNtC
	 sgB5U2vUFs5/st5s/VWuGXvFISftNIjh+Wd6VECL08tdgXmV6m3wdB0U2oKxSuvjxb7Xp
	 X45vvDTT48p9QSS4HXOxJPjkYA5pnwHMrJb30qEdNZ+XCI3ELe58bLyA2K22E94iB6f2S
	 Aa4LXKgvaRWtlXu+1czUHvEMkpmcx2sYM6rQ+VEMjW6+VZ6splozRJzOngIga6pN7wZhY
	 Rf+k+URTK+VRahWUz4IfjLs736IBt8ZpU5CryrYmQl/xdA7zy3QQkFZM9XEDKmLgl5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269921;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=8xcBAM0EUSgCUSetWSJJsSfnUfOkgxqkMROCXqE24ZE=;
	b=sOUDgjS23FCkPuzSHlAlbWiS9C1UAvq3B9SyryEocKnQddvtIVk7Wvfd/o1LrD5XX/5m
	 KEriGLUEWCz6NZg6Nl5ep/JU5T+Q/ccTobKPKD+lSVcTS3zKKIgScN1jw/LYDO4Pb2pD0
	 iBQcyA95oA8MPQ5ub19a8uClZxFvRDJnBsLo2QsiU9KymWc/IilOfRbFQykxV8rdafc+a
	 B/3LKtUSdJP2yiOc48zjGtNH12EHHORPxcsn/rudFFSmVqb3F7tFgE2qGsDIV/ltUR4w9
	 wWL8ejSkS3eE5egpxwfIyB0Bi1yby4ucrYcHazkAkntdv8+RTf/Up6JK3jjqZXcxJfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=uuXbQ94p;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=EhX7vXXR;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB49606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB49606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=uuXbQ94p;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=EhX7vXXR
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 0408A7A0122
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:51:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 22:52:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796269919;
	 x=1796356319; bh=8xcBAM0EUSgCUSetWSJJsSfnUfOkgxqkMROCXqE24ZE=; b=
	uuXbQ94pLg7RwRdG66YbvqdZtXTcR3gd/lo1Ci/OO8r3tuauKMLWuHcAkgfwBNGw
	O5+Rcl6UrTwUtVZKFvuSHk4vLM3Cu759r2uBAm28oTISYg7WFKs+xUQ/Oitno7Fl
	tWCluQPGcpB8blN3w0JgKHmXbLtzzxE0mBSGodnkVua/QH1ue3zyLFLacTcJXPna
	fhJicm443ubTnUotJXUoocO7hHdqetBd61s6O4J6kiomfpfG9GuKDqQj/QmxI2oL
	VuVkSLHocpv+05eJcfblvEux5X4fyaY9W5cU8/7RDMHYOAeSS0wB9/O6fehScj4G
	la1SE2GQXEsXtfuu/gYB+Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796269919; x=1796356319; bh=8
	xcBAM0EUSgCUSetWSJJsSfnUfOkgxqkMROCXqE24ZE=; b=EhX7vXXRMxFPzQhBT
	vuoK7sDAuFo89F9ne2mzx6TR46S+1IFzdal+7OMuSOI0TVmsYFbcDvjMCHBS/u1a
	GSzSI8bRJf6i7rnr+BSJZkOg9k/4Q7+yK7DOZoi/rkNW5En4XEvMk6L5FBGf0Ipj
	J4oXha2yjSvhvWgKNbXLW+5KQDLd2pKYOlnTHb8ThHs4BBSspkp4hQH6X20XsTHP
	KT20P2sRdigEwixccsDB5r8VrhMdAeSAqKObkbxLM7svUT0yR0FkyNpGVpDRY+oj
	Jl7ZOwlxJmijbYHeEk309K9YFhe7/DotRGm1k/fPXFB6V6+6yRSrD4hpotg0xOil
	tsuRg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796269919; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:H6nAySDp4vTxd2C3YEtxWcQmd+6uSwKY2vd5hAwppkS1DEN
	4LM9k47dsG9kmqhesJd7IRTL56hZaipIn05rHIZf25DoW1Z5JIeQb44LwRCR+wHL
	1baCjCl4agYHc/o69LEtrgYDlIYDwliOsZKdf4gmib9NPFjOoDCycrcmbhF2lehw
	m57vSk1q9qU5UAyLwmWNDEdG8M7dbeMIJVYWxS+oS2BWXgOXl+rJGg3HZGmhkQKD
	OdJIQUZAXiZs0GlcV1qp8bZnqIs9L0kvwGGYmLYfXYOmm+1gWEw3fldsIx7lGqHi
	CfCyl6Lh+G7nRwwaCfgzwsZKmuE1R9AGZiIUdpQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:O6HjsMkJMq07BQJDYRh2GAX2+BSli/HrTESNuGsIUXo=:wjjUZ+5Ts4nEHbcfTitopIYnSwc/DCv3ysR62E0tPmY=;
X-ME-Sender: <xms:X-cQa7VlEhmCYmofDY5CV2CsSM4EF49UrmacNnKXV-SWG4LHXoYErw>
    <xme:X-cQa_ZWQ6qRzRYobfaNghm7p1DtOD9LyFSqjYN1yXsmTXbWFXBJ5BwJLeBR60WSE
    4CURKOJmRoBDxMaEjqBayUTGdgNVp67CtnuplNfPgrx_7OgmlU>
X-ME-Received: <xmr:X-cQayxE5kWucpmbJvST_hReg6RlIOgrba7ZT3f6p-EeyMTbbzOHs5TVFtuLbcTlTU85q3Y--3ADKS68mxtf28G30cP4nrc>
X-ME-Proxy-Cause: dmFkZTFFaw0xvprVVpGL8aQU2dVfI05n6xq5D/njxzqckrBmkyfWnSe3RGb82H3GBIwdu4
    UqvswFKraL1Uc36mKa2Eta+OMkjxhuRYAJSeysu0PIFfp3ckWNGiVCYmuUfxdr7TwOo37L
    cCKy+SiK2ZaqwZBBXCDIeJ38J2jTiErxpZcrBUJC+MfuD9q8L+AsbVC5BqCQ5jARRJgIUk
    Okvyg88LmnAjfIDwx6CWGBpNv1ulyNLOffsV+lGLguHrB7uPUnrilv1Tl5Fi9gGQko0WR/
    imGUBdVFQtLVT5DCbhZGYEBQ7AImHaL4xconWHnbi5pHwO9Uyv7hdxUJhOTMkrUyIRefnN
    afy37v2km2OfyF2JGO0+6r3JmfkkkUr5G2DwpBkrbOjdqSm7IidHxKVXE2UhCtfObl2yIH
    wkf46YU7Lbit0CB4hURWtp88rPCsvw0TteCD1b6AUx9ciY9G+atHWNGAljc3yVf3Nsmgur
    w1tgDpxKQ2b6zHaPYanXn5jUL7/UC0TeR3JSlT5lxdCgc7n/Jrk4nWzuLV2bo2mJQffQ9X
    v8K9y/KyDF1RauoW83xUMwXUYX63vuRIvW5gcY0Tc8yEd4wlUPTrz5e7BreD8zOirdpC0a
    DncZW3/faeZhRhiqfc06o1XTG6QDNee+LrO714/MTmNqR92exTxxBAoy2Evg
X-ME-Proxy: <xmx:X-cQa_3LiNc7OjwVlwJFzc8W80dDMExXrhCR1EOquBJpJkfm_kS5lw>
    <xmx:X-cQazm_SmZm75IbtbUFBiSqhWsG0l4vKxMsorhDSWu2fW2J_bUqFg>
    <xmx:X-cQa-9yK5fgLeCGzoWzAlYSO_P2BGmwirNsewAqKL4neZ10-F_x-g>
    <xmx:X-cQa5K3r2ZK0XtMI26HMpRjpMprcrp325378YTj55sIDGZ47V5Oog>
    <xmx:X-cQa36h00BhjN2KIYIvGYq-WpFWiRVDR1hljKm0ANCCioET2BOOwd0d>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 22:51:56 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Jori Koolstra <jkoolstra@xs4all.nl>
Cc: Trond Myklebust <trondmy@kernel.org>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 5/9] vfs: add some allowed open flags to vfs_lookup_open()
Date: Thu,  3 Dec 2026 14:43:07 +1100
Message-ID: <20261203035012.3171433-6-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261203035012.3171433-1-neilb@ownmail.net>
References: <20261203035012.3171433-1-neilb@ownmail.net>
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

vfs_lookup_open() must allow:
  O_LARGEFILE so that large files can be opened.
  O_NONBLOCK so that break_lease() can be asked to return -EWOULDBLOCK.

Also allow O_NOFOLLOW as we don't/can't handle symlinks.  In fact we
should enforce O_NOFOLLOW for the same reason we enforce __O_REGULAR.

Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/namei.c b/fs/namei.c
index f2c7a69f4fdd..d46f157e0cfc 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4750,11 +4750,12 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 	int error = 0;
 
 	WARN_ONCE(mode & ~S_IALLUGO, "mode must only have permission bits");
-	WARN_ONCE(open_flag & ~(O_ACCMODE|O_CREAT|O_EXCL|O_TRUNC|__O_REGULAR),
+	WARN_ONCE(open_flag & ~(O_ACCMODE|O_CREAT|O_EXCL|O_TRUNC|__O_REGULAR|
+				O_NONBLOCK|O_LARGEFILE|O_NOFOLLOW),
 		  "open_flag has unsupported flags");
 
 	mode |= S_IFREG;
-	open_flag |= __O_REGULAR;
+	open_flag |= __O_REGULAR | O_NOFOLLOW;
 
 	error = lookup_noperm_common(last, parent->dentry);
 	if (error)
-- 
2.50.0.107.gf914562f5916.dirty

