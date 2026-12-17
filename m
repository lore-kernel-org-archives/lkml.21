Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524029;
	b=XjQm/t636Z+MZAZT0qy+4zkSle1dRhWvZ6mpmjHeR/PpE78V590yUm17IIndrR8YSsxF
	 Dt7iF9COZBRjWUfeACPoZV3XxIw9UbSJm1GuQNbFBaP+DErjBsJBlrUAImgkoZNpLKk5k
	 IbVOAVNt9nDBubn0tcTT+MNjuQyxFLVCMw4MZPuVhkJhYom/AjFalUM2WxJtyl+HhHaJm
	 BqAzgF2HsxRR8mcMkbftuMnrlgpOrPBDY8wzOU21noP6pG5q0lIOhY05YyWdPG16uRDjX
	 xCOxdq4CJHTAIxIEFe7HYyazMNWKpa2dPeCOL1/YoMnQzvvmfN1Zh8i0ZJAU3fYQFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524029;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=neuqsJdXlhS/yJiqh8btwPU4tK+16Zi35ahHScZ5DjY=;
	b=NUQjE4wUpMnjVu4vS4VHdiXhyeBvUQ9/jPod7KoiyepBYrfMtrajZqQTOq5ppOoGZhaT
	 F9K1GwZb723TlB86GSKBOTHHFlEb4QV4Vu5g6EaqDFVG6HX8NgHl3LfZnBcgeo3zlV/21
	 tyGOog/s6cvn39+F+jFaDcvQHaC4kYchTcgwwR8eFxyFyAagezbozSNYIMOlc0QTUb9uZ
	 eTVlLrS+nF/PbHfhz3OhpSdL9SNcbK6Z9IQxnBIllHGn6cPybCGyJ3ZpQc0QvPWaMvFJU
	 DG9uSVTc9jWT+FMGYOAqr1SRSKRNS44b7IHNrTbIwdvUsXAW+fTWk/WvDzKwlT3exYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ETgvJidM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RSnyI72O;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46F7606A69B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E46F7606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ETgvJidM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RSnyI72O
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 746101300175
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:13:48 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Thu, 17 Dec 2026 11:13:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797524026;
	 x=1797527626; bh=neuqsJdXlhS/yJiqh8btwPU4tK+16Zi35ahHScZ5DjY=; b=
	ETgvJidMmGsvchhpqb4X0LAHjsStTc5g8DHaXRoFzhjyOMUp4PQL1FV21TuWp8eK
	wuMaAPz5Dt1GD6xcJGMHBH/EkKvnoVVDT/geWrV1pii9gTddyuk3GMnHYJMk9PJr
	+60jmB/JLhkmJANTZWuYSIuGWsbEh9nblXfuRzidOFSToKCP3/7VbIbVtIoOjHGW
	adjJ9BpaNuHOLM1CsyAIG/UUD8ijfGu2bFilYiUb8X9rIS31ci8vgjpWgqJBNV6U
	1joehWMPEHzJUuC0wFUejp+MTNlcbicNLnFqYSQMppuWxTPnLV3xRHA2LoxOM3tL
	wMy6QPURBiagZKnbVBJ5jw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797524026; x=
	1797527626; bh=neuqsJdXlhS/yJiqh8btwPU4tK+16Zi35ahHScZ5DjY=; b=R
	SnyI72OH/FxLbXoVan7qmu1qsdsiGSpYnm8WSk2WFNoACFrUKqQfuSRUx1FEm/W5
	Ob1zuEMsHbgvOnPq07DMsJH9J1LBIIUM50B4GMIoWmQa071Lvf17RoIrw7qcTnJu
	cWCWAyj8sj7pO+TycI3QSCA9JARVyjcX+it1LpiYv5KgkjgU3bI+kByNEfX+OSKJ
	5dKgOswAku+r3fcKVN469ueNYKLbWVb6BLrx56lXGZGilFJlOtYKU7JqxksJty2e
	PvCgh8xNtcAOMBdARop7sirdHvMJnz0om4pYTAXJzfSx5dBGREPmetWUL/zTqlJe
	gIWRR2hL4Did864vwJjcA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797524026; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:P1nJJd1TdScs4poYu7qisJRVP79OrN3prBjhZLCitvjIrmU
	r++ALfBDI7kWnsgB4luLmcpYLtW0PrcYYVbCczQ4MP7OSXAuwoPmA2a3nTrZbfwu
	v2FuGYPa0JszJUSU8YduTfgnwOdGlHBUptv0T9vJ88jBo3Pt5ePIxXw/wwSzXSix
	bLwpOQ0XqosTVMxpHZKaEHoaSJHdOg3b2EeNsHj6mezt3z84uIrNnmq5kkpbN84+
	QwB/bR4FlyOc7CqNkQ63jmo1emmNfuNAfS/TYsMm2wCmUFSTCOQ0QHw/vjIqhtpF
	28PCJMapR65rvjfkjUAm4McShM6Px/q03Fydp6w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mlOpuKu5PrMfNGvFXxtQYGjjLq0QM2VdlM5bu/bBXIE=:90LipAlT2xoCx9MTXyyC70ZC4vFQq1nnt/mFCQ+hvcg=;
X-ME-Sender: <xms:OgokazfwbOzi_ZxwQhyukBEE6ek-eLHuWgEsA_dUJ5jpF21HoyHTCA>
    <xme:Ogoka0CFdoreVe1khHG9Lev5VPOmDhFxZInse3qgYIh5PUVBx_Tthd5NZUzhhAuNY
    ZQBB0gcXlDvfHR-gxxcXLlsdcP2o_6o-HTAx4CX7D04OANjG_LFb0Yd>
X-ME-Proxy-Cause: dmFkZTEUv+1XuPXsfnnHB9JRFYkmC9bY+cHHMzEjGIgIRVkrJcXhoLweCWVfszjuKm1j4E
    PFaIg+O6CYZVJYNuPuZHa5wE14+a8/malyBShKjHydRdVjnr6kzgcUcZkiznnpeiOtKrxy
    HmPRRc1Bca7sJE5l36g1rr4fllMpEyGKqvGzjPLpCf+g3iQUMyNYU/O/3IcLPKZiCmWXXU
    w2ZSdb56elZnVtIgB/E9KpRkzh41ef4PjxNhbZOwkv7cd6/RDtFyNhiUpHFyBXHMjQ/PbS
    /XRrchhM06HEo5fH7dIFNGlMkLWtgfy895F6qjsQ26xmLYKb8qO8awybonzG9g/z++TOYv
    0gcytOB0kCq68MBUjS36VM0DSn6l2Jfz0utvS8HEgsV8ZngiaAs2OkfpIfLpFrdTt5UutU
    ywPHJEuD2lqvsDv7oI1NBd9rgH7I2quCmYLHwZcoczWWaYG9yb1EaVl/ICyYk0srfvVb5E
    9kkBsamh56PD+L7SaI7hJ3ROR0bMWnx1AKoEAsD0YgmP2vckCGr6lnS0BytkIZDB6OJ4oT
    pQCF2YpJ+421R9W22kAV+NUKIcDOx1KEUaJKatUKL2dv76orB/8MO+v1Hbp8OADd37vEQm
    45nfoouJpdHYrUCrGinSB1VT49Z1iF3J4mntHCqz/JGr06HPl6lpwAWvwzGg
X-ME-Proxy: <xmx:Ogoka0arx8U2Fg2ocPTlTfVO9xGY2q_Z2YEn8MGePuMwdM3R-XEcnQ>
    <xmx:Ogoka0kY7WIbM50eV0ukHwrh0TjfxtTknhgle-6-l9SU02qVDg4yQw>
    <xmx:OgokayV1e_MzhtJfxBdzabnJtjAwJsCbsdBYsGG3uOk1wDg54FDGnA>
    <xmx:Ogoka-JdCkm3R_SRnzLfVu5e-euHgubL_uXS2niLrgXBNdie7fjPHA>
    <xmx:OgokayaaSdIjoOE73eTVsyCKus_Ila05KuCfyZGU2MaEuP3gXMq4jmsq>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 9C7EBB6006E; Thu, 17 Dec 2026 11:13:46 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: A9ZMF3vZ4Uro
Date: Thu, 17 Dec 2026 11:13:25 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Miklos Szeredi" <miklos@szeredi.hu>,
 "Amir Goldstein" <amir73il@gmail.com>,
 "Christian Brauner" <brauner@kernel.org>
Cc: "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 "Christoph Hellwig" <hch@infradead.org>, "Chris Mason" <mason@kernel.org>,
 "Chengguang Xu" <cgxu519@mykernel.net>,
 "OGAWA Hirofumi" <hirofumi@mail.parknet.co.jp>,
 linux-unionfs@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261211-b4-ovl-containerized-sync-v8-6-38df60ef4bec@bacik.io>
In-Reply-To: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
References: <20261211-b4-ovl-containerized-sync-v8-0-38df60ef4bec@bacik.io>
Subject: [PATCH v8 6/9] ovl: keep i_nlink above zero while the file has a name
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

An overlay inode can have a link count of zero while its upper inode still
has a name.  Two ways were reproduced:

 1. i_nlink is lower than that of the upper inode, and an unlink finds no
    other hashed alias, so ovl_drop_nlink() lets it reach zero.
 2. A fuse lower reports a link count of zero, and copy up keeps that.

So far such an inode is evicted with its last dentry, but a modified inode
is about to stay in memory until a sync.  Until then a read-only remount
would fail with EBUSY, and link() with ENOENT.

In the first case a watch gets IN_DELETE_SELF too early.  With the count
kept at one, it may not get that event at all.

Fix by keeping the last link while a non-indexed upper inode has one, and
by setting a link count of zero to one at copy up.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/overlayfs/dir.c  | 9 +++++++--
 fs/overlayfs/util.c | 4 ++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/fs/overlayfs/dir.c b/fs/overlayfs/dir.c
index 8fec18dc5fc75..f1c23dda2f06d 100644
--- a/fs/overlayfs/dir.c
+++ b/fs/overlayfs/dir.c
@@ -926,7 +926,9 @@ static bool ovl_pure_upper(struct dentry *dentry)
 static void ovl_drop_nlink(struct dentry *dentry)
 {
 	struct inode *inode = d_inode(dentry);
+	struct inode *upper = ovl_inode_upper(inode);
 	struct dentry *alias;
+	bool linked;
 
 	/* Try to find another, hashed alias */
 	spin_lock(&inode->i_lock);
@@ -939,9 +941,12 @@ static void ovl_drop_nlink(struct dentry *dentry)
 	/*
 	 * Changes to underlying layers may cause i_nlink to lose sync with
 	 * reality.  In this case prevent the link count from going to zero
-	 * prematurely.
+	 * prematurely.  The remaining name may not be cached, so ask the upper
+	 * inode as well, unless one of its links is the index.
 	 */
-	if (inode->i_nlink > !!alias)
+	linked = alias ||
+		 (upper && upper->i_nlink && !ovl_test_flag(OVL_INDEX, inode));
+	if (inode->i_nlink > linked)
 		drop_nlink(inode);
 }
 
diff --git a/fs/overlayfs/util.c b/fs/overlayfs/util.c
index da704878293c6..735707768a65a 100644
--- a/fs/overlayfs/util.c
+++ b/fs/overlayfs/util.c
@@ -595,6 +595,10 @@ void ovl_inode_update(struct inode *inode, struct dentry *upperdentry)
 
 	WARN_ON(OVL_I(inode)->__upperdentry);
 
+	/* A fuse lower can report no links, but the upper inode has one */
+	if (!inode->i_nlink)
+		set_nlink(inode, 1);
+
 	/*
 	 * Make sure upperdentry is consistent before making it visible
 	 */

