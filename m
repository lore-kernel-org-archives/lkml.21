Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256565;
	b=BQu6q5zULGfOlMQ0oSMTI+Zvj0k5W69K8avNVbUTRQ/ZqP/VFFoxL5bgbk362PAK5wtA
	 Lbe5VBXZUUmuaaX99AijzCNubaZQHKkRYR57+rUAb72c0G9tSzFprH7oVE1jbBScUnUDq
	 ZOxcKX/5QubFtkrrRX8tmLzZP4ftmSHpALwV5twYta7SN5jJk0AudHICJLCs0LFv9UosA
	 joJPLkhzQ9JKKQ9iF6nVVLz0X1XN12YdnMbi18kF4HT+QZoTE1VF3lO/W51RRBC6ipqhl
	 8tU+sE26Zv86m8Ul/W/2L/rk9+okTY1D/VQlSZBdoJh68rn4Z0XadDqk9jRrn17p0Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256565;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=UZhoQq2E8HPhg/sawzuw3I8i8YT9h7YAdM4ow60gV3w=;
	b=eL7lWPrt8zyjnO6DdHfvjyJFIFS/hXUnp4ZkVMEdSZeZs+VZ80AsoE4xB56gj7CoOEfv
	 /k7xKt98qlVQeS+lES9D7OWYV/Lu5nwEjHGpcmgu7+JkVk7y/3JYdNHY//mS4Ae8bZzWS
	 0cBvtbKjOssDs3pElP9WtQsdr3IKPKxKoRSYx7zOwNR8VJ3HBfmEco6suRmEemf6UaaF/
	 FUQjr/IGE/dX5uQzxH+27sqoQPGtokNuL+XxCxCaNfzLS3jy6Dm0M4denQoTtslKsOR1W
	 m8E9eGY78wXf69T0EHbAnf8I0NZQ+aPB0Ir1Lq5Cs9Odl+3wmv7rJcs2H86y6Zp/gPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=CSv2m9nK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=z0347dhC;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFF3606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DFF3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=CSv2m9nK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=z0347dhC
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 2C3171D001BE
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 19:09:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 19:09:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796256564;
	 x=1796342964; bh=UZhoQq2E8HPhg/sawzuw3I8i8YT9h7YAdM4ow60gV3w=; b=
	CSv2m9nKaNJnNCYHlad9eqExxN0cXccltSk+35vrNt6iznuwUXyRSZMQO2F6ikZP
	5zaT58heLJ3GQuB1baJoeP0U3Zie4GH67xHWMnKaAvIq8QvMnpxMFkgLMkieh7xx
	HkNO5aFm+R+BtsdWrTgzbw3LuNAVgad+wAuLIszgKb6bUjgTIUb4aZiWVfZzXEMC
	VPk5FGCuS9gPxJG40sdRUeTZaR8JQHl4tmrRi6CBkZF54pNs1TzAWsKOOia7PnMc
	ju222rXohII1yN6bcqkLFOOjXnGsOPZu1SrlkELw09mc0GULWDQ/TkdOgKYx+Sj3
	gjblBfo6gyXNvvkQmv6YHg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796256564; x=1796342964; bh=U
	ZhoQq2E8HPhg/sawzuw3I8i8YT9h7YAdM4ow60gV3w=; b=z0347dhCSZBBXiJNp
	Ns+FGyBeH/Q71fAyzhjxLKUHxhf5dj1qi/a5U+4BzB2n7f+jJIIPSzYnm9obq96Z
	zL5tiEelcibiiMpGgGXMvXYZ6e+FWERyoCTzewUh7RJKgvwuatHRrCfIRVYHjHfk
	7HqK3IxRSOLAnpK8bLEelNx97cLRwIPoJ2qWD3dOPa1TJTHYWC0NfHTU/X9cARgT
	IxlI7w0h7TlTUgkhNbfiCsSCQ9cyVNfti5MVkg4hKGf9nKKQ22m1m9Han5/86017
	0MP/MzMy+AhZXEdZ/7FkJzvo9B46wzvAEN1EtqkBZIsMhhkjK3iAAja4aeM5JcI7
	YqWog==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796256564; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:vP+Y4AGo/s5XNMSafs8LaK2/srmrPE2Q0TmIT41dXRC4UDV
	i5EnThe4DLqO+uquuU7Qhp0HBhkslqOExbZ2F57LK50nWX87Ra9DXIxWNxcBzg6V
	AFNsPKDIAOxi+Vzb730KSHzWxt0AL7+RKutXSmAEgZPKtrsaKp8bZ95ySzYasSqJ
	uDOWL9GSpmN2EjG7jdg2UvQLCfSZN5ihDizQ8FEUdXkdmEWjJABMFmSvlKunN2uQ
	Z73e+83wQPylzKXLhmsL2zDpFeTueuZ0cuU8xQCElT/qW0W5AKDZjJKwltHmk+a4
	QTpA1K47w8g8qzOmnQvKYqcZq/D3+RN4Qupq0ug==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:FQFwj49eH0+sjzoPad7rwJfzEw7tXuurSY70MDFlKVM=:KRRL1wmSzpXlllhS78bOrBJkspar1Sgzlfn9EQLBKS8=;
X-ME-Sender: <xms:M7MQa6BdrtRaxMryHadzU1OCiW87ZXrqSUOwp03QFy96pyRmQZ4oeQ>
    <xme:M7MQa7exe-yrqVujTc6eaGnNVHKF5hDr8UwIZVD62zemQqxPs_xqwxn9CwhAePhPY
    CIXduVBIW_rnqcjhsb12qlC6DF4T7XYbaVr8PwqhaCreZzJ2zM>
X-ME-Received: <xmr:M7MQazOAK9XFEwRwzy9vzL3UTzn2Jhd4dfaxp62qSFmDXaBotwwgmwAo_pMzuDkQtG0YuGZcNaQAzmahkpODICqRcD40XCs>
X-ME-Proxy-Cause: dmFkZTEAMq/5p/1WRmgOKmvkn7mcgudFjeEHvswPZfgi6AXMh+wWmWTIdxxH+JzmwTwo3/
    6KA+TEGH6RA+lkue5WJAtNmGvX3qpUBuj7NA8HC8ydlgi0uX0ISyMcaPSVwl90acrx1cC4
    aoyDrTt1OJWVYX7NSWf5j8blANog/53f9N8M0wKZ/0O8mZHaEClAF93gMZ/Xn3t8F5Rq9g
    INX+/rJBUHlmzOppiBdet0DPdQ//hZTCSsJl53I8WR4wOA2zeGnP+NQZahZRv+vWW1fVqT
    gSH2xLeNt4KNKFeDgzfQTdqYI365VGQBiLfTyNS6emZ1maRzBL/sxspXn5McsRzxHExZSB
    8iOlF7blrj/0+h50ZieANaCJGweQNBD/DaXv4//5JqjOEhuhW80XDf74snXmGvd7G3hTWG
    lcS2dnYXsBXkGeE/cKjspeO0qLjIM/nuKhgRazeIZ3z8wacgd9rer/gw94M0aZQHp7RVN9
    crx2+yo+ItaFeTZr/u5c13+8hJiRxwgLRZhPgOTXj1+2BolGRd4444tPlqyk2sLSge6P2o
    cjELO6JzKaQ5Bji5la8MyTQMm+opvXRmykHLIomwerUFLcJu2xsSlefDuHjGGed9pLUcaD
    8rnmgIGGUisTLQ28uN4qUtf58sQ6PdIOnP0Q3RiaMRMB3D8rzBEKXT+mfJwQ
X-ME-Proxy: <xmx:M7MQa97oLKrSN5TLaTCYahsDkDsuoq6q4gFwIOta-2osDpxlouw8vw>
    <xmx:NLMQa_KPI6DvB2ypcPwSdggLm9zD_jWJkHGIgxvaZoz-nHJJJdNVQA>
    <xmx:NLMQa_eiOnMXe070XGqmSLpkzCyG3nDDEb5FOfTDbnbmNJXSAAIuUw>
    <xmx:NLMQa6dWFDtFM5rqETAc6jWrBb9F18AELDsX-Qd-2DBpH0X9paMaLQ>
    <xmx:NLMQa9ArxbW5PT-NyjfQd0_2o8z8Q8ThD5qfmGamECU-CCsOcb-fhqYC>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 19:09:23 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 6/9] vfs: O_NONBLOCK|O_CREAT open shouldn't wait for directory delegation
Date: Thu,  3 Dec 2026 11:08:01 +1100
Message-ID: <20261203000848.2986775-7-neilb@ownmail.net>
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
index 31ff5c07becb..c911de1fe8e9 100644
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

