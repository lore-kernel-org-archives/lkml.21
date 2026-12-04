Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366317;
	b=WbM0k9K9MMuK3BkMFNFKa9jAiGD5fm+CL5GUMgM5BqpWV32O16UrH7DVNuVdPqA9L17y
	 fuLfg4VgJexfyO0+DhO7glrrMfsQMIhhC09DvIjL4Ah5RlCqHLAByAC03xoHiPQTCVf5I
	 ygIdfqKkSKeZ29tkRioOE+NrNCrQ/XjcE0t+DnToEGwDXNz7Ofr3VVZWL0022QvjsUp2G
	 XraGVXUILSJ8mzkWim12KdQjW7ZF4QqB1jZ00qrDShWLoD3O+gnbPjDpc8TyafrVIwljr
	 +TkW0Us2DzKpS6d5uQv1GJmt8clMJyXKTmAgfEW/Z+DIzQKzvMmQ3D9nd0dJBb+dFSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366317;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uEjCW1P1dZek+ZpSDQ1NtW3iv+wcHLMHPEQpqX1JQ6E=;
	b=kjvVszsq37Gdm8oww9rBbh9beguFmCOrKO7HR8zoSoaIlWhW4vUKAcT3BSS2DvaeaCUk
	 fmcUhzHxSoYhRcI8LTo/he9ARntPzxjvYxxp6x79nxOXm2bg1nefu0OkUuVGHikuQAm1g
	 jJkDl2HeI28KShLQRgQ07NP6dAFygaASHWOEIvhIeERKLbSZ/ROW8rTwbktu7ylDuaVZK
	 95TMwmMf5FFujsL+ZmWpKlfP8sFG1xRfD1q80fJUwwqSPOizz4oPz84VHBej+CCmdvDBM
	 LD60Ml8gD9xght58sHovdGvOjtpcj8PGjt+DFQZaitZWeIDfvJd6nOZTkLLNkcnSgdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=e5YGrNMt;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=dhemob9w;
	arc=none smtp.remote-ip=125.209.209.21
Received: from cvsmtppost103.wmail.worksmobile.com (cvsmtppost103.wmail.worksmobile.com [125.209.209.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E243606A339
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 06:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E243606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=e5YGrNMt;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=dhemob9w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796366314;
	bh=uC59rUV8xm+7ynB7WStQdVXj53zepFh3dpxyOHhhq3w=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=e5YGrNMthgc0VprnSUPzRY5cpXXsCcNEBBdKfGTnTRsEUv4rWTb3VZsTIinfLrbiZ
	 cqBomLDAtqhFVNVgMFwEznApa6xtDyb/phM7kL3C9xmVjU5f2lLQQM5KM3QGl76L9P
	 zW9e8hQqN/DOAlJ93bnk0n22jOHOMJ0gw0U+dOFXaXQv9PbK+aYwFOsdC60/ZUF/cX
	 ZVJgVEz54o+sVJfPrcZErO3Kx2D5AD2VkvjsvPhpxICr3XNlNxQM4yb64LNzj5D0Hm
	 g9/dzkLyro6n8VCwRHu++YJsA7n8eP0pfYwI7idpvaSRZXG0EkXd90hjtVR2RVcwDP
	 sc/hva0uZxAwg==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost103.wmail.worksmobile.com with ESMTP id dFpaYby1QlamGcAb+eNWGA
  for <linux-kernel@vger.kernel.org>;
  Fri, 04 Dec 2026 06:38:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796366314; bh=uC59rUV8xm+7ynB7WStQdVXj53zepFh3dpxyOHhhq3w=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=dhemob9woLOQzoFstCsjOXcl1JoGACtjllInCMY5P1iuBl294kAb9Iq6WtkqiwK3u
	 +OlW5T9p7m3pD0ifykmpumFDlCjBNnchdl8ie+XAfalHHRAbvn0oC7tJKqH78vIqdV
	 CcMJ0VZB5oyCbmqRg0MhkyNYUwIpgVj2L5YwGFl/m/3alf4S19axliJszOLuCXrZw6
	 MmDweW7b3ywGQqxe0WWrZ45TNcyx3+YF/7SZc4nAn1tLrceMj7acdbaYibohm+sVdf
	 zvPSz94d7izLSVFBsHUsX7RuF9XmwYKsfHJtd/SL7lxC5YHeXwCQeGVxvSPTaFWKdd
	 1oFAyWqFaRfdw==
X-Session-ID: u5v0KUe1TMCUIe6ZWR4IgA
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: eqbqKqMlFqJZ+HmdKxvq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp103.wmail.worksmobile.com with ESMTP id u5v0KUe1TMCUIe6ZWR4IgA
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Fri, 04 Dec 2026 06:38:34 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Andreas Gruenbacher <agruenba@redhat.com>
Cc: David Teigland <teigland@redhat.com>,
	Steven Whitehouse <swhiteho@redhat.com>,
	sashiko-reviews@lists.linux.dev,
	gfs2@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] gfs2: validate log descriptor tag counts during replay
Date: Fri,  4 Dec 2026 15:38:33 +0900
Message-ID: <179636379461.1106205.14894674361180500595@skku.edu>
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

Apply equivalent consistency checks to revoke descriptors. A zero revoke
count underflows while scanning, and a count that does not match ld_length
makes replay consume the wrong number of log blocks.

Fixes: b3b94faa5fe5 ("[GFS2] The core of GFS2")
Fixes: 18ec7d5c3f43 ("[GFS2] Make journaled data files identical to normal files on disk")
Suggested-by: Andreas Gruenbacher <agruenba@redhat.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v3:
- Add equivalent type, nonzero-count, and exact-length checks for revoke
  descriptors, as suggested by Andreas Gruenbacher.
- Keep the metadata and journaled-data checks added in v2 unchanged.

v2: https://lore.kernel.org/all/179632380570.3852104.9882872917590234700@skku.edu/
v1: https://lore.kernel.org/all/179620509057.2012504.1338760759852960966@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.

A reproducer is available on request.

 fs/gfs2/lops.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/fs/gfs2/lops.c b/fs/gfs2/lops.c
index 657edd406dd1..e08d221f038c 100644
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
@@ -925,7 +930,11 @@ static int revoke_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
 	int first = 1;
 	int error;
 
-	if (pass != 0 || be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_REVOKE)
+	if (be32_to_cpu(ld->ld_type) != GFS2_LOG_DESC_REVOKE)
+		return 0;
+	if (!revokes || blks != gfs2_struct2blk(sdp, revokes))
+		return -EIO;
+	if (pass != 0)
 		return 0;
 
 	offset = sizeof(struct gfs2_log_descriptor);
@@ -1000,13 +1009,19 @@ static int databuf_lo_scan_elements(struct gfs2_jdesc *jd, u32 start,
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

