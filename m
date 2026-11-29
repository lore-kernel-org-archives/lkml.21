Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795988057;
	b=y1XwZioG0IBUIPJXHOZDJW7a62BvT590bxd0nvCAef2a2Ms0r8+u6OUkSXmhr93ajF8K
	 LqD3knA0ySS/WvDDmSx/MJ8Rd16D36CVvo45TgJkOlcMfz3bp5p12FmxC9xdx1IkFEGbj
	 VkpYWu+dTlpeK8/uxkkWT+1djO7FQhSjsHP0wKhbqlrnYZQo6vvQr1ka2NZKgB2JyQuno
	 FOowfailb7++DcQq4jQqT2vq7IKopnGT3WhrDYIpcqXv6MTktHebb1C3lL5G0Yf9YssR+
	 jYop3sTXIb64EtfEw+1/+bu0tKfoPgKU/qjNUacPGli5TKKk2rpy8BRE5to+Tr8K60g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795988057;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=YlcCPgCkOSVDYgxmDrPsEurjzPzuSiC4XasFv2lUeYo=;
	b=z7vDZQlfS0gwE/+2bA6EFzRNJ2Aq46OsxU90kcDnoAUsV729AFfB5pye+vilVkMMeQOt
	 HGkvb5R5MxO2CeGzgq8xidYNTrGF5CfEj1d5aIpnrZQP0mpEjJWXVvUlldCmguKorRlVs
	 l9MNGNzDK7hznEEnWAcmOP9vEPp3g7DAN0B+6SdS/VPIhoFB2sR4LUdUArih3U/C6RKkf
	 ccMfD7MOoJ8Npk4UQU/M+gRqCCOCpyziwCxKPQOpGPsddkin928ycEwJqYdWrrflm2Y9N
	 gtxlm5H6J57LbdUonvSFeS5ZnOqYDA95blzhLfsbsY6hIt7GLexDTJZpdg/5CHs1MWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=TRIdCTAT;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=IYTQVemk;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4E3606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4E3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=TRIdCTAT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=IYTQVemk
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CC0347A04F9
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:34:16 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Sun, 29 Nov 2026 16:34:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1795988056;
	 x=1796074456; bh=YlcCPgCkOSVDYgxmDrPsEurjzPzuSiC4XasFv2lUeYo=; b=
	TRIdCTATGVWch+x/bhsyy9ZP0do4s2AXmwarQ5bNM0K8xVngUEbasgbIK4jbLxJx
	8wizxadzDejFtQH7c6+wUI1DZsyqKEVOwrfpTqs7TNiKMFLnV+MK6tSOZmOBxWBb
	kT+q8fz+ZDmi1CWEP44+BURck34l+1t+KUCrVBjVCMgandY1w3LOlDYzUBruv8WK
	uCbwVMT5egIQPXuR/vojazschQUOIHqCUo4JJ4wPyaEYPV+Y3+aIlmAVo6X0R+cj
	gW1cikyYJAg/yzXmCgQuaMJN6Xh8v96H4hB8ePgWlOirLsaOFJib2YU+5stem3jQ
	4Q2X+pJUfJOM46nSVbxGew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1795988056; x=1796074456; bh=Y
	lcCPgCkOSVDYgxmDrPsEurjzPzuSiC4XasFv2lUeYo=; b=IYTQVemkuKZvlReJ7
	rmzo9ts+fCovST6Mcg4cCU/VnZ3TDHga/EPI6YKD4Meg0KVKgCx954EOdfvelYg7
	bREatZiRbxb1/McTuPco83m5K4wxShFJrGhJUX60TNIoXnELBYf7yUoCfdVa5xJ6
	gbwDltAZ95amLKhXWtYteKYWMFNYbxAeGCymuuvczcki0Ehqf50BSIczdTH/lEpf
	h8VurICsVPGLNklyQ6kA0DupuPeZ/UL7PKxGcoBBwiRaG4v9AuuHiBUk/q5wqepi
	XxNXfvRmENdI3fT4Nr5to4VBi7PSLn7fcQZ0/4ZBhacoJs2+HdJqZ2EKCglj4vyt
	smXSg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795988056; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:gMtNuZXYkP3xJEmD5fd1pDnHeNj053Ds5JvEZNzJ7fbJ7mj
	5x+UuZOX0zuIgXmEnHDZOoCrvAwNxCyK9DOOh73uhK/0RBjXQXkFdf3nTYQmerYZ
	9bEIvAnEYnYwFKaMv2tObvo7moIurtW26GVGhYCFaqu6xDnLfGM6Qi6Qhubn1wB2
	hKEy9T5Ufduy1XufqyX+Jqz1xgIunWGbLjAkEKYC8B+UPxy1iDeBg82xI6hXTafC
	ogChBD+RpIqk+TJ/jD7d7NGmYALRdZ7s91KhJicTQAdEBWHbMCXvfuiQ/RXHFaev
	/yyahWKXBFlw/WUkziNl1HbQY+3qK5xIiIPob3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,reply-to,subject,
	to;
Message-Instance: m=1; h=sha256:jzo0Fc54zaBhYOlKKtnN8IBAy1xel0wIr1V7by6EaSQ=:/So+TD8GEFpoDZq0kD5i7u1s9U6sGzv/KDBT2jugs2w=;
X-ME-Sender: <xms:WJoMa0PGAPwSXwwf28cH5SlkiQk3CS08ihqan1k3D0z9CzwFP6hJeA>
    <xme:WJoMax76G_PzjqmMDbVpnY65JD2t9g7_d1yISEuO2MyN3qy1eC6S2xBXb06Xrd3_L
    D2f7bebVqyaNUcn80RwHKEer4rftgLYVn7RksJk-uwFWD9cNw>
X-ME-Received: <xmr:WJoMawXFN--qhexvi4llJFO781sbgOuh-NIcEucTYYgmPGlKMsGVd_rT-ZzFhI0e8836W2zV0DlLJY4ICRCNavZKnVjWAsM>
X-ME-Proxy-Cause: dmFkZTGfp+6UBLGiiDzhhvWZmQgOIh1cOq5mJlXMIt9t8f7mgPkw9O54UqDYx8m+G8xM/o
    Glp6CyspmZznXyFFGTCiv0+krGDh55+K3LA9NTcd2lLQv7PKNzaQhv27TLlWxE8jja9yt/
    eWlUFkLA5Mr6taIlfz0dk/M2LK2EBEcXYVypLDPkiTTWLeGvj4LSG0FLNy+RdJxiQyRXZn
    Wtdviy/lwLA5MUDNqsONoZ0BA3L1qr3jXexL1MpEbyY/vX4FIEohn710ZVd5tExKi7b4rL
    GDdjuLOQekOyngfsMy6xhvW4PC8qoH2NEz/5pIsvLOSQuF+h6FUmbTSUtapjYLQKLuF1n5
    /33b5cAD/THrXws96Td4Gl3MrSvwkjmEqGyj0MmhhxZLtQe6+22rXphwhyywg1LEpcIEaM
    yqCxZz8yK7mp15xDAcQHIHhzzOJyZPJ6sMonNvndLaspoWCsv8Wxflk9t9X5wQ+kkrB3kx
    sICpjy/J3vDtgnMlxrgdyeWqI6zpxyne+0ZRw99h0j8sjiDgOnPt13WmMXxfNHdpHVms8D
    owqmjTfr+IgiXrbAY7laeaq7MuX5ZtdHnt/JDDup7PlA3b7wZHQjlKt0aHtQza1VA04bmy
    iWKkm1phhzyAYRApzZywxUTS6vl7XYeSKwTbt9ZftmPUw32jpn5aYR6B3wAA
X-ME-Proxy: <xmx:WJoMaz2ZExFd2Yh6-iUoOVso5IewIUUHSvJljmd8siJXlFuNtoezbQ>
    <xmx:WJoMa3MBoCVT2dqxZ1jF4JVhb82RqKQ18F9PiA3rI8XmN6vrcFsDQQ>
    <xmx:WJoMa23HQ1MQCNetcXFN-gSTg51e5BazHrjqMmnIPeQPl4Y55J0rdA>
    <xmx:WJoMa-0f0OrLbiBB7wEcf5rMjtou5h3cGYubVLsqsaYIRUkd8Y8y2Q>
    <xmx:WJoMa_YcAaDQTU62pVrhz2fBAlKBinqK39o2fxmKUYuBJHUzU3XKcqbd>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 16:34:11 -0500 (EST)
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
Subject: [PATCH v4 6/8] afs: use d_duplicate()
Date: Mon, 30 Nov 2026 08:21:42 +1100
Message-ID: <20261129213259.2837044-7-neilb@ownmail.net>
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

To prepare for d_alloc_parallel() being permitted without a directory
lock, use d_duplicate() when duplicating a dentry in order to perform a
silly-rename.  This creates on in-lookup dentry which will contine to block
concurrent lookups after the original dentry is silly-renamed, and until
the final rename happens.

As the resulting dentry is in-lookup, we need to call d_lookup_done()
before d_put().

Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/afs/dir.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/fs/afs/dir.c b/fs/afs/dir.c
index aa0d83f7ecf1..b40e02143224 100644
--- a/fs/afs/dir.c
+++ b/fs/afs/dir.c
@@ -2069,7 +2069,10 @@ static void afs_rename_put(struct afs_operation *op)
 	store_release_wake_up(&op->dentry->d_flags,
 			      op->dentry->d_flags &~ DCACHE_BLOCKED);
 	spin_unlock(&op->dentry->d_lock);
-	dput(op->rename.tmp);
+	if (op->rename.tmp) {
+		d_lookup_done(op->rename.tmp);
+		dput(op->rename.tmp);
+	}
 }
 
 static const struct afs_operation_ops afs_rename_operation = {
@@ -2199,10 +2202,10 @@ static int afs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
 			if (d_count(new_dentry) > 2) {
 				spin_unlock(&new_dentry->d_lock);
 				/* copy the target dentry's name */
-				op->rename.tmp = d_alloc(new_dentry->d_parent,
-							 &new_dentry->d_name);
-				if (!op->rename.tmp) {
+				op->rename.tmp = d_duplicate(new_dentry);
+				if (IS_ERR(op->rename.tmp)) {
 					afs_op_nomem(op);
+					op->rename.tmp = NULL;
 					goto error;
 				}
 
-- 
2.50.0.107.gf914562f5916.dirty

