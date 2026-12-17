Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506658;
	b=m292QHDCzmHCIMkI7puazG0RJqGcgq5YS4VtqS9HQrYAXqkKCvsOUpccbc8wlXchLmqg
	 6TlGW51Y4a8FCq11cqVPwWVzAKMCE7dhnXRi8x0CueWRwBw1jMCbWyfXgVz1paSzOieGK
	 5CKzs2JD6GA4GYAbqtPvlcwKDzeikRvhpbdr+p3+24OHuFjWXFqPxJ2IJNo4n7ay9l0gP
	 2LLJYITsWPIzCjSXnhUvecRqEsdmNpxhEobwwQMFNLUVHNLoXWpKrPjJulRbsdpMmczsB
	 6SkJXcKfGt8OjBmjiMYulmUG+u0DOirYqLO69hYF9AwbDtrOCFEEA/9FDgyASmMjFkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wNT92vSImrLdUe+7WIGo2yfxhX7rd7VGHBdMihzYYW8=;
	b=fl8L3+CE9xH5x0SLGpHb3eJQ1rVcUj15iI4cGlAqVHSprW6MzlRbgEDgLxA7HVVyHpsa
	 zmX3ipe+IbSGYCk9Zxv6sVfkF4EeEia/o23ePrz/GUjwptWhf26rxzWorgbxSjF1ASFtT
	 mDi2ehQjUlNJ6+BijGGRjEXmpFh37yUETIGcLOsQ7jzt02E2N5686a4Bl1fAKiVwvmGua
	 tpFnC01LmsVHUjBWqCAlDGyIEtSDxgQGDj0/71bsqkEOtxMmTNZT+UAgtlCWc1R7ggrB6
	 Fjhid+36wL1ZpqYz/5GKDxeonm4ULubMG38X650PvAvc2tnDEXprM7ObcxREDU6JCFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h69xX/Gv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A277606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h69xX/Gv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033E21F01568;
	Thu, 17 Dec 2026 11:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506657;
	bh=wNT92vSImrLdUe+7WIGo2yfxhX7rd7VGHBdMihzYYW8=;
	h=From:To:Cc:Subject:Date;
	b=h69xX/Gv/0jasrGH1UFhV5IEYFWnGHMvf9xYGMUTq4aj01ZqBIg0iGmD0r1m6N8CR
	 ilOkfzwBleu7Vly2YNnUypRLo39EeDEiQ5v9NUW7DL77UdxIqE7QtE92G+sWmkPMdr
	 WEMu6U6meGL+qFJKkW7FtM+WN6WJ2ZzYnKn8QOfg2tVxPeJhBXIeR3lgD6TnR9BNhB
	 skUlDxkkqXWi0tZiSu0rYDczTnULdjTDxcSKXR7OgYHd6yXQcBFqAucYuQh8OUKoMu
	 aJLPQktgT+HSSO/Ylu1LKoxb96aJSIH1Do76uDOR3y+6prpkjE+XooR/uguJ3diGLT
	 adASf5mrymSPw==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>
Subject: [PATCH] f2fs: drop data area in folio.private layout
Date: Thu, 17 Dec 2026 11:24:11 +0000
Message-ID: <20261217112410.3621073-2-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

From: Chao Yu <chao@kernel.org>

After we use metadata cache to cache compressed block data, we
no long reuse folio.private to store compressed inode number,
instead we use struct f2fs_cached_block.ino to store it, let's
drop comments on folio.private layout.

Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/f2fs.h | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/fs/f2fs/f2fs.h b/fs/f2fs/f2fs.h
index 8d5ecee0ee86..cdc603ff8c0a 100644
--- a/fs/f2fs/f2fs.h
+++ b/fs/f2fs/f2fs.h
@@ -1638,12 +1638,11 @@ static inline void f2fs_clear_bit(unsigned int nr, char *addr);
  * Layout of f2fs folio->private:
  *
  * Layout A: lowest bit should be 1
- * | bit0 = 1 | bit1 | bit2 | ... | bit MAX | private data .... |
+ * | bit0 = 1 | bit1 | bit2 | ... | bit MAX-1 |
  * bit 0	F2FS_FOLIO_PRIVATE_NOT_POINTER
  * bit 1	F2FS_FOLIO_PRIVATE_ONGOING_MIGRATION
  * bit 2	F2FS_FOLIO_PRIVATE_REF_RESOURCE
  * bit 3	F2FS_FOLIO_PRIVATE_ATOMIC_WRITE
- * bit 4-	f2fs private data
  *
  * Layout B: lowest bit should be 0
  * folio->private is a wrapped pointer.
-- 
2.49.0

