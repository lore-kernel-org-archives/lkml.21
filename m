Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269932;
	b=P8Z3t5siv0195ZV2PsTBWAFPwvEHNfqT3vWHce3SkvRG+zexlDPZngRNE1U8+JHfyeL0
	 ECT3QEZZM9rfrVKfKQ08waHwxpN5LNgDT65KDEaSxkZ8KYaEPpcstAeyfdqPuWh0dzcah
	 JYjo/gc/sTHbhOXb6Ypu3W2Wu0ghFvjtc1e3C6MC8BwZWGJQvQzWHOJdlFFvFCGSRmuIt
	 XIk6PAbQ4khEiwySmLfd/meILyLEFEfsqHpe8yBYcXxDk2ifm3jpXnGJx3ZsSwgRMenoL
	 YUNANsRqHKU7MpxB+G8QROijW8pW1jc2InxjUO1jWZR5jgEwxcWffDtuDAtGPrJ6M8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269932;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=77sh2UUxY7ZzJrsayaMn5QHpgiIcpiHiE3JB7XUwPdg=;
	b=egEGdlGKHr5s+ST2eDBVp7FsiifRV3IJMYYTzxVhDPyYzkzTVQoUoxDyt4jeomLvkaua
	 9eaW8tM8HUyJN2Ffdhe4X5fMG4hVdTXOO4z63Z0bxGMcw2P5gt7D9prGha2B+qj7rtzwD
	 Y8thfkjbdY2ujHC8GLbjxEZFDAL9AyDM9ivAv2vMDNWh72vHCFotWM1uUNEN59Kwq3oAj
	 EBmm/3I8x8qrckImVdZ9z/xPQecBQX1rL/zCJyuRW9B9PMbPtL7QXQZBCI7GJjiuN6vzj
	 6Zs6IlyEEu+pt7IQ7cyL98moU7kqXrVHuznPmd3P32V8DjkyM5jiencboq/DsghV/4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=UNawgJPT;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=l0+X2jvB;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947BA606A682
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947BA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=UNawgJPT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=l0+X2jvB
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id DE8ED7A0137
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 22:52:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 22:52:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796269927;
	 x=1796356327; bh=77sh2UUxY7ZzJrsayaMn5QHpgiIcpiHiE3JB7XUwPdg=; b=
	UNawgJPT06nxYsDvAOvcdt5i4CuSJEqOJhtn1ncDPIXH1/tUxf0P8CfvgyFyxvzJ
	35qLX/HfpfQlWS0dE1AW4GFGSCTSUxNHndXgZrqQmXTuDRAG85nE1Ip8Znv10wNM
	zA2MWqNO59ivDDGvuyxOzHnEFYnThfh2RnkmL29DZfsL71AExcjCzqANn9L1qkoY
	qp/HwnqMwzL1R9/ATZxSKDE4UwKxtHHoHX3+DGaMC++V0M8edjPcJ4iQ7oo3vIwg
	FrsE7kB4BKGGjDuwdCktk8yYFOfMSFqa6T94wy8aKeymi1poPaNpLK/3bFWr7JQ1
	/hycxd+KbI3nDWoE+DdV+Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796269927; x=1796356327; bh=7
	7sh2UUxY7ZzJrsayaMn5QHpgiIcpiHiE3JB7XUwPdg=; b=l0+X2jvBSWV2oJsCG
	qWoyGFArSAH6a6fms5HFygwciSzL215E5Yz15vZOFCnPeclttTGWgPvM/aJZJ7Iu
	yDr0r8n8/+C8pYcKJX9R+ItKUrkf2/0/YsCVTvAoUS73SVjNeXLg94FYjadEbViO
	ZovW8tQ55ysnqic/fpHom7JMUXJZNHkCVHdOexEl8/lKnjVJi8MKoLpAOk7jaXrK
	TK8V6DJHmYp9uWnqNwAxwJ0vILCoxyrki+HSnSf96Ofgak+9D3JFyWLY+B03WX9A
	GBIOoZ63BncSPYpouEeZBJHCss6Lr278mgVKOqaEslQozzxjwIKn/ktNQ/e50hDf
	UsNCw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796269927; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:h5X6/oQcMagpz++XmnCwDw2+05BicpyIRTsuj8l6WhdbPCp
	JO1rEBtHy0O3PktJYjuzGZ2WlaqPdtdAHTqT/z6GRhlV9WS7Z06QERHYxXnIAh2o
	L4YBcnpcKGeVuBXET5UsNAwFG6WnxzogtA0o79L6WZIaEFwEAiVzzcHb/i/k53tx
	vBMVLgGRIJZcDmHXoN6qB3m1M+svrvDlMFn83xu+HgLkWxmNBn971X+eUFjeH1E9
	ClZYfosTDqwU8a5O1gnp7F3bn3tuIyJZ6cQISUXt23KZvsnjvwSARebGORJYcriA
	cSpUvwuj8T2TOqIHA+7kXSNrNJNkuD1yNEOS+yg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:yotcbI0slKKJ+QRYtmO34SOdSrrf1tzqIgnom7QDDXY=:jdsT/37j80ZOTwEWpeNdFeDWsndt+nS0sRnrldQbg1Y=;
X-ME-Sender: <xms:Z-cQa50j40vCgjTDM0qEHgzmfK4j2TihIEFCbzfaOYrzV6PoVy5VKQ>
    <xme:Z-cQa0dxwiTqMhT0O_krdi8RCQTf8wkMb46UJVUOJ5yRgqE4F7Ef0kZJsuDx8bL5X
    NeZERQNPd0Q9UaOith-jw7pkUozHmJs37-XBKlBesqHZ6tKecc>
X-ME-Received: <xmr:Z-cQa3xCsoodL7vco-5at0EWg9Yqg8gR3ZDG2Mzd2ix-kkCqsVPFSox3kscOEPOBOdQZqJvn8ig6KWr9D3AN-e4BtFl1MKo>
X-ME-Proxy-Cause: dmFkZTFyqI9zkowXNE1eK6fs2A2k27GiUePcLEwQ3vaXD34wFLcjjnNGs46JOpjpgh6/43
    KyQdtvR1sT1vOntwAxwvYJeelKadX4Ct1JsI8c6u/3P1UyrxQjoOLBAEJcPRvkR2SCqcEr
    IIXB1QRQp8doiBrkIT6RMdW6BggL359LTJLri8E7pmaOwFpFNq6BFOKuEICWe9xsL8y8xb
    HwZDnpKYtyutasYneIrJDi1KOq6V6bUxzC6Y6nJEpp9mIel15PRrFnLXKHINtp4kKWRub/
    Bx8vzKK29GDr+21boQ/30B4Q45ZazgwYPbcaIucdoKYEGwhrezqDH03CgZG1fvn9Zbb4kc
    YOrAYwXlkc/f7CJRB62Cv1gcQu+er7YDmvlGdFbKGFYTp3TQ8DIL/t8qol+kUDShfSYkfI
    4PfDgw0783+yDYuKR6+8h5+TS/LunqlEArvhPsVztoULwOpc60RGMMklG9WOnnOzNPM2//
    6koE+BfS8oKq1qctBz6kSkfc618qOwzd4ULmevDsznTI/rxPxFLKaciW5K1QM8C8COM7YY
    14TRpkUDHUF4oeOQ2TkAgML7t/xUbGTlxB2r9qmyy4OveJwunwzDEGXjhSGKep/L5AZ1Rd
    V4PQ+HH/kFI8/Xo58/RvTFJgtgpkf+ZAjGqRsL6EURsReb+r/WEPYylg2g5g
X-ME-Proxy: <xmx:Z-cQa0xNfE6g4rK5lLZHH8KszU16YuirXURPlDzVda1Y_tACfuiWlA>
    <xmx:Z-cQawYDbm3grF5TcPm-cTbHu4mDV3BUuT6P4YRPFnhmf_9ItADLeQ>
    <xmx:Z-cQa127rzXdtX7oPs4nUZCfjQDOiS755NVeWD1xOYwzKhgIg-WS3g>
    <xmx:Z-cQayfTTnB5nKiLzgd6RUhMawq5Eb52CklOBkGIVufvpp9zxqQOhg>
    <xmx:Z-cQaynrun6vhENCHNDeVb-iWaRI6cY9pmNtH-TJLn1IVCZH_QlxozSM>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 22:52:03 -0500 (EST)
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
Subject: [PATCH v3 6/9] vfs: O_NONBLOCK|O_CREAT open shouldn't wait for directory delegation
Date: Thu,  3 Dec 2026 14:43:08 +1100
Message-ID: <20261203035012.3171433-7-neilb@ownmail.net>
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
index d46f157e0cfc..11e3e1bee05a 100644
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

