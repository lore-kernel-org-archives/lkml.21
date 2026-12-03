Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327558;
	b=T+axXm6HEdVj10PeQ4p2fYTsIzMzRyc5kcy9jSh4TkGnyxqD8xNpq+5jcUwexjM7WjzW
	 WImAElLoLEzf4FCWYkQ3ofswQjSjz/DiHIV108pi7+xv3D7w3IOGeKHyqVujKTRlMKpM+
	 /76PMChtjAVqWQ651iFkjroVcMDCRSuG11vozmwSwNaQLb4YtKArjeY/1s4KXHhTnGy7k
	 a/1lhcIvWSqxCK9mu8tn3svmbrF5+al+lqzCXEEPi4f48oLDpEEz4Vi+PYpy7dzNl39kp
	 0+jXenfNhXEszUVP8tlpOZmvPlLttYM9wMZyABAdBxdqtFf71dENi0rKmD+qdLIQ2sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327558;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1jW545n1rDryvmilduJ0NNpMxL3/5uB90FbGFQWL5s8=;
	b=32+vdxEtAJ6hOywq6JrAan/Gq6IbOk9UhDZJAhGSiisoPZNRNc4+QAvDpyowJaKN0ROI
	 oBDrttY3Ge+NoVrh3sE7KQzOP9alWJ8+NY6jo1lFdxDLmR1rbjACuuclVo3HTynSkTF/r
	 ukgSqMY4naWGk+qZ9sU7RdG2oyWEzFZZFwA+7Qfq47WSZPkHXuneO0H/2ccpDDZXoOCZW
	 qqhovlnpKp7e63CHXQmQi2LayZpNKWDv1FPXo945pEL/+L8fBXjOsaoW7UKLmy4PoqgdX
	 1sJNKRvWhF0htod0jLQ2f3brNMU0OZrAqYGAooYj5XQ9N5D/dV3MT64ZHANB3+n2ICQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=oopzL0oh;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=sUzdw35n;
	arc=none smtp.remote-ip=125.209.209.16
Received: from cvsmtppost104.wmail.worksmobile.com (cvsmtppost104.wmail.worksmobile.com [125.209.209.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A492606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A492606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=oopzL0oh;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=sUzdw35n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796327555;
	bh=jpwX9hp7tMhiBc8fqiiJtazPNBR/Gc2b42qScABRMLU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=oopzL0oh+iNOk/68H/saEm8of/w1G1nP3lJgQEAsOW2CcdehYFEFNNMtnfVPLSkBb
	 fyinUDKU9fmWrqjWbmhN/1sn2SBy5ODGW8exozVhMHq1de6cgSklofyn0v0V3qTmoB
	 AGKRVn3z4+WcFUlshvjN4DypPWznlbE2nwpYrMxz3HmRO7M/Ogy9vU/BvQOKziaqAR
	 L099tT9xz4hL+sri/IgnZoH/i3EDbNfRFENM3nzXWMfmVuHQ3CdweruH5aeUvYA6go
	 uWv/J4Iv2AIw6G6gKrkDMc8ByzjDrW+IjGlYN2VfylyhhbLMe2Fs5cqDcjZQWtE8jL
	 4rxeI4es9TeJg==
Received: from kr1-hmac-real-5 ([10.174.201.129])
  by cvsmtppost104.wmail.worksmobile.com with ESMTP id +TgeKCLORau55I5RE7Uaiw
  for <linux-kernel@vger.kernel.org>;
  Thu, 03 Dec 2026 19:52:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796327555; bh=jpwX9hp7tMhiBc8fqiiJtazPNBR/Gc2b42qScABRMLU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=sUzdw35ng/tPNGFp4bkyUTteF8QcJz5b9sraVTRBhRgEoqaCxP1KMlJgKu/K2qr6G
	 PNOdikHS+zaViFdwVglT48jBzj+2sm/kBF/UpH/KxMu+8yGJTbe9J351z20wIsehJs
	 +TuZBeIqchGoQQ5PW4t3W5cNmHvDzIU28k6VhjygktZx+tp4dZOKCYBpwQrr9UPStp
	 yv3wzRaJMAa5qZqDiu1BgEAbtaH3ZREwbHf6fz4fHtgAYBd8bvXZOES4xF6P/Xc/bN
	 6zmECP+rVSRu/ZrWMVdMCn07vTKx2Eu7EEVwLeRVSCWEDxjFd9ZaTBH4gXNSLqUbcP
	 p1qISAv5M32BA==
X-Session-ID: N5wZ1A+GR7iX06jPZ46ekg
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: VqKlKoMlFqJZ+Hm9Fxu9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id N5wZ1A+GR7iX06jPZ46ekg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 19:52:35 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: David Teigland <teigland@redhat.com>,
	Steven Whitehouse <swhiteho@redhat.com>,
	sashiko-reviews@lists.linux.dev,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] gfs2: validate log descriptor tag counts during replay
Date: Fri,  4 Dec 2026 04:52:34 +0900
Message-ID: <179632380570.3852104.9882872917590234700@skku.edu>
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

Journal replay trusts ld_data1 as the number of metadata or journaled-data
tags stored after a log descriptor. A corrupt journal can advertise more
tags than fit in the descriptor block, making the replay scanners read
beyond the buffer.

Validate the format-specific tag capacity and the exact descriptor length
before the replay-pass check. Besides protecting the tag scan in pass 1,
this prevents pass 0 from advancing with an invalid or zero ld_length.

Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
Fixes: 18ec7d5c3f43 ("[GFS2] Make journaled data files identical to normal files on disk")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Perform the length checks in pass 0 as well as pass 1, as suggested by
  the Sashiko review.
- Add the introducing commit for databuf_lo_scan_elements() to Fixes.

v1: https://lore.kernel.org/all/179620509057.2012504.1338760759852960966@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/gfs2/lops.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
index 657edd406dd1..61cc39db4437 100644
--- a/fs/gfs2/lops.c
+++ b/fs/gfs2/lops.c
@@ -790,7 +790,12 @@ static int buf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
 	u64 blkno;
 	int error = 0;
 
-	if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
+	if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_METADATA)
+		return 0;
+	if (blks > buf_limit(sdp) ||
+	    be32_to_cpu(ld->ld_length) != blks + 1)
+		return -EIO;
+	if (pass != 1)
 		return 0;
 
 	gfs2_replay_incr_blk(jd, &start);
@@ -1000,13 +1005,19 @@ static int databuf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
 				    __be64 *ptr, int pass)
 {
 	struct gfs2_glock *gl = gfs2_inode_glock(jd->jd_inode);
+	struct gfs2_sbd *sdp = GFS2_SB(jd->jd_inode);
 	unsigned int blks = be32_to_cpu(ld->ld_data1);
 	struct buffer_head *bh_log, *bh_ip;
 	u64 blkno;
 	u64 esc;
 	int error = 0;
 
-	if (pass != 1 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
+	if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_JDATA)
+		return 0;
+	if (blks > databuf_limit(sdp) ||
+	    be32_to_cpu(ld->ld_length) != blks + 1)
+		return -EIO;
+	if (pass != 1)
 		return 0;
 
 	gfs2_replay_incr_blk(jd, &start);
-- 
2.43.0

