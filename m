Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761454;
	b=lvvBd5sula/PD3/Jt3x9RaoVqmNynBD5r0tkPAcCcyFUeT6gea6RN+Rwg6oOl2Idr2MO
	 i267QLU89BEGV4zCCHzbLhNxFpL1s+3oQU2OojDKNxKuSkMdIWQ3/xLentZa/ERLFlpxc
	 DELruq/DSxTY932dHuVZRaC5nMLDR/IkRk64e+V6viQYbbyzzVlYaIczDxroGLGYugRXH
	 X+SipVU8KWFXLqItc6PkBRdhtycX8kBLI7xYDS/QgmzILdkFOlKBQvAFsR3ueNGwkcE7b
	 LbElf/2gfoXi0Y2G4Y9W8D/qaCHpT4BxJp2ykcs+48cvu8qO6mzljCXYZqtr3Gd6bFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761454;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=vhC5fsQg8d45Bifcf6O71h8hSOeLuwv1nI5aMDxT/f8=;
	b=katiVGV9csrKGyHz5FotXBmmCllZmkITngdMW9T7RK4nssudgcHExhOfzaRzk+Uazj4b
	 70KS4E5M1TsBb/79iO7n5Ilg55gL3fLaicfI9t33NNo2oqRKYam1mKptzvkyJrZa9RZgP
	 40+4AgfLaU/naGm9Dv+2mpeVlD75JMDL5l6bULQnZKnrlq25C7p6maPq+AAl6ezUYL14Z
	 0cCKAuuiusWTl9aNhw7GnRxwftH6PFlcQ11pQj3/QA8yUBrxuY3vl4zQ6vascMCqmPyeq
	 Skw6r995Oo5Q4GkKQaV5nHIeBjWiZagT2TzaOrVCTNeuzxbD9djnrI+9XI/ytZHaOmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=MpKs0Jwq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JKaFYNCe;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC9C606A682
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC9C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=MpKs0Jwq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JKaFYNCe
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 89C841400156
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:24:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 15:24:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm1; t=1796761453;
	 x=1796847853; bh=vhC5fsQg8d45Bifcf6O71h8hSOeLuwv1nI5aMDxT/f8=; b=
	MpKs0JwqYbynNkmAI/JoSLnSkdxDUQEPa4rkz1sEsEF+urERLfzFewJV5JXl1RKi
	BnheyQTIeS3D2Y2TBI8pASgw1HpHvfDn7qD339cL38ilWR6LfGkRs09+nEJTjfYw
	0bnU4ldg++uRdzUgTMEzBck0QUSx5v6bFo84NmOOku2Y2gaEgYHviK1prczq2oUW
	3PImvGxrXv3QJG3FGsLQqx9rNU14mn6y6nMlO7PkfH+tqBPa2vgSvIR8yO06o60Z
	wCZuD1XLGqO6yZAAPBJ092MOQo+T/7IY65cYGD8s/F0+L1ftgojagwy0qaUYs7Ur
	CS/IqU/IO3xoWOgTlVlUGg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796761453; x=1796847853; bh=v
	hC5fsQg8d45Bifcf6O71h8hSOeLuwv1nI5aMDxT/f8=; b=JKaFYNCexBrLIDAHA
	+1gDMYxd6tu2A+9YULYZxOfo+j9aJcvH4uFPa/Okt2cM8py+akYtCnfYRrRL11na
	p+yBMJjS10FJJMGcKqw7GSdWLF2hSd8pd0KECYLoPAiu3xm/Qq1GN/LoTPWZyJKQ
	PIm+RegcPk+rRcf113IcaDKHCuFSZgroKhghZ0quv+e5ycn5AW7dfgx4l3Eznr/o
	HZaygZPqNXJxhBSalX8HAWY1jOFn+iLillaPOjZUjD78HmdQqti2UXY3PubW711j
	rb7LQo9Z3KA4/jkkgIQsiNIpqbMU4O21nfgOdad5MS1zcrLfVb5ofvGqkO137HuW
	GXQlA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796761453; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Ai3nXonla+jCzr4gILzHp5etXX7w3vhjkyw0yTis8+HGCsc
	Zc90Yn+qwn/WCsobqEyLn6GmLFyxjBSyfie2CDMZUscIcUQkvpQCISr03weknXPI
	Lc1xYksrB0vLj7X9BsHcc1QOK6NIuy4fdgDg9gcrR3dQp8qk412RCLRsIceSYvkv
	I6CYbj/dO4ATgXXiFmnJuTY2oWYUHh0ThIylSEylV163x01pHbEw2I3OEeUK9uzr
	LA4wCKXMLVe6ikcaojF8DCT4y78kRsfBWsPy+jQtS0qgSoIE3rq3SwWFdb7/Rhfc
	THrlL24siFuJlB3npHwbe5ZSSuyBXtZfHba+pZQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:7CdDbwtKELokW2yKJPjkhMNSG20ocBv3XqZoEEhT4ZA=:m48h43R0vdMJ5ex7CmVr71oScc25CmsJQRrS0xAhUYk=;
X-ME-Sender: <xms:bWcYa9xWwXG5lZhvJGSGr0EV6AE1FCCZM0miwHQf7B-HMGDxEPusag>
    <xme:bWcYa0O4y6SWecWMPTkMMpa1aTQJlJH9R-m7rSPcn8ezlLR3QFb1Qoz9hM6IEBk7m
    aFJAYcH9FeRVAymmmx_k4Vp6-U4k8Q4RrakHgQ_-3cY8puDlds>
X-ME-Received: <xmr:bWcYa88RMKaPckqjlObFhamI_kfvuiUvpp972BC06h-wDh2gZwAXhH9EQ7aKrFrGleAYAsDtGTQaKX2OGIT_Gb3wYB0rg8U>
X-ME-Proxy-Cause: dmFkZTGRy9WGKvAlmVqQaoLup/8eBtpJkR4PfhC9Pr4I9kSk/JdM/c3G98MlQvWOlr1+/n
    /11ujvImDw6lthrUPUUHPcTbUbSSRYR8dU6FCUnpG2K4L351XM1bzlExVxl8zphSFcueJm
    dtEp34NKJWbUVQlUeFR0XY+HIZ04Sto8D8YtxSKCifUeH7J6CWS2rx2R4/y9WXonQj7fGi
    1h9DrNsejN/+No24KrHEVIbjF583foMUFu3wiWmK11QIxH9BSuBfF1QMmo0fA0mbngoN0i
    NhNETSZyOZCV0BcwGQgt0HeAhJ4MlBbOcuCJ2DPnc8/SnLVeOhAcHmFcNfuUvo2w3JQvD0
    Gs6TKC26TAyjy3GNdOj/fJcpa9QBBjHtZzBIHFTBoVgTrJgRvn1fsaogoCLyL9Lsy0Mryb
    lSi17xF8FgMS4Lpvv7mnG0ckiwaZjn4zZcU1uXGtgoiFAd9AWCS8P+AXagMHvyaQhmEOvH
    cai+7DdX5IO/y9hwX5DDZX74Y8wmJdPJLZ50gDh7BUv6RDpPWwFeNgZxUespMteLXiccH/
    c6rvjhIJcrVWfeLG9otKIAvrwdXe6zyRB8dt/h0uraBgYJ/3HhooR15q6X0Bu0gtWAj0u7
    VGHJW+9MStFFAiPgoIktAZI4pe38H8M7CezcJgUykm07bk7IOI4SHH19Px7A
X-ME-Proxy: <xmx:bWcYa0oQwUcMFBqfFZO2mjIaIqMlDOjyUEXT1cIMa37qKQv6JzfR6w>
    <xmx:bWcYa-5gM9NHTreh2Xa7tpqwLV7W-bOd_BWi6kb7B7vjDDCUcIh9Lw>
    <xmx:bWcYa0MGCZdzvSJT8N0-HzSOccAOoCq8BD4BWOl6uOpsJoz1Un71YQ>
    <xmx:bWcYawPmOlmN08x2zk6X_G3-dJaSEVHcsmqKZckUuv9OadYg_uUU8g>
    <xmx:bWcYazwGoj3vPy9X_xdyE9xLaqBIQF0RQW6HCv0U7Q7V4uDhNCQ1EDVe>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 15:24:10 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 1/7] coda: don't d_drop() early.
Date: Wed,  9 Dec 2026 07:23:04 +1100
Message-ID: <20261208202401.4038405-2-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261208202401.4038405-1-neilb@ownmail.net>
References: <20261208202401.4038405-1-neilb@ownmail.net>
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

Proposed locking changes will mean that calling d_drop() could
effectively unlock the name allowing a parallel lookup to proceed.
For this reason it should only be called *after* the attempt to create a
symlink (in this case) has completed (whether successfully or not).

So move the d_drop() to after the venus_symlink() call.

Doing this also means that if the upcall that handles venus_symlink()
happens to look up the name being created, it will get -ENOENT rather
then a possible deadlock.

Acked-by: Jan Harkes <jaharkes@cs.cmu.edu>
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/coda/dir.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/coda/dir.c b/fs/coda/dir.c
index a85be5962e62..b47299527b65 100644
--- a/fs/coda/dir.c
+++ b/fs/coda/dir.c
@@ -249,13 +249,13 @@ static int coda_symlink(const struct mnt_idmap *idmap,
 	if (symlen > CODA_MAXPATHLEN)
 		return -ENAMETOOLONG;
 
+	error = venus_symlink(dir_inode->i_sb, coda_i2f(dir_inode), name, len,
+			      symname, symlen);
 	/*
-	 * This entry is now negative. Since we do not create
+	 * This entry is still negative. Since we did not create
 	 * an inode for the entry we have to drop it.
 	 */
 	d_drop(de);
-	error = venus_symlink(dir_inode->i_sb, coda_i2f(dir_inode), name, len,
-			      symname, symlen);
 
 	/* mtime is no good anymore */
 	if (!error)

base-commit: 4843f6873f7c4835e62f2c73ba0fd538e57a2f22
-- 
2.50.0.107.gf914562f5916.dirty

