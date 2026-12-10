Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871439;
	b=o80BW/0/WznzUqZRx1Ik7LX0p5oaYtQlkG5PKlLNYyaiFGkHO8dmhJIgQ4N3Z8suBUAG
	 oyhL+YosC9u+vlvD0dqSzj0jWEvk3bwgzERjreSv2ZqkEFluIy8m0JpVH48c31U0RdOo1
	 qGYe9azhNZXUoL3jObEqa9A2RFX2Fzt5RsFmPk8Fp1OxQ1CMPOyDRUSPi7kE23sen2a2c
	 wMWA2NiWWOnUhhE0PeLxKkFK/8J3cNRq76Xtogj9Yvd7nC6LXAeqg5xsLmawlr+szccUc
	 46VWXzEAbQjz7TiEoUtDJIV+dYJ96SpgTBsYD0pK79m1qivNbEcvBcBVxJwalSxgeEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KlwP58Me0vOVi05Sewhj0nPpBzhFOYr9XmCvVDbmaEo=;
	b=i2QRAmmfIRuDadz9dzbvfbraQ3OyjgxlwqWzOT04gn5QWB/hGaofL7A5J/+ZBmlET5rY
	 mfqqOD9/7rCzlr8lGlD2yloU8+qP3jkrri7MAwOfuikdorZV5So3MukvdbZj03eJ9N1oq
	 Rs7vC/rfB+5vzQNCmMTN2zE5ztdb0yeZBMYx1TiqkPCpvfCqW/sgFmmjmvoZC+5bwFvpo
	 z3ylSbzoj17744AkoEM7uyHARYvu55kGqPtGV7IiPe3hMFM3ieCWomVoiSmA77TWiI04T
	 zpNe9hd3cytgVkSVZ22TxaakGFg8JtcRvRzmua6AvnGhceX/anU4CAmvno8ILsTjktg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBaQEPBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D57606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBaQEPBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0C541F00A04;
	Thu, 10 Dec 2026 02:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871438;
	bh=KlwP58Me0vOVi05Sewhj0nPpBzhFOYr9XmCvVDbmaEo=;
	h=From:To:Cc:Subject:Date;
	b=iBaQEPBkwkNrRTSLqf1n6WgGgalqENFUSCOCUvHWQpIL/NgaYiDZl6O/HDnlCYqhb
	 pgbxH6ZbShk/juRlWCKxFJ5k5FX5rY+8ANlza9CpwcR/CSqXEj71dpD8JbaBblMUkt
	 2qBdiCAbVmqVi9DsulKgk1Oivdzb/KnNTcIj+lLnJolowkbSFbQn5ydI5z5DiFcAG/
	 AfOdu79ymcQg3sIholfht7S1c5YmOyghuoxA7QMC6oSI4PqPuOfyryLhi4Gve2rfxO
	 bHHU3qrGG+i1fQcCFuXoqteqV7H2ARvQ8bj5Q6gZGYNXiYTIT8CUvjTK0iiOwk2qP9
	 t9shd97BeQm3w==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>
Subject: [PATCH] f2fs: drop obsolete f2fs_compress_aops
Date: Thu, 10 Dec 2026 10:57:11 +0800
Message-ID: <20261210025711.2901842-1-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

Commit 6a78d0488116 ("f2fs: cache: use compress cache") has dropped
f2fs_compress_aops definition, let's remove obsolete declaration.

Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/inode.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/fs/f2fs/inode.c b/fs/f2fs/inode.c
index e69e76fc4db6..ec34da863202 100644
--- a/fs/f2fs/inode.c
+++ b/fs/f2fs/inode.c
@@ -21,10 +21,6 @@
 
 #include <trace/events/f2fs.h>
 
-#ifdef CONFIG_F2FS_FS_COMPRESSION
-extern const struct address_space_operations f2fs_compress_aops;
-#endif
-
 #define NUM_PREALLOC_EVICT_INODE_WORK 8
 
 static struct kmem_cache *evict_inode_work_cache;
-- 
2.49.0

