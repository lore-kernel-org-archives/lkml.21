Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613999;
	b=mSbl6zFUjWZWv70tPMoNiY0pZveo9z6vkw5/jf9LW3j4g9cB3nh7SJxtdq5LAj9IBEGj
	 Djg/1Uv6YXJAAA1kXnSdeEj92+mD31gC+UG/YaqXfdSmVAu0d9Vmli2SSz6E0jmH5Pkbq
	 tTGE9TIl2i7P2SYIzCw0tkfmKTFX2f0XTNJAYknEO0KDA1nTohZHAumkVXQF95H+SLL5u
	 GsuntEJiL1nL3ZDviODY/LmopIEy1DkkwChye2psc3TUqmiPPs3EXzAJyhGpCIJcC6Pdw
	 xwi1snqiUpCSWvQu/VLYUtjU1eIl6XISCma7CxWnFIjSJ/Zfg8LazQliANeDxlGdYFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gSFuZzoRljAy8bfQHwHsiMA1CpeS/6hJUFKxg3Eo4Tc=;
	b=H5Szco0uaZ5TMIQQhIC6KoQPG+8Y9TrkFjyo0pPZhhags6GJSABmdOkqLVlH7i+Am0GW
	 YGXBedeaeAFpZYzudqKlV+HPJw8rmfKsqdd2GAc4ykesnR+6Ssx22c96zgN4UdOJl9H4a
	 h5EkHRq/5AWyeqajgRYyBQitIi+6HSZzuaaXE/iWMd/dLCxDFDvFgudfNktkitzkEGb1S
	 SXg/5oXTwRMLVnil7+e5qyARmjxLZ8qz/piL1p3+lIhVHTM1hyWZWQxHRa4IofMJ36s+o
	 POUlVf9AfiBA+5K2oLl1CYL3P2etQoBAvVpIL5ZbJWFa5xcFQlaZ6aD5qHlPSWEdeFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=iJ0T5mM2;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2F6606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B2F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=iJ0T5mM2
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b59dfe466bso3508022c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796613998; x=1797218798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gSFuZzoRljAy8bfQHwHsiMA1CpeS/6hJUFKxg3Eo4Tc=;
        b=iJ0T5mM2lMWkGR3M9M3sIa6ZQoT3jB2KirGquC5GTtzI7imU//VdQHADQ3R3/vxXTz
         wJJqGtoWY6USF/qBile9nd0+8KXbK4lImqx4KTBXFVWiuZUNQjClirosTlaUDN8XQbJC
         roqa1lLTqwnOwhmnXwd03h/9ndG6dn4jgPlR4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613998; x=1797218798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gSFuZzoRljAy8bfQHwHsiMA1CpeS/6hJUFKxg3Eo4Tc=;
        b=lVA7yRpEPy77L3lelpayZ2IuoWtfz9bA+rlcraDD0GqGekn24CwBxl9ag21gu/ksLq
         bfVebdIR+iDsIKggfv3iiTLp+SYnTflHm7y25CqYMLmjYxn1ueeXquKnUZY60+7yyZNx
         BPiz/HK8ecxZkWlApBlcZNMq2icPjnnSv6Dt8FiLWP0JaQpknHrqTQuC1OPoPhrmj1DX
         guAT9Jh1y/BWRhwGlL26OTQXPuuaSKd4ZrhrW937KMXAq9X6Io/GXywIMOCeHA3Y2oiu
         23D7y0XWJPWOI0rxMPVe5L/UpbHzYMEznYHRJyCa2R4EgnmuFNKIUe17SbT7U+lx6U3V
         nlCg==
X-Forwarded-Encrypted: i=1; AL+hErGyPyvW7nrYdSGQM11OKSVlpxhyjj644ezX0+MSq3/vv9x6mUCzPlhO3EioZs/xPJHbsfDR6seSDlQFRsw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiq9p1Td/+YRAI04FOCNtHMOA71VIo6zhmTo0BpA4bpPRsiKxL
	CW3A7rYw/h06kXcP6X9e4xrVwVg7YMvvXy33YZSck+eebuO0ACdkVc5FtaoI36Dt+gc=
X-Gm-Gg: AZFdTZdNZPCeClohw5d5eiWFftI8rIYcIYr11t/MF6kgCS//yOOpYknjW3osGdaRCYU
	8DmZXxtwDHpffUW8Nt10+4n22FAGH0xwS4COG+gTFNOMWKENcqGGZ9yeV37avxeA6MXcdb2ZaZL
	GfUdjIOnQR7KDSLRc386KbysgFcJRA/tN7rEvjoP8OICSNawOzPyx6bbJ7GAlZis3x69HV1pW33
	bnVv2/ZknWSFx+aJw9oLhgLYvPUhpCX9H+ZHD//e/NehOXiiXHiTK9tX74jSHM0WrplgCJE+WtA
	wSkiGZbH8kXDnBA03gzTmONtcwneGlt2JhCRu3eUPyPk3Ja4Sz3emEq3iafhnKWQtl1gBfLeBnK
	i5LOBlOe6y/J8BtJdklPIpDUg90mNvBra1Z51As62bD3ANbWu9b9RsaoJld07Ue+Q4wcjvhgQsh
	irAJVLyrpUvG5puRslbFrMnX6kijRJRnLkAaAm5eBXsw3t/xe150KoO7XoM5dU+nQlabzM/dh0w
	kY9vuxXgaVIg1OGwLF6aHExxrbWnDEG4/BcHhW7TTb4DH93ZQ9fM711uwEfXNgaBtXHBe5mpyGC
	HHtlVsbf7L/0gfDRQ2VTVzu2Iya4xCdITqz3ULQOWUyCm5j7npr2x9u4VJkLBGP1VVXSC0BMyXJ
	L7iYkVmzVaO4kDJpt+kyCQjLgt0UaNRIPYGun3q39FhwFRkxuEL8PWU9H+qq8UoIS
X-Received: by 2002:a05:693c:20c9:10b0:386:b26b:d67a with SMTP id 5a478bee46e88-38756aa4c35mr7476136eec.12.1796613998065;
        Sun, 06 Dec 2026 19:26:38 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36726249eec.27.2026.12.06.19.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:26:37 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org
Cc: "Darrick J . Wong" <djwong@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] xfs: skip the rt rmap scan in inode repair when there is no rtrmapbt
Date: Mon,  7 Dec 2026 08:56:33 +0530
Message-Id: <20261207032633.1942898-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

xrep_dinode_count_rmaps() walks every incore realtime group and calls
xfs_rmap_query_all() on the cursor xrep_rtgroup_init() set up for it.
That cursor only exists when the filesystem has an rtrmapbt, but a
filesystem without rtgroups still has one incore rtgroup (sb_rgcount
is 1).  So repairing a broken inode on an rmapbt filesystem without
rtgroups passes a NULL cursor:

  BUG: KASAN: null-ptr-deref in xfs_btree_query_all+0x91/0x110
  Write of size 32 at addr 0000000000000028 by task poc/9546
   xfs_btree_query_all (fs/xfs/libxfs/xfs_btree.c:5310)
   xfs_rmap_query_all (fs/xfs/libxfs/xfs_rmap.c:2595)
   xrep_dinode_count_rtgroup_rmaps (fs/xfs/scrub/inode_repair.c:823)
   xrep_dinode_count_rmaps (fs/xfs/scrub/inode_repair.c:843)
   xrep_dinode_core (fs/xfs/scrub/inode_repair.c:1600)

followed by a NULL pointer oops in xfs_btree_lookup().

Skip the scan when there is no rtrmapbt, as xrep_bmap_scan_rtgroup()
does for the same walk.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 1bd084302716 ("xfs: repair inodes that have realtime extents")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Reproducer: mkfs.xfs -m rmapbt=1, one inode with a bad di_format, then
XFS_IOC_SCRUB_METADATA with REPAIR on it (CAP_SYS_ADMIN).  Tested with
KASAN on d70570cf8003 (fs/xfs identical to mainline 9437ee8b6cf6): 10
of 10 runs crash before, none of 11 after.  With the fix, the first
inode core repair after boot gets a lockdep report (IOLOCK taken at
inode_repair.c:1648 under sb_internal); that code is not changed here.
Reproducer available on request.

 fs/xfs/scrub/inode_repair.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/xfs/scrub/inode_repair.c b/fs/xfs/scrub/inode_repair.c
index a9ccf763c059..4d069e784123 100644
--- a/fs/xfs/scrub/inode_repair.c
+++ b/fs/xfs/scrub/inode_repair.c
@@ -816,6 +816,9 @@ xrep_dinode_count_rtgroup_rmaps(
 	struct xfs_scrub	*sc = ri->sc;
 	int			error;
 
+	if (!xfs_has_rtrmapbt(sc->mp))
+		return 0;
+
 	error = xrep_rtgroup_init(sc, rtg, XFS_RTGLOCK_RMAP);
 	if (error)
 		return error;
-- 
2.34.1

