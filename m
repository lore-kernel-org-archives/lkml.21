Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761479;
	b=s+HbmrzKbau3cUKP2XQLaSTp3pFlgzyInqy8/ZxZuhYGGNQuKxWJ43GMWT7VjB5pkI/x
	 T+Ypa5EYdpgmcY1vyVfgl4XDuLuYmO6cKyHSW7MARZPxwOMOvedXpBlxmvuKKx9riX8oW
	 JFFQNWw3ettCTASG5soOiZSFKVM3tq9Z+qcxbOxKeUyr8Ma7DWnmziRUMVuinscQbGNz7
	 SR97drj+u5QxOFvLw0O0EhNowIRP+mSrvx/wyxvlFS1nzSxygHTPRoxLv9ZRz2gG5ZNNt
	 ycFE4pNHTeQH3gWx0VGwzIxtbgn1e1lOLKSB97Rs5NPogDWApi4ZEU+cRsjxUAZjIUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761479;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=sIAE1XSSaugpuBtC9XudmTyyp1ChxoBMBhKsUK4EurU=;
	b=QkfQMcuvxSiqmnTtfnNulSUkU/h/fMFQcN38/X1wfu9W+AIy34d1oySUYJR70XxqWGbF
	 +49PEmT5iu4kyDUFjpiDqLxJzKQ/D97nWWM7AMUasa/l8XQOS+2Qb7IylxSeOnKZ41j1w
	 1IxfM16izw891sVau8Z6jIhwGDYG9RhrHbWPXpIUhiz8+lPZxrOpyFmL8MQKHpKEx1NW3
	 W6UMsceMtBPH8bR8h+P6lptjPAHG06pRLUbvrQJS9F0/qDQVx45PfzWtp02QZOAMcSI4j
	 ozNDwvzx85D3ZbTzTHWGw6GFKWoFIQkLGimrZ3A0jKOpsyxxs1v4l8Ts5djw3c+G5cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=dteyQp78;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JxhWq5RO;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B9D7606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B9D7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=dteyQp78;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JxhWq5RO
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id B31C11400156
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:24:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 08 Dec 2026 15:24:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm1; t=1796761469;
	 x=1796847869; bh=sIAE1XSSaugpuBtC9XudmTyyp1ChxoBMBhKsUK4EurU=; b=
	dteyQp78+ywFoXL0hHcPFba0uTuN6WEi1BqgA0VpJWGy7/Z3ixL2/G6dTCY+Ag8L
	JSDnOm+OtMAFqt/XJ6Yyjt//XTeeA+WP9HEgTPL4dWrCYjaC+4cWATNMZAgMJALp
	8d9FbcHjVtH2+X7IPaHsU5MYhGBIJwx/LELJYFFgqnwfLKpAmQVVN0LpfDe/upW/
	d9VL4ZL8GngFwCYeB7Y/MmVlwrMVOQB9syK8/a3ox89TZT93+miKcrHoPXhOIYAr
	3/nQWSdbpKWU69LNbtV2YFm1RvgAk2KQxl/PK5KkP/dPj6QhbVoqQt4HPZkdCQ5t
	7a1k/ETzjVAMDp4oaVQaWg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796761469; x=1796847869; bh=s
	IAE1XSSaugpuBtC9XudmTyyp1ChxoBMBhKsUK4EurU=; b=JxhWq5ROcI5NlOuxM
	gnyHBKbuSxblZgO/BHg9MxoXWPMzm7SdQSFDKUKCT5QHWNqp1TVTx82L9rKDVhJJ
	6C221uKg/i2vOi46S/p0Vg3CD5bauA6lm84QRK2yCrTsru+SWdT5q+JyJ/3uZLE6
	E3vxwJu54a76DUJb+4wkNtqSBGVViP2E8p6ewp1nD/CJJMCFWWXH8A58Fn05ceEs
	2RjruhZEF4wyoPypKdUhrRgOuG8GqNo9wD0RLKeqvBUGfrVie2QRDGjdYxkt5RJg
	ei6QEnu2LxYwLX1XUdv6FMxW4pH6v7SCpLTRv5bliU7q3hkfvLRPEiJz1LvVBtwF
	VQeqw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796761469; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:SkXUqyqPE0uDVwqeTEvHZ4UOc3mO/URR7In+qG071a4CV2h
	12ukjSB1Qyf23PFkvpIMB5ZeMghiw8U2K1IG0vXw5rlir5pBP/XcQDuYV6WkohFT
	aK6HLS1UENqRxBum0LJK8WfLF8JFm3G4freCa7PwB27jjTOI8K8CZPrKnAkRqRMa
	XctM+VpJTxshS7HbzUZsjPf3ytjWm58x8/6Tx5bUQSg6rsBNF+Pgd1ro6k4bvdTd
	6UFrSsAetA6codRCUHJUGHZ44fUKHnJSP1is7CwD5d/B8aV48SnhOafmrPvttmeV
	8dtRS79y9A+XIvFm7Qgr4u8Y7vSFlysZIVshwrQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:iGjnQBFnXSWrdeK35bPSMrBFm59kYA0WztX5olxbDgA=:8qGMB9o7cFhEDyycHE4VXmh6UX8bpftORPBvYeVgBUg=;
X-ME-Sender: <xms:fWcYa3wB7JfXit-2eEg5lTzUCDHUH-mwfcfAmhyIEqKdZtuhaW10ag>
    <xme:fWcYa2MewkVDT0CjnPYMeLRix8gVx1zpjZvRauyT5IjCmS_obEeUAZYVqFSHkc0ma
    YSuOYvcJTqe9cXETHzx4kpbaQh5I14nfi1Tb-p90gHSp_vB3Q>
X-ME-Received: <xmr:fWcYa29NWnTqSj-Zghah7n0CuKZGqOEnGa9NfwkfBabIlRmkCRaeJLiW78TVVPUv92OM9JOkG2dA3SiQxo9H4Zg1rnNMIO8>
X-ME-Proxy-Cause: dmFkZTEvic8y8RXQrkdzGp5gk5ld2DxrzwZLIgPpVYz7ZSibq577Lb3ZMHR+gk1Sfhp9Hj
    J3/gjD0rxr0eLnH1X0bqzvxyQfjZuMYWVaGuliNvjrf/dxwOw7NJWJaMcHdDf7HLN/xZlR
    bgB3x8gPoUowJV3Ok6oExvfRV237OzXbmRm8TG+3vgppgWuOY8VIAL+Bt2qSb4hCNqYhmy
    msZOrXV90mVN8hFF40sFpcf6vuPonV8RFpiMpy8Af5+8UXZ6lbF6/mAk9Yo7ZcNZKfhS7C
    /dIbaogyLwHwTErKO9+2dsruIadv1Jjnh2OHuihK6UCWN+irwlIFHJmw+jSa4OiAB40GbZ
    HzIdHhCWBiYEWy3PyqS/nvxxhBp6FznXeuFJii0OPnehnkMMtGyHPHRn93SracNeOHMMBV
    V/mb60IPosqmxlbPPc03UuWGDAV1alTQDz/43hZq5ED3VZHs92RGVsncU+x4QBvkia0kM2
    XfutUZuae0ygHvwhQBPxnhMHIPDrVMppiQTdgBi26Gh5wPvGJyCuDNdTZkv581ymX86RA8
    PrwrxvDZVBCKbXVva79sIiwy7M+Dakf9crQ4BFT68HnfP/4foAuQdQV4tyBNAbD3lh9/hs
    wnXi3aRjMvuPXkTwY6W/WaKcA5WpaA1WNP3HcyYcSdD2JtC6mDpWeAB6gbug
X-ME-Proxy: <xmx:fWcYa2ozzri3hNJ7LE47P9THC23I9GhX4a2MMOxamaq3xJgoaFmOhw>
    <xmx:fWcYa44V2uTG-mOp-33vGpTEFjQ7s1FRido1VECY7eqTW5rzAnOTJw>
    <xmx:fWcYa2OuyyTyp9tDam50Sbvxx_WdbojVD_wEVQDYVoN9nMPcnj1YUQ>
    <xmx:fWcYa6M7qVWn9rZNUDsQ0K4m7O5Huo2Z1qr-XJux8xtyJAHQwwSRXA>
    <xmx:fWcYa1wxvvZa74-OBy8U2fsmhxQ8rqO8YhSe5hjG6IqD7Uh2TNaHbhAs>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 15:24:28 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 6/7] afs: use d_duplicate()
Date: Wed,  9 Dec 2026 07:23:09 +1100
Message-ID: <20261208202401.4038405-7-neilb@ownmail.net>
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
index 26baf4450413..d37b0e2a674c 100644
--- a/fs/afs/dir.c
+++ b/fs/afs/dir.c
@@ -2073,7 +2073,10 @@ static void afs_rename_put(struct afs_operation *op)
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
@@ -2203,10 +2206,10 @@ static int afs_rename(const struct mnt_idmap *idmap, struct inode *old_dir,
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

