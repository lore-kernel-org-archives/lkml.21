Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722684;
	b=I61fDoQGLLCtwfYKftS9O5BDL9H3GpbD6t+tMB5TJD9P6sl5UOj5Jf+3ati+zRHyn8cU
	 EoxMlOuwRSv/OneOiNLDckujwXCaQ/zektjUBNB04Xlu6HVwiYjB/aLQnte/Usz7Izbsn
	 t0M56OrUsFN7Ar/bbP8UXLbJGKkoBtTuTyU7HhDg2T+3EU16Ye6p5hmRl+ORwMXHU6C+8
	 6bFJMnxhqoehp0CjmJaeyeFyy6FfrYm8fs1yVS1e3h9hihspwqzWyJGV9d/XlRMyN+y5X
	 nkgflH2Z1Zudti6dQuGXsEc9O0f6W1+fOynx4pDVQSj84n/E7qrqGalsE532iqNp7qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722684;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fDOvWLr5rrHtiG5eJrzNGGi6NNETI+fTFyKgB6JGUtc=;
	b=g1SM+rgXxO+Kc6bzlPZWq4h/1z7JK7zaK5m6tlAyqjV1qlBQAO0IXGj5FKXIF3hQ53+9
	 aCAO523AegGJK+eyWW3o6RzS2rUZBj0jroJhJ2DF2vt13zvfi7pEPVwaNL6WD2xvWleTM
	 +2Fx6HZBxYZUZH8eMP75+PFfE6d1umOkrz22nThiNUcaIsajNUKUK0ejbwL/WF52O0m2z
	 0Qf0vEq4W4VGwCWg7dEa6GGfiydT/klBX/pbcPc8cR2UqSYaXsKDQAJRvsP9N6IBHqQdk
	 M7r0ubX1JHRSLZrMuebVDqyD60vmOn080DpQD6HZn07Ge/5eR0VJlk4b3ynezaU5hrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=nm1uUss+;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=KrmeIWQX;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59C7606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59C7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=nm1uUss+;
	dkim=pass (2048-bit key, unprotected) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=KrmeIWQX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796722680;
	bh=u69Wnv3eHPIRSkcZ943aXa7bnIUCCNtTLNI5p8CuSeU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=nm1uUss++KcuHwxtQyUfhkUnotZxGPiRl0gYwTpIjcRKzbOdXuZWQXtBmGEfOC32K
	 MCVcWrgct5BK/CwP6e8wMB/TlJiDdcwXk22rx/kZ9hzGb6P+GNEyzJhbWc7fuIdbqZ
	 geZUf+XG07glH9ENYTO4hDcR+O6QIZa5CxKJMpwW8FraPrclNsHgqANZZg0BAB/gz+
	 QJI6yLKVe1H8twVamovYVIjoZHCklpE0TpWG6OJ+EUnydHWIdXk65aYBMknY69usyx
	 viZNwPX/VM2+bThoqiK8qtIOA5ytrzXwgjIy0tqos7G3+GwuuXYuA3iRD6uH2d9ahW
	 /d7YeAMnmGuDg==
Received: from kr1-hmac-real-2 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id qNsIUafPR7mZ1oqrwm4RHQ
  for <linux-kernel@vger.kernel.org>;
  Tue, 08 Dec 2026 09:38:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796722680; bh=u69Wnv3eHPIRSkcZ943aXa7bnIUCCNtTLNI5p8CuSeU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=KrmeIWQXP3ZbTqfh5GeFMRtvxMJE8ciUOtRISZ9ifHkP7SkQ5ka0LI1sXLc94ViE3
	 vh6oVRO51zA9fRUBJRHaRFpsyg1BZCeZEEplu7Ed3rzHdops8u5kT2o4j0dvxUE8a/
	 MuC5WxxZ00sfmcfjA+UI3Rii2wcVrnu1sG2LVYn+c4zWfBWxJDEfkgE3TPOyrzDwsO
	 2PkSzXxgk5JrhPBGOoKw1zn7L9HSRedgKiIff9Bjdxso3a7xmVbjkkJtf+Ruk7pcPE
	 cEcWN/Ox3/rCvtVLDwm1eiWK2+1L9NJu17al4WrJ3caw4zHFCj7eDSnAoc1IYccPlY
	 Hm0Yoid0VKdEw==
X-Session-ID: pbvei7HjQ8GrHVN-iMOqLg
X-Works-Send-Opt: w/YXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjApYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: zwnlFoMlFqJZ+HmmaAUm+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp102.wmail.worksmobile.com with ESMTP id pbvei7HjQ8GrHVN-iMOqLg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Tue, 08 Dec 2026 09:38:00 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Carlos Maiolino <cem@kernel.org>,
	"Darrick J. Wong" <djwong@kernel.org>
Cc: Dave Chinner <dchinner@redhat.com>,
	Christoph Hellwig <hch@infradead.org>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] xfs: reject same-inode exchanges to EOF
Date: Tue,  8 Dec 2026 18:37:59 +0900
Message-ID: <179672126876.633877.14352750820609325278@skku.edu>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

XFS allows nonoverlapping range exchanges within one inode.  With
XFS_EXCHANGE_RANGE_TO_EOF, however, the exchange also computes two new
file sizes from the two range offsets.  When both files refer to the same
inode, recovery records two different intended sizes for that inode and
the live path writes both sizes to the same VFS inode in succession.

The final size can leave exchanged mappings beyond EOF.  A later size
change encounters one of those folios and warns:

  WARNING: fs/iomap/buffered-io.c:1710 at iomap_zero_range
  RIP: iomap_zero_range (fs/iomap/buffered-io.c:1710)
  Call Trace:
   xfs_zero_range (fs/xfs/xfs_iomap.c:2393)
   xfs_vn_setattr_size (fs/xfs/xfs_iops.c:1011)
   xfs_vn_setattr (fs/xfs/xfs_iops.c:1171)
   notify_change (fs/attr.c:556)
   do_truncate (fs/open.c:68)

Reject TO_EOF exchanges when both file descriptors refer to the same
inode.  Nonoverlapping fixed-length exchanges remain supported.

Fixes: 7dfb218c829c ("xfs: fix exchange-range-to-eof file size exchange")
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Add a comment explaining why same-inode exchanges to EOF are rejected,
  as requested by Christoph Hellwig.
- Add Christoph Hellwig's Reviewed-by.
- Rebase on the current XFS for-next tree.

v1: https://lore.kernel.org/all/179611520881.292090.11074751423649760368@skku.edu/
fstests test: https://lore.kernel.org/all/179633873703.536110.12372687196121393658@skku.edu/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.  The reproducer opens one XFS file
twice, exchanges two different offsets to EOF through the two file
descriptors, remounts the filesystem, and truncates the file.  The
exchange leaves mappings beyond the final EOF and the truncate warns in
iomap_zero_range().  With the patch the exchange returns EINVAL and the
warning does not occur.

A reproducer is available on request.

 fs/xfs/xfs_exchrange.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/xfs/xfs_exchrange.c b/fs/xfs/xfs_exchrange.c
index ddb442f6822f..3517452d988e 100644
--- a/fs/xfs/xfs_exchrange.c
+++ b/fs/xfs/xfs_exchrange.c
@@ -357,6 +357,16 @@ xfs_exchange_range_checks(
 	if (IS_SWAPFILE(inode1) || IS_SWAPFILE(inode2))
 		return -ETXTBSY;
 
+	/*
+	 * Exchanging to EOF also sets each file's size from the other file's
+	 * range.  When both files are the same inode the two new sizes
+	 * conflict, and whichever is written last can leave exchanged
+	 * mappings beyond EOF.
+	 */
+	if (inode1 == inode2 &&
+	    (fxr->flags & XFS_EXCHANGE_RANGE_TO_EOF))
+		return -EINVAL;
+
 	/* Ranges cannot start after EOF. */
 	if (fxr->file1_offset > size1 || fxr->file2_offset > size2)
 		return -EINVAL;
-- 
2.43.0

