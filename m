Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795988006;
	b=CTR+F3fQMgUE68/lIxeFEaEZqKyzDfAckuCqTQrpzFiddqpJPAZIc6uI4p9oBMDEfhnj
	 djgI2ysYDAX6buCO+6CQjlsWC36HkzAx89wMIgXKUuX1KFGo318V+zrYvRDQpBHfmnhzj
	 dfHtLgZ4uAusLu5Qdjae3uvI0h8/x0jJ134kMNvZP9aDTCSxdIpT0sLR6mSqsbox8xPr1
	 bZZlQMS2KsEkOW/E6nICOFTmq79SlhMKQbObDmsZjiLvbuj2fRUEDxExe9XVcx9VmXXyW
	 VASw+kLZeQCdfUQ+SV8EOLTV8FajB6bsNpWqrsfJDg961LR0l8KKhE5a76hogYW0z/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795988006;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=vhC5fsQg8d45Bifcf6O71h8hSOeLuwv1nI5aMDxT/f8=;
	b=LafuQdu6jFbe49rG0umC92xne4j1aBUeC4hRwsYkg4CWNor2++bg/NHwot+R0WzhbDvj
	 Rb8sYt3SMlr6nPJj89ovSsAMx/SzI6jF9+2zBHr3an4RC9npTZVGSE//HvTkBDtLZ2nma
	 4+6Juj94f/9A9mRvhtKLuR840yKl1H8VWzhV/KKsUPDtaWFLkoSkf4QCX2Ulm21LIyUjP
	 350OKGodRkKv8ZtnN29LJSod2Gh1FAsUwJ1KPxscmia7dBCYfOwUqlOSlMxDTc4hbDdDz
	 H9dEXQ6oFWQvOs52+YmEzXQ2Bim6gHQiH4UswXemQnDV/E9yxfZbt2QlrSNvjrnQ10w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=d8vRzxYt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=fgU1rEkA;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA3B606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:33:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA3B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=d8vRzxYt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=fgU1rEkA
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id D8CFB1D00376
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:33:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Sun, 29 Nov 2026 16:33:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1795988004;
	 x=1796074404; bh=vhC5fsQg8d45Bifcf6O71h8hSOeLuwv1nI5aMDxT/f8=; b=
	d8vRzxYtjjXySYt3u15y6yd9tUQ+EZLtkXczC1Osik+6o+jyTYtQqsGkyugR19x2
	brJPdF4C4tcJPZkn9D7bEZwK0jpG+18TaCl/AdunshjJfwpxrDY/NTZAHT04vLTP
	6WW320Gvbz5S17cTyx5OV7OokCaUDJULybihIkuoMRwg2ByDvrtHsbLk7Y0eKwRd
	e1Z06rK0RVFNPpmoEgl7Zq6HiEsT+JpIDkMlh3DWwmONKYFgXsTA9d2I2M/RuVgI
	TQfLFelW6PYEeIMIMA0dPN63g4MMoeMwxHl0cKoPXRj5RevMOkESWnwJxwEpl79w
	v6KTS7ZrqF0jBQYwzDHPig==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1795988004; x=1796074404; bh=v
	hC5fsQg8d45Bifcf6O71h8hSOeLuwv1nI5aMDxT/f8=; b=fgU1rEkAdQDC7Oba6
	D1NJu4suDxjsm5aPB03W2SSum8BiZVNuWpn8+pXpfrj0o6PbonX5RoWvqpV6mq7v
	Yg7tVHnAsfWDthZ+gLCC9NBITqHnY9CGFjkAFLkkMFAKJAYLT/gm162xTxeyU3w0
	YkL0NhZawMcNm3dGosiig+5xejwOVI9sWqMy2Sa/997Sy0zuAurMoECQ122sv1uL
	hI1+a9zYeYsHa8Cv8QutyiCKl7fNYn+/+0cFWTOxeo7AK0wBFESNlpZ40kM4kKye
	/LGCxkuPredfOi5YqgGXsOQYIUBFrT6jyycIOW/ei46cHMjw2rPCnVOQyEl2m7UJ
	GrV9A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795988004; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:WY+VjQ1FY2ggY4zeVLm6jvAiH4YpID3xgTm2ueuNLe+JXpp
	MugnKrq+qv45syQEHcZFxifeZgQZDXok2iAuHUlr4l3UPKfHX0Jt2Zp0i89Lt8hI
	NoMtYoT2T9PdPVQ28ZHcJNcBKRZASSMoHt1Lr2FpIOmZ8BvpwU9mRnKhU7N7LUUT
	V3NcSfgIc7NooL9RaGafFkNirG2BMebyZ/EHcute9Jlfj7m+DgmxVTWVo/9nbZ3H
	aBmg4+3i9tDPUQghdApld/u0Rmkh4eGF6ayFWqV5wgtDzHfD7qSAxs6xmFVEjeSG
	ASgJLeXT5OyFOl6n0ZGQYWYH0oUBusbXR8Pvk1Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:6RXvhcTPUFPZoQC3nH1OcVkLK041cRgcIeRedkALZss=:m48h43R0vdMJ5ex7CmVr71oScc25CmsJQRrS0xAhUYk=;
X-ME-Sender: <xms:JJoMa-FRl4OpHLa28y1UWXdlMCFGJdQSw7XB1yXIBCqF9QixEzjxew>
    <xme:JJoMa2RgTam1yf0_hdkx0RWHR2GnwnyBZOffIYTSgW8RSDV9tfjjRY0AODZAE7f_N
    f7ktF9jNhlMtX73ZZ-392doyLNo1PWP5lpswxhTsKqv_ISpfvg>
X-ME-Received: <xmr:JJoMa9M0q-DQd8QRNw07s3daCgLg1igjmfYMQtfucPf2y6BrtJtE6ZpqQPoDIyN8g7ICeLnWvp9cBYaAdWC-WR2a9tAHL0U>
X-ME-Proxy-Cause: dmFkZTGfp+6UBLGiiDzhhvWZmQgOIh1cOq5mJlXMIt9t8f7mgPkw9O54UqDYx8m+G8xM/o
    Glp6CyspmZznXyFFGTCiv0+krGDh55+K3LA9NTcd2lLQv7PKNzaQhv27TLlWxE8jja9yt/
    eWlUFkLA5Mr6taIlfz0dk/M2LK2EBEcXYVypLDPkiTTWLeGvj4LSG0FLNy+RdJxiQyRXZn
    Wtdviy/lwLA5MUDNqsONoZ0BA3L1qr3jXexL1MpEbyY/vX4FIEohn710ZVd5tExKi7b4rL
    GDdjuLOQekOyngfsMy6xhvW4PC8qoH2NEz/5pIsvLOSQuF+h6FUmbTSUtapjYLQKLuF1R7
    U88+YtkZSNo2z7N2jVrSnlX5ndqKJsEIK3MlGq0HfLWXjr+awRsK4azRNWpbeF5asAwjOW
    EVhHU01+J44L13vDFe4W+v1O06re6d/cLqPXvNxyLnMbADwyjVfQ0YohoPNtpSKnn4fgx1
    bfvcyR68Z0pI0RkpOFWEO47XjwVzmSLSO7sYuT9KfCzMXafi3fc1if2NN+SHEfnd9UH04L
    P4EThSAyQ4xBMhxYzmZXKmO1GOVnNkgZ2kFGNr1zcgzzGTCmpdLAxV/j5jIUAJfM4j20Fe
    0QvKZQgcyOBhqPiJNhZLnHJvdHQ8/O7CJTVk4LWaRrPWCDY72BBe3Sxf0+0A
X-ME-Proxy: <xmx:JJoMa_NHlUsZBrU0T97g3-kM461rfa88RnltMpBbqHdUY2TPPjuOfg>
    <xmx:JJoMa_HolnWDkSxfzxTBqRsY4pGE2Bu7DC8tGpISLldzNtJdJxRgZQ>
    <xmx:JJoMaxOMh9-wPgjdQo_uIlXwA-Jvfbo2zkcjVYcRvj4AifvbEUMQWQ>
    <xmx:JJoMa5v-X8MsrPJF_0UhMS-iDq444bBWJ00tnZWYuWendjXiuYg4tA>
    <xmx:JJoMazxAkJVyoEeJngajQex74ZaoUv_rrepV-B1SiJ-Oe59RH553COgN>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 16:33:19 -0500 (EST)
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
Subject: [PATCH v4 1/8] coda: don't d_drop() early.
Date: Mon, 30 Nov 2026 08:21:37 +1100
Message-ID: <20261129213259.2837044-2-neilb@ownmail.net>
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

