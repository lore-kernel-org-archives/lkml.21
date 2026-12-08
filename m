Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761458;
	b=ECJHesWXuS2BRALD1LZjGNOFEzcDAAyFcXhwrwCDk5dnrFgw5IYH29WU8de0GPJHBjYk
	 D9tcUv98CEjMRRMSMG/rb7IYjMJJhJNWOK09tvkSvSLguCN+LAri9yocxrgowsTJVzeHa
	 4bWG+U0UkK2lTPqTEi6K4yCZZn+E6fNVE76uDXtJHwYgNOvYlLmAeSj0tax8gSsr8u+QB
	 OgIcjALgmCsXMUCO/00QL481j+lfTdlhi/jAdquGDSMlgTtsT5rVdd51aJ3u7VI0a1kuW
	 mOt56UJvhS5cRcy3BYgJ7IvSuS3mpNls83XYuKQo1GmqIAjdWrcvXa1Nd614+I4R/5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761458;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=C7sWl1wG48MQ07r4zoW2vh68HNiuHxVXcgb2L1fNbYE=;
	b=hZKNwhXPaaD4fSeXoFGPBOB7GtJWt/JvHKCLpyptqY5tT9W7YEbcT3tgAiruwo8+aNvt
	 YtYp36QYgwlBYoIfZBddSl5NNCu0Ga7gugJNoZlmTInUU34O9X/ikpehmkHib8aPHNBhD
	 9UfbcKkCAt/70o0yC+nKYRKE0c72uoaF2XdZ44PsC19wZQyNOSP0S005BMmMoPRN6cz+J
	 MEDO5Bs5MiPEcfSqtnSRCFVJjXnTb3j4nkILPvb1ER7J9YVPhb8Ed5C1VhBJhkAkO3LUy
	 7/lL9OZSQvzQWT7ccRTshOzNe1dDnnLGn657u4oUJiQPUYj1+JUBJXSMeHmHxBXPq9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b="Wp+hat/P";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="lKAbv/ui";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2F8606A689
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2F8606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm1 header.b=Wp+hat/P;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lKAbv/ui
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id AC822EC0C21
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:24:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 08 Dec 2026 15:24:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm1; t=1796761456;
	 x=1796847856; bh=C7sWl1wG48MQ07r4zoW2vh68HNiuHxVXcgb2L1fNbYE=; b=
	Wp+hat/PsX+mykKVbuaPYickWhkgAdL0bokRIC8bzefdN8VMHasn5r6824ifa4rN
	WqGxS1sXdHu5SDQFbA2rgOFVNDz2jit4EIgcJkaPvBS8HNovbfSnhFAnDXJ5j+qJ
	n0qBA8EmeQ8I9S57ya4gRmvhuGSrpr8Etxu7y9iYH7VgjYvq2TPkU337zHNec1Iy
	P05ztU4bsBmhDudFBUKAX9xYAp6fBNITz0NSqr+hCtYszAtowDBQDRp7Va7Jwn5v
	iQp/iDEmTA7mVCCoVb/R/Uv1Unu7TKZq5TdwuexD5B9jOK3MpoAawXIw2MIGejR7
	GUSpnAqM00CxjDEiQvg6Qg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796761456; x=1796847856; bh=C
	7sWl1wG48MQ07r4zoW2vh68HNiuHxVXcgb2L1fNbYE=; b=lKAbv/uiDVXPwoFTM
	Z7KDXbgnoMBlUKA0rXtNvdr17df2SLWckp4biyuh+A31ey/tacOwNO25mufFjw2h
	bGA874aJCMQkKMFBcRL/f7ELIG33lFa4YWF+4c1r9pjj//VZP/sGEOYFtsYZsM8U
	AWzCX8BggB0p1Sf8mE/Q8N7mSXU9o4fFv3tEZOJt/2YNANFbJYJo9onrQq/veNrn
	MEZJA63IzEnQankZbL9PNWIO260NXtBFMB4EOeJS15XIknX53aeAE5I3PJs8+rmC
	4yDgY9XRRG/T62qCiYRmY8b/CSvxS9/vpl8z8vna7kpZiqj5OwPutE4dKbGZwiLX
	KeizA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796761456; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:BbfkrL6UfrVeCcAxRwWcTjMtP4ZQd5zLj733LdZ8cbgzVbG
	4pBdifrn3w6cCz44n1nRtf1uvBaTqy194Q335hp55Bm/WPSCSDlHdwSVjF7FkN6X
	+fskOFhJtIyI4K8axuv29lvpCb6zxC0Wa7aMCQ6Qn0Tar5nmVoVeprTSN2HjDloU
	gPw5SW1bYHkT8Kmtvjetck8xl2zvhTOHZ27dMfr9civpATfVF5DDcXziAQ/e5OV2
	s3OmHnkYW9Dwx0rnboctmOGK23wlZ+4NhF+BtlIVOJ+wRFKK++IFs4/QnzhIA56o
	uDHoSFKSlS0xHdIXfIljZ+9zhoqJyWsaRru69xg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:yoqfSJadX5gYq5OQWQVrmhm9beY+YQl0gKnN4bP7iwI=:Xd1WqezOWR4RGPff0oXZeRAR/TSzcmc9gClT/ovY9uY=;
X-ME-Sender: <xms:cGcYa8GLkJ-9m2sUauMDvWpWaMMHShv44kFzb0I2mNi0MHn4dqTdRw>
    <xme:cGcYa8T7pqje32X6G2RA7dGk5IGD4ax8EOjEHNb6ZNXabAf1E0zk5hzh6M_MvtYVq
    aIMkr06cq0NMbnDyX9ZVBC6Boaf_dcsZGiVqJcLE-BeIYIODww>
X-ME-Received: <xmr:cGcYa7y1HWLQtrWV3y_IDlfjGOW86DWCpYmcw7Z5Ct_BI7l_tC2DSRSAQwgp6fXBtECTB395HjfWAHy6Nsy_Tx3KNKWWuLQ>
X-ME-Proxy-Cause: dmFkZTENVbimSjXClXdmc7E0mF8YUzfLxPvEhVtINj/wh5xXIQx7mAVBDj6Tguep71e5WP
    ohxQ+BXxL7xGWJgG2Z5E+ngv11edyyvg/PpLeI0MIf76urgVQMBAPxNTPTN8M2gpH80pU1
    J6/qR5C4NPnv3OUzeeGRGlxu68qDqJ9zxcB32nonX+IgS+XY6PItXGfQ8PuHFnjvg0sAp5
    pz81xMKRvc83522ueHSO98KtzH3bCc1JfXQulNbXk91e2FjM/tlCtJ05/GX5m5k+CeZZH9
    oEqyCBSWXyU6tWVyr4EHmVOqrubYC7rzvsfGqxSBB332rAy9uEDLc+aPU8jBXr4jsiEQNc
    Pu6XeNXDsXumhwNsQ9O4zFi2yrrsnQN0hBqCgG89BgdufLHDXElMnfYhka2otvD0iOgT0C
    9VRougzDyNaxZDCcjCZavWS5Y8ESJiLWsbqpQpnlFvT9rzfQ3O4HoKoWr7naCgIAZpC3+K
    VrGg0q1uVoweOJDHKxo67HZIhvLyfWmxS9zlmv2oMZTwibZ7Kqnb8bzXAa8rqlqmpSmf3B
    RsgbhmsTtGPqXqZqyG28crKgQcGtPsFh6ke6ZCuo/ymH3jaJ7ydrbTSYuBIqJeTpdORaMf
    gkqyKIQ5UmFqNpmFpi7rBLoP9odNUzk1nntn/mSbws/YHRO6NReWtKrddOGg
X-ME-Proxy: <xmx:cGcYazPKsnH-BH_gwV0z27zyNnS5ebt9VGV7-KE3EsmknDOmTJSbJQ>
    <xmx:cGcYayPf8kxKYer5FfJ9AFDWi6X9w0kp48GrpnKU97OT2jWobBdiyQ>
    <xmx:cGcYa9Rg0cfgxGK6V-SCIOl21U-oMP3c4uy2eqtrk8Cmq4HeXWYpbQ>
    <xmx:cGcYa8C7k1tQJRolwQCq1_uz46BLVLS6H8MUQ35Vx_Dh0DhH9XAY3Q>
    <xmx:cGcYa2UMCmVvyK1zLQMt6_wJnc-v3UKHOty9K9cL8I9d8hZHZ8MvB68I>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 15:24:15 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 2/7] hostfs: don't d_drop() before d_splice_alias() in hostfs_mkdir()
Date: Wed,  9 Dec 2026 07:23:05 +1100
Message-ID: <20261208202401.4038405-3-neilb@ownmail.net>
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

