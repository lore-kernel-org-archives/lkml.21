Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422268;
	b=cnNz2eG2KWtbpDckYBalrt9KOcJLpXKv8lQX0gd5GIyiYct1b1jEsvwYl0bR2egiOVxk
	 1gXtKkvK5ug2WPPwOEyzwdlZA9JOcCGaIKaqcQYiJLDUB/MfknXwAUlSF+AUTj91UvoE/
	 L8bOWbCTLm1Q8EI7ijVAvHn4qaQURyUGmhECRQJezE87f6Z06O/x1Yl+NXAG3Mt/BZYoZ
	 HuhajDkjNZb28/3ut+fjVJ17bq6j5BJzVfAsUVncwt4hZuuL4tE4/x4/nBxvFeMWuMKiW
	 sbSAjAHP/ZQDiQoScJQb0G8ff6HAmbNOASPNdDInhvG3hHvA47JhJujF6OVK4DTZj6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422268;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Ib8vuvepsCHuu6Y6mzXbUV4eMx27Otf4FPwp/LrdFuo=;
	b=VXFFUSxprpJRoVZi7PsVCGF5usjihOguq5xq3DchGeyuAYGi3IoOYnxPAN+Kpw/3L4TK
	 Mn3XHfACd9DVYrZJL5asf9POPB7bOC8+DeM3Ae0wSfh2lMf3b0iBpbr3uh3xACjEImoxU
	 CQVsrdye/o/uE/lEjbBK5CHN7uD7cxjFoCXlgWcBbu8oSDqhkrmXv44d8dpOEx63i3oyZ
	 W1Tf2vhp/YEBfZaDnS6FUDnkDwAQwGDqE3wKuKM1ilBhshA1ndgfcdBBVqulMLOzVqfdt
	 CD91xtCUUvKoC9NQ8A0eckINkCznB9nwJjEc8jr+wtckgaCJZIsoKR2hGt4AyJusfkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=gm2zbxo5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="JFuhn/6B";
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FCF606A33B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FCF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=gm2zbxo5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=JFuhn/6B
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 27A7B13802FD
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 17:11:03 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 04 Dec 2026 17:11:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796422263;
	 x=1796425863; bh=Ib8vuvepsCHuu6Y6mzXbUV4eMx27Otf4FPwp/LrdFuo=; b=
	gm2zbxo5vlsriSGatEIuD9xiYlGFJzLJLypivpmqbjK6BaUx0gosc/DWrQqzwm7e
	CymtT1LHhzNF3giAJAq7yxqBIjAfRcM30Ps0h18WERy4eIcfQZpHkPefDCENLxBe
	VOX057StAVgP2ap+YkTDnDp4xuTnwBtucvDmD3LDrpl7r87FLhB9AL++P/Vqlg5n
	imT4jAfRb4MI+WfZDmeM4RZ/E8pGjkmx7J0XagrqIIVfeB8onRIYiONoPNwPbIbw
	GBPWOHQsJpETb4e9z2QwRPLFp6EqY0/hj8ELnAkJBmjI4eJBn9RIQ+ilHKC4lzjI
	jmdvBTV1cwznZWCct8093g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796422263; x=
	1796425863; bh=Ib8vuvepsCHuu6Y6mzXbUV4eMx27Otf4FPwp/LrdFuo=; b=J
	Fuhn/6BH/1YMK3uTgTQZkkXqDuwDiZrCvvfraBpo1GWfmATXbwt2Ka9aWnJWG3AD
	mVc6R6CaqPjY3tkNPs+8N7W5zlNLWl9to3cmujbaoMYx6Kwa+JEpmCbRd54dPXhU
	iceGFDvS7F9LRnI8jVspuQ3Q/blETDGNKCyLUzxc8hTJ1nRGyh/cRgMT63LiQLMO
	EkY3Ynh5LZ4ecgsr8kGUPXI+frVAkfTU7O8kCLOjcATlpBV7tCyDFhrB7QJWEOyN
	ddiKd+0VbCrEPqrBc0hb+wnuVMgedsWBgtM93kV9QBI//gF69xJODLz8FKVPxmUB
	RyqLdT1iqfcCMZ1MK2Txg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796422263; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:k3u5neJvTqdOx8GZuF640Gqmnx4O/srwkUinffNJHxTmWvE
	gkM2a74/zeLItvYRGpAvM9Jtpm6676l/7L0xLlSGCld+CoFhh+ZqvvzYmIVszupz
	Cufdg49aV0fyIxBlDSCo7YZ83YiawjfN9YggDYYAodn93tU591tkZkSqBLC2CJqb
	t/LRVsXKriNOaqTsJ9wv500lriithTQjS5XylDNDYP0Saf/lapi6tOgyOMpbLr/w
	diTWh1fKsG05yFoupVi5zfp4DGQPTJussZAJkpjG2zaRpTeDsyd7ilg3I/Gxq1jS
	pAxLQQ7M2L7/h9G0RvxAYoVVPF/PTrFpxXkwWzg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CKEPwhir4Vo2YJEqKycpyWCVy6QUTQzuMP4QT0P6kSA=:Lu87UR624ugcvhGVuIBxCSD5L811Ay4EqLEaPjFPnH8=;
X-ME-Sender: <xms:djoTa6AjMnqiTO_KWf-pBvcrDneiD22q_x5XTl3juuV6jOOkh3ZhYA>
    <xme:djoTa_W-aYapn-LbKAzC54zoXJLg-sZpwYEsfi_MqiwlAYS_Q_rCcUVZCUpbIWTP8
    4_1t22TfvJWvceEsoSXK6n0gaj4D5jwpz0xPDw9oBVeT-N9HYELkN4>
X-ME-Proxy-Cause: dmFkZTGlxvcuLvDdMg00YGUUl2F4IZFav5WKEkeuO7b6h2Atxe4DuUBkx47EmHmU9X+fC8
    UhHvOiV83XD6uJct+huXxEwaPoap1iOFGIENos9aFHR/vsTQ4mu7ed/2TM55kFHu6jDisT
    2rDeiw0HknZoh2nWYomlrYu8ROLfrQWuPOLTllHO9rclQiKYPVG/6743DXh68L+22FcIo6
    r8ifAK5ICR7WMzA0HctfjI7mdABZyPXqXbUtkz8NIzCdnQrXoBd9aobsma2ea/MNVRGCR1
    df70vxW7+isknU4cn1ATl/23Krf+NQiVGeA1+zMCRObCIIFFTyQWPgNyZzqKE/okZ0NbEv
    kKmTy2kLnxMVA3nq8wDubmn/TSplurPnRAAYBusGMXaWQ47l0Eb3b2cNOIluPj1bYM6jEA
    GP9dpQffyjqNWMu8CzpM9n2u5Fn31Y7PVrmdywLFowqg9i49637O94AqYMPG+AsVeJ8M+U
    qa2IJtCW9SHsduJr3OW/sQkvZc9Cuzqcg/iD6sYv9wq9UpXrbxl5iz+arxj+p2zTQJIqlk
    Ci+5He/UF+8NeZEutsroeeVAU0TyzzvJDZZNluRdA0Fgent3Y0kSBJoM7VmW62wCnwZI1w
    tI0y7ba2yNuT7yMsFK58cNBFMu9AeIOL+bD8aqgQhbwa/PvbTVz2xhH82ggw
X-ME-Proxy: <xmx:djoTa8EJDUwcPKC-Y0u2AJlB2N2XyLL6Gp4WVYSimzJBAOvx7LP1mA>
    <xmx:dzoTa0aIpQJbGg3w_7YT1wFqIfmI5HTob_hs4C16lJOvgaR9x4AA1Q>
    <xmx:dzoTa8Wn_sA3LChJYbi4WiJ-z1gz9A6OZiJTOhOGg0pIAZR7AiRvpQ>
    <xmx:dzoTa6mKrev2Wg0X7SMHdm9F2P0U-oeknp5gO91uL_OuojZzhOO1iA>
    <xmx:dzoTayd-SXK6o6tYhKfCrnSENIeoeb6I7tx7Lv5AQUS96aBHJBj0QolM>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id DBC10B6006E; Fri,  4 Dec 2026 17:11:02 -0500 (EST)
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
X-ThreadId: AhA1A09r2DmR
Date: Fri, 04 Dec 2026 17:10:42 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>
Cc: "Dave Wysochanski" <dwysocha@redhat.com>,
 "David Howells" <dhowells@redhat.com>, linux-nfs@vger.kernel.org,
 netfs@lists.linux.dev, linux-kernel@vger.kernel.org
Message-Id: <20261204-b4-nfs-netfs-reads-v1-1-1c4b6379509c@bacik.io>
In-Reply-To: <20261204-b4-nfs-netfs-reads-v1-0-1c4b6379509c@bacik.io>
References: <20261204-b4-nfs-netfs-reads-v1-0-1c4b6379509c@bacik.io>
Subject: [PATCH 1/2] NFS: Report all of a read done in parts to netfs
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

If the server returns fewer bytes than a READ asked for, and it is not
the end of the file, nfs_readpage_retry() moves the arguments on, resets
hdr->res.count and restarts the RPC for the rest.  When the header
completes, hdr->res.count is the result of the last RPC only.

That is what nfs_netfs_read_completion() adds to the number of bytes
transferred.  On a mount with fscache the subrequest looks short
although all of it was read, and netfs acts on that:

 - In the middle of the file there is no error, no end of file and no
   progress reported.  netfs fails the subrequest with -ENODATA, unlocks
   the folios, which NFS has marked up to date, and copies nothing to
   the cache.  Nobody looks at the error of a readahead.  But
   nfs_read_folio() takes it for "no cache" and reads the folio again
   without netfs.  The folio is not locked any more, so nothing waits
   for that READ: ->read_folio() returns, the page is mapped, and what
   the application stores in it until the reply comes in is overwritten
   with the old contents of the file.  The store is lost without a
   trace, in memory and, since that is what is written back, on the
   server.

 - If the last part ends at the end of the file, and the READ had asked
   for more, as it does unless the file ends with a folio,
   NFS_IOHDR_EOF makes NFS ask netfs to clear the tail.  netfs clears
   everything behind the bytes that it was told of: that includes the
   data of all the parts but the last.  The reader gets zeroes where
   the file has data.

Use hdr->good_bytes, like nfs_read_completion() does for the pages: it
starts as the length of the header and is cut back at the end of the
file, counted from the start of the header.

Fixes: 000dbe0bec05 ("NFS: Convert buffered read paths to use netfs when fscache is enabled")
Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/nfs/fscache.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nfs/fscache.c b/fs/nfs/fscache.c
index 9b7fdad4a9201..8108e53addb8f 100644
--- a/fs/nfs/fscache.c
+++ b/fs/nfs/fscache.c
@@ -374,7 +374,7 @@ void nfs_netfs_read_completion(struct nfs_pgio_header *hdr)
 	if (hdr->error)
 		netfs->error = hdr->error;
 	else
-		atomic64_add(hdr->res.count, &netfs->transferred);
+		atomic64_add(hdr->good_bytes, &netfs->transferred);
 
 	nfs_netfs_put(netfs);
 	hdr->netfs = NULL;

