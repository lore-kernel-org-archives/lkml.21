Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256561;
	b=bvFRr/q+DJF9slbYkMHAfJMX9MftoKfCPHwRWR6yh4Ng6dGFnlfWYKveFutvFubO3YZz
	 LA0ao3ZdFBOGM2b9bj9dFnNyMPHlBCBHAP7xAfflDMqR7/AC1QLCAcMf8hB8zUs+8DoAH
	 5ip4bSc1d8c3d/0jyUlcPA/Z24SEFNV3hkq2Fj3QqrK1eHN8D5hHlJAKV7lEGHa1ibIWn
	 jlGMi71AHTvnHaczEOinUysl8g0GPg5k1jGDfKRzoy02i3oamWNde7AIOEP5JG3YBL+Zp
	 WkqNJ5FY7C/viZjAr9h70xjpon3KlNufavGn5dHpR/essXm3NSSnE9hwEbGx1amH6Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256561;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=ZZiyMr0n4+SxeX6S84Hrxh7J/XEH3Ij826lkR1cKPTo=;
	b=octM0s5m7Duzynj0lcQhjGuGqMWjldycV916tllpaXBQ7xLmP8cHXav0PXxKwxUU3nor
	 BVleYUSwpG4yWilvE1lhUfziYe7RkLorhl7ifMmyFTroFLZu2QUKVVF6SyFqpZ/2HYwwK
	 VTTrNvAqcsCdaxqBCmPwlxYi7WrKFmuIBu0zOaGo+kDaLLfsnU87UaCtUKIh1w3UqytRI
	 p+DL6aRK88QmlWrOmva/tQFNSeNMS+Kl+RqRPR/ZjC6p8C8f0tAKUioHJXMQg1SI6pP7j
	 dPd8NyezhaKsek7M9snGAZIvPrl2gQRQls2pF43yWSMD7UrcMH7N6eTwtJ1NIC0lipg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=Y7A6jR+0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=XtxiV0rd;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6331E606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6331E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=Y7A6jR+0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=XtxiV0rd
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B82357A0205
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:09:20 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 19:09:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796256560;
	 x=1796342960; bh=ZZiyMr0n4+SxeX6S84Hrxh7J/XEH3Ij826lkR1cKPTo=; b=
	Y7A6jR+0cgeYphgWSBF2iLJDfMrLqXC3E+xHikO9iRNIrP9SOWa57zXkvCUJY8ee
	SXZxRkqiit5qsxFDFYCl0PdkeCc8A8lo0eaqCCf1ved69ObOrheBITC0NgGMtF6H
	Qk6Xz9U78Lgdg4gG1ssgsTzkXtHNFWp+kp9JomrLnSBkcADRAWr9FLOFWeZrt8yG
	2jKNa5Z7Owh9GPQ/mR4DnRzA8GuAC8HClV221xJ3UTltDp0GO2mR6OCR2khu6L0L
	t8igd+ZYoy1PXBCYTbxNvFa//+7CwF6562F9tMaRJ5Rcdh459F0CqyHETupaU7oC
	Whmda+4UAD8lFoUEYR3T5w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796256560; x=1796342960; bh=Z
	ZiyMr0n4+SxeX6S84Hrxh7J/XEH3Ij826lkR1cKPTo=; b=XtxiV0rdF41xwp4m8
	LGiT7phoHxzN1HCAV1/DJMTud0YR2zRrBRIr2ejy4XLZNhR9MQfz+gb8qKiHOCSl
	YKmcwEZBrKV3XQnRWUfHjXyn5KkOeMuuOS5QE8x4t8BCnE2OoNR9dhAlbrbMkgdF
	sXf6ROaLjzMhyb0FMhGjkllsytGu+rFgM7Zs05Sfd1mND3UNadKGgkOlwKc8lJZU
	qC3GLbU+/SRRRd+ORXG56Ovwwv7FqEvHTWjD5J8mch948pb3r8xHCgDnPUvj0/yr
	tFvkmiG/XYouS409Ft9dfbh/Ugbke0DdjSN2xmoxXCuSwShsjLdEfJ/WFOx52NGN
	3t9Ew==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796256560; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:mNyL9FQJfHjBo28Bny/4dWWRgAcNRtE8NmCAKFdwhU/oXz5
	twZ2nFDAOspQEtNTrnbfKclKIsHfB4Vo6fFRnvSfQnGp4pSzeSLd/88bmvhxiHVw
	qOmAgfYAeKThVk4laVUOyEpKItDc7+4MHbATHXFf76d5MTpPt+m1+ORx9QTjVIpB
	s38vNFLGXymu7cwUPhhStxCLhkd++PPDtb44OaiAYZRaICNDWIG9zD9XJtfzSlBZ
	jXlDGGGj6ysytZ2a+Q/guHIxMgmxC/g4kkR5IKvdTE+eOejFPsAdlbOj/89CrdWZ
	hleIZRdmORae2hDhru6BkahIoAz7ju3V/AD8GUw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:GuAs6CBsieVBMB/mCAubfwIACUAJ4RcMrxN7BsoEM7c=:HG6gUe7S0rIpmHr2RGzZ39A3eqCSwNIJUMGFd+fINB0=;
X-ME-Sender: <xms:MLMQa_fAoejafSv2cX4vG4qeHXw7sYgwrHOi4KnIDTDfgrPj21QZaw>
    <xme:MLMQa8InkRyec03OmQDz1uJf6FKWYpHbtJYD8hrr7Z7WRn-Uy_SUDF5CgUfvldvYY
    JQ-6u1CcWNlrIvQHpyraIjSfQfqXD-vd0jqN5_1pALB5rxXU4Y>
X-ME-Received: <xmr:MLMQa-KkgPI5cHX1u9L07-DtldafLGTDLGhbI6_7PeAQchT0O9rC809Ud8nkA6h2KUnAk8MzpEVUUbMYwScixlktvE-IDB4>
X-ME-Proxy-Cause: dmFkZTGbEEoc8Cp2PiLqMp38+t56Pr+4JXb7IZn9j8U8T2ehpg60fNVYOlzhpWrukxnbIl
    Fk+3CzTKoLMQwm3aL2WkvqE0aF74JyZoxKLaEWoyJe2eNVKJknVW6B06VDc4Z6A2ugPNhl
    RZqoc9VOtMQIl9vEVtiD8Eu0jHnXJWzvsp5UCGLyhtk7EdHH24I5Wpk75knecmRBGtyEvz
    iuJ4t6OeY1QyCp6VrQs3CPPPtBYsbd3FByqglY9EdRsHZXR9YmtmKclXw9q6VNrWNqn6qv
    IBZBPeZnfNviAxyJ0UgEf8juqiTKRSni+rYdNTYAzu9ugMJHbeCyA7NHS7SNh6WrY6tNka
    OSeXIwEdHnlSTwvjGVpIzNp+rrqjcZySV093hG/S175QUrPVDtPIVkBWmzDxruf5qy8TaG
    LLSI06D+5ZshQietIQKYY1PoBpXHpdzXAkMUzzcCFZqqL6iwbbVcm7FkG2YvRFSh4L9oQ+
    EUNhLC0SAFx0IUwuvpwQqqpyRdCFv6W/ROLrLJqFiNCyWyKWxeG6A9jkB3SX1KNfdCK8q2
    oJgLpkPfeSdiMM4kMxWsKtoFWIrOq7Ju+qUd7SQeb1HW0wO/fV9SOEgrj6ikVbzKLQ9ZEC
    YPvFWaEWZdmMJP+04gb+EjayvptFkExMqNEZUJ92iWsYTuru7ZULni/hZ+rg
X-ME-Proxy: <xmx:MLMQa2HBtjkmm_PZ1Jg86jrb1QerznnWHxbKiJNCO4dc0prjfUDe3A>
    <xmx:MLMQa7lxHsnXe61hOLb7uVJ9anWZUjqV19zFVZmNzZrQ-ro7w1qdlA>
    <xmx:MLMQa7KOWQJ3ikIkt0ZFNHZwN2I-nKsfEnFP5kZJP1LtLOurPV-8bw>
    <xmx:MLMQa0a3bG3mX3YTYg8HxSlisyr44kcnhS2fRLLVqrq_4FQZjpXDbQ>
    <xmx:MLMQaxMr0nabpigQr4hVR-o5w4jyCus1Kh0dOJHBUDBYHLVzstRJl4x8>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 19:09:19 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 5/9] vfs: add some allowed open flags to vfs_lookup_open()
Date: Thu,  3 Dec 2026 11:08:00 +1100
Message-ID: <20261203000848.2986775-6-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261203000848.2986775-1-neilb@ownmail.net>
References: <20261203000848.2986775-1-neilb@ownmail.net>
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
index 87be2fe561f3..31ff5c07becb 100644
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

