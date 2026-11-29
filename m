Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795988015;
	b=V0wGakBxzFWF7gkHuaWnXXNB91avfgat72uJUOPrnmXIEsE99BtiXQlqUIvFOdVqvH4a
	 /j8DytxzAzpfLfhKJcCtaI9GZvNpS14phVY9XcKU5JwqCnW8XhSx/N/6qXmcUFT0MsFnu
	 QHD4nRfqXbzZYMO4m+yqzVqjmJ9LEp+cIIUy07enco5bk+QyK8GSY3n8R049EanAzHTlm
	 QI14+5EiZxk2LbYd5LGiWk/iJNR7rBJy5TkjGcP16bmIPzBEZUJvGXmdLoXc5NZkZIroi
	 Ebx3fng/P2w2Rz7e3qN66bTHYm6LIPmjUMIaxdxbVaMpmB2nwPwUYHQEwhwcq6AyORA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795988015;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=C7sWl1wG48MQ07r4zoW2vh68HNiuHxVXcgb2L1fNbYE=;
	b=0cwUWbPlxhl+nNriognICd3iB0mBo7gA8kvvjpinL2QvGv9APV5cPU9UuaBxZwzhEFGj
	 dwappslkSxpUG7N88jKq0UZ69aVst5yjm9gDqgHW1JTMl34HsPECM+d1qF5Et2SYVTCHk
	 7fAJ5qPqu4h92PT27kS/aP9MDPnUAjr/NwwLm///LJ0zM1ahM0pPWH9LMu64ne9p2ei5h
	 29ibqPXOdNQnQ3IBcte5ZNipHNcDgcJmRgv35nW9lhwok79gJqZhRweN2b3szdHEpAuoa
	 i7LNYO31TNG/Pp6924ppvkc1Hr5oFn/9XdQBOY198OkTDkJ0kcpAp+To9CV7uiqAn6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=G7iXclfu;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hVn3aGmI;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73222606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:33:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73222606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=G7iXclfu;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=hVn3aGmI
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id BFDA97A0325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:33:34 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Sun, 29 Nov 2026 16:33:34 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1795988014;
	 x=1796074414; bh=C7sWl1wG48MQ07r4zoW2vh68HNiuHxVXcgb2L1fNbYE=; b=
	G7iXclfuxafn2XpOV7Dbq//G6XLWNFf9KZCBRsZBP5sBVfdZaV+V04YXxaUzg+UC
	ud7rdtiaUPa62odMMcuGEqlU5WB/N1Jo9xzJItdWmCGW1McWkLsBePeKYSP2MfLe
	kxm9BNoDMuv+HzgsYTYgHgaPJLaUIitNZL31dmeVX+9wPEO3W4MiTcHpCeAzPX4t
	B2OwlpeCEXvtK17kKxvXd0vGJl6sKoWWfn71SQHilJP2oCLiBZ4T2bQYmpcYWYje
	/AxM3y+IewPuNuP3+iunzm5vgkfb/lR5rZ8vcVd538p7GBQyhx4xuJnyUzvsKi7x
	ukkcAq9nZZyy9JusBLEUpA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1795988014; x=1796074414; bh=C
	7sWl1wG48MQ07r4zoW2vh68HNiuHxVXcgb2L1fNbYE=; b=hVn3aGmI5ipPSdOsY
	VdTqZQG3BeErfzqucSePrHU/4Dxl22bhsjI/nacPi6fjnZw1JkJSn1Xr6qu0d61o
	BN6qEAQPiKHcaWe3f0PvAgHk94wj0YuBCOjD89QZgmG5XpfCDHnZcbkrjm43Ie5e
	vSM3TRt6YRgflgJVodOdCVkDXAh852KWyyR6p600mxgva+38yJe4O2WPhCIN3TB2
	nxXuvvWamy+KRTy40XXeHQw/FaYphTJoX/tvnxDLyzUbU4OR0Z5CXEMcV0x4HvC8
	uBesEe79jynS7T3O4PlqIr6jIlJ19nJFo6o5bViPLG0yhWi4i14mfu/4hkpkUMA0
	Y4CEg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795988014; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:AJ4q1jduVekqXMxuIKuhSKLI2w2xkFZux/Vi8dGSSzL5YQh
	1JxXG7z8qZyXOUD0lZYQ//t0R9gXySYT6Cb9wx3LFMjPuurIfollgRzLf0pIhw6g
	Hpcm9NO2MYaK+/d0epOLOO9Y6bh51gpA5u/I6Zm6sbpCwFQplkiyzaBKtAFZztEo
	Jpp5vJnwKv8g4hntwLtG//nzqLy0YgMH+GQee/P2slCx1c2C0Cq+wmkvrY/acX2d
	tB2wq1aJs8Cr3FHpWDBwXJtONA+77DjjK3aDEIXDWA7adbZZ0M7Dd3R7Eekzq6tC
	AwlimrYnLYBGIGalFsy6lV8ioq2+rS+SCyU2USA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:EGRior0Lbv4Qc8wjlq86jPSQZMfg5nX/Ts4WAMtSm6I=:Xd1WqezOWR4RGPff0oXZeRAR/TSzcmc9gClT/ovY9uY=;
X-ME-Sender: <xms:LpoMa9rr1Kk4HE3mzU2NltegMoCo9y7J8GlPgcRETmPI_EXhkkysmw>
    <xme:LpoMa2mlaSlmmWpsdqKQPqcaviTQeB7z9XpPCBuKFp_UT15ZVtultq5zRuvk3KBkB
    3ld6eRQTeosjsBwkE1mF9i-8QBh6JTE2ZSii2zbA_FHdyiSLw>
X-ME-Received: <xmr:LpoMa_QVU8mcdvURYr5ZcOlm4KLE4VyN2B4TiaI7KB_FWPFZ4CI7JHdc3f-EVXFQNucl1C_g2JPF7htmh5cS7Govz_mwVYg>
X-ME-Proxy-Cause: dmFkZTGfp+6UBLGiiDzhhvWZmQgOIh1cOq5mJlXMIt9t8f7mgPkw9O54UqDYx8m+G8xM/o
    Glp6CyspmZznXyFFGTCiv0+krGDh55+K3LA9NTcd2lLQv7PKNzaQhv27TLlWxE8jja9yt/
    eWlUFkLA5Mr6taIlfz0dk/M2LK2EBEcXYVypLDPkiTTWLeGvj4LSG0FLNy+RdJxiQyRXZn
    Wtdviy/lwLA5MUDNqsONoZ0BA3L1qr3jXexL1MpEbyY/vX4FIEohn710ZVd5tExKi7b4rL
    GDdjuLOQekOyngfsMy6xhvW4PC8qoH2NEz/5pIsvLOSQuF+h6FUmbTSUtapjYLQKLuF1Cy
    Lej1+JzucpDtiL30zGnIrzNnfoJlKtn5z0qMA0B0JOl+T958LYQLid/oCnooLiUn6VyEm0
    aTOidzxQMZhugl3smenzkU4JYnPjrRi9zrWDJYvhSfc/X8lSioRtR5avpE4EGEx4OpQBAW
    V1uDT+HSOQH/Zxgxl7yOKAJ+X/G5eBybNgi/o73HGG5KKIcQAW/dxi/Kvln7ZEHmEa4S0m
    0NDzPqkpH4vZ3P/lhfvXE5NrR4s/V+gtlq4WzJGsgyKHxhI+iC2f88+N+W9+6JfjXjJU6i
    FvcUZwYhwwPd/Eu1hsyizRnQdIjFTKgTWJOLym3/gR9U/RYsMvhuJRgUVLFA
X-ME-Proxy: <xmx:LpoMawDJv1eQkQKpkzEWh8sTyEnCbGDhdnPX03tIPU3TMq49yxoclA>
    <xmx:LpoMa3qJnRE5xGm6lijcDYf9k8YYy_Yxnu7JAlAuLARlD1kvFtO63w>
    <xmx:LpoMa2j84A4lrrKX9cMK5k8tegjkqNEYcZqw53R47o9chDqoPCOGQg>
    <xmx:LpoMa8wwvYtgEeQyjb2-Sc4hR1U1YW6G9KGD3V-d9gfhW_-7mpbXMg>
    <xmx:LpoMa8ESQvoEt1SjrHjMH_XbfT3W8aBpWqu5o9ab7khhioOuKTzu85sh>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 16:33:29 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	Jan Harkes <jaharkes@cs.cmu.edu>,
	coda@cs.cmu.edu,
	Jan Kara <jack@suse.cz>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Jeff Layton <jlayton@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-kernel@vger.kernel.org,
	codalist@coda.cs.cmu.edu,
	linux-fsdevel@vger.kernel.org,
	linux-um@lists.infradead.org,
	linux-afs@lists.infradead.org
Subject: [PATCH v4 2/8] hostfs: don't d_drop() before d_splice_alias() in hostfs_mkdir()
Date: Mon, 30 Nov 2026 08:21:38 +1100
Message-ID: <20261129213259.2837044-3-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261129213259.2837044-1-neilb@ownmail.net>
References: <20261129213259.2837044-1-neilb@ownmail.net>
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

hostfs_mkdir() uses d_drop() and d_splice_alias() to ensure it has the
right dentry after a mkdir.
d_drop() is no longer needed here and will cause problem for future
changes to directory locking.  So remove the d_drop().

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/hostfs/hostfs_kern.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/fs/hostfs/hostfs_kern.c b/fs/hostfs/hostfs_kern.c
index 613146e76dec..7cf25c29cb78 100644
--- a/fs/hostfs/hostfs_kern.c
+++ b/fs/hostfs/hostfs_kern.c
@@ -700,7 +700,6 @@ static struct dentry *hostfs_mkdir(const struct mnt_idmap *idmap, struct inode *
 		dentry = ERR_PTR(err);
 	} else {
 		inode = hostfs_iget(dentry->d_sb, file);
-		d_drop(dentry);
 		dentry = d_splice_alias(inode, dentry);
 	}
 	__putname(file);
-- 
2.50.0.107.gf914562f5916.dirty

