Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719293;
	b=ULyIfwF1YPdrXVbB1W7VyFAUnLM8684xVBh8KgvimF3d/UsEYwNh8Amo1r2TXxWNvFgx
	 gGDE8t20pQ4kHukK3ehN+zOm66A8dRVnJBxkUxNZH2K5UoEB1mnnGYbE4uTXg4D+i3+5d
	 hcKIH08/AQfWvwTSsDfvdKQjDkIuyPzvolXnKKFpGpOV5GJs30bS3keszqi/SaEKFh66R
	 Vc7PRzZHf4Ckk2Lipaj2W4qo48lrkpSbrzstyShjNIN6Ybwg0m9UmoTX8cNVlrCGkxrTB
	 AkYRI/3Qfy3Hui2g/KXCcyXn5s1HYH5WFi/EQpG2lPAv0wia14q4IprLu/kiZboENwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719293;
	h=DMARC-Filter:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3ESGoB1hTfyVMvvP7eQPfZWQ/B0wfcrgMkQ7IXtok18=;
	b=bkr4yDAlD0HPBo3R+TAFtBm4kT52Rxf0U3SnIYFXLcqEqfQucMz1avi4EbQNqAFpvXqU
	 J9E0YZHCncrWlO94f+cNLtbJEJ9WHBSmMLGHF4bKTTvu4HL2MHWCUCEQkR00roM7DTsUp
	 Sc9LJLpokflHZFz6W1oWql38F1ahkmyKG1/BM/xWyN5m9P783sJAI9WV2VBLWv5PIU0yJ
	 YK4W1Qjp4qwIuZ523TDwW7MLWwgEjoYcuZqQsLhgXACSX/zw8sAcEhs4o8485L6drPe/w
	 57jl0kxTJsTyOIW+8LuhJAWqCDsuShKSDvoXyxTX0umuaCetQ7HEy8pq09f+T+QJAWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=f0VbPxIx;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DE0606A33E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67DE0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=f0VbPxIx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797719290;
	bh=NWCfu2K6xbE/aufDS+5jK3zCv50TcJYC/hqkQDeGmFQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=f0VbPxIx2cc/x2+QPTfM2QEcZu8+LLB/DWIgev0B0BwyiHWpk9eqYBYSVOCksVKkQ
	 R2RC7QUrsD9fnlbUfn2rLiWP4fl85WPJa+3d82nFltq6nZWDNDSG9dLy78hRJ3XY39
	 6D9fkbs9VbF8u5NM+U3cRc3DZhsNo7DdtqMbgPiw=
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
Date: Sat, 19 Dec 2026 23:28:03 +0100
Subject: [PATCH 2/6] selftests/nolibc/test_mmap_munmap: unmap the correct
 mapping on failure
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-nolibc-test-resource-leaks-v1-2-8152e297c9ab@weissschuh.net>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
In-Reply-To: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
To: Willy Tarreau <w@1wt.eu>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797719289; l=1307;
 i=linux@weissschuh.net; s=20221212; h=from:subject:message-id;
 bh=NWCfu2K6xbE/aufDS+5jK3zCv50TcJYC/hqkQDeGmFQ=;
 b=VCdqk41Yu1IRkA5ujmstPN/zx20rqQlmaY8PtbOaXKfy45fozSrUQQqow9W/ODhWmuqVxML/b
 8ttKptVqeOIDIPbWVFn961yHTXYJ7E852c0T/XL6HKeS8lDGDO5Opmq
X-Developer-Key: i=linux@weissschuh.net; a=ed25519;
 pk=KcycQgFPX2wGR5azS7RhpBqedglOZVgRPfdFSPB1LNw=

WHen mremap() remains MAP_FAILED to original mapping should be unmapped.
Currently the MAP_FAILED is unmapped.

Unmap the correct region.

Fixes: 55175d8659d2 ("tools/nolibc: add mremap()")
Signed-off-by: Thomas Weißschuh <linux@weissschuh.net>
---
 tools/testing/selftests/nolibc/nolibc-test.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
index 249a4e210cb7..dffc531c09cb 100644
--- a/tools/testing/selftests/nolibc/nolibc-test.c
+++ b/tools/testing/selftests/nolibc/nolibc-test.c
@@ -1321,7 +1321,7 @@ int test_uname(void)
 int test_mmap_munmap(void)
 {
 	int ret, fd, i, page_size;
-	void *mem;
+	void *mem, *mem2;
 	size_t file_size, length, mem_length;
 	off_t offset, pa_offset;
 	struct stat stat_buf;
@@ -1370,14 +1370,14 @@ int test_mmap_munmap(void)
 		goto end;
 	}
 
-	mem = mremap(mem, mem_length, mem_length * 2, MREMAP_MAYMOVE, 0);
-	if (mem == MAP_FAILED) {
+	mem2 = mremap(mem, mem_length, mem_length * 2, MREMAP_MAYMOVE, 0);
+	if (mem2 == MAP_FAILED) {
 		munmap(mem, mem_length);
 		ret = 1;
 		goto end;
 	}
 
-	ret = munmap(mem, mem_length * 2);
+	ret = munmap(mem2, mem_length * 2);
 
 end:
 	close(fd);

-- 
2.56.1

